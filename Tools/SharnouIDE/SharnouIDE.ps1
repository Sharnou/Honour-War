param(
    [ValidateSet("validate","migrate","compile","generate","full-generate","auto","self-test","runtime-test","run")]
    [string]$Command = "validate",
    [int]$RuntimeTestSeconds = 300
)

$ErrorActionPreference = "Stop"

$ideRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = [System.IO.Path]::GetFullPath((Join-Path $ideRoot "..\.."))
$manifestPath = Join-Path $ideRoot "honour-war.spp.json"
$policyPath = Join-Path $repoRoot "ci\sharnou-stack-policy.ps1"
$avifPolicyPath = Join-Path $repoRoot "ci\sharnou-avif-policy.ps1"
$migrationPath = Join-Path $ideRoot "Import-All-IDE-Projects.ps1"
$compilerPath = Join-Path $ideRoot "Compile-Spp.ps1"
$sppSource = Join-Path $ideRoot "project\main.spp"
$programPath = Join-Path $repoRoot "Build\Runtime\honour-war.sppc.json"
$integrationPath = Join-Path $ideRoot "sharnou-ide-engine.integration.json"

if (-not (Test-Path -LiteralPath $manifestPath)) { throw "Sharnou IDE manifest missing: $manifestPath" }
$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
if ($manifest.canonical_identity.project_id -ne "honour-war" -or $manifest.canonical_identity.canonical -ne $true) { throw "Canonical Honour War identity mismatch." }
if ($manifest.ide.id -ne "Sharnou-IDE") { throw "SPP IDE identity mismatch." }
if ($manifest.engine.id -ne "SharnouEngine") { throw "SPP engine identity mismatch." }
if ($manifest.build_policy.network_downloads -ne $false) { throw "External network bootstrap is not permitted." }
if ($manifest.build_policy.external_tool_bootstrap -ne $false) { throw "External tool bootstrap is not permitted." }
$assetPolicy = $manifest.asset_format_policy
if ($assetPolicy.source_asset_intake -ne "registered-format-adapters-only") { throw "Registered source-adapter policy is missing." }
if (@($assetPolicy.source_geometry_formats).Count -ne 2 -or @($assetPolicy.source_geometry_formats) -notcontains ".gltf" -or @($assetPolicy.source_geometry_formats) -notcontains ".glb") { throw "glTF/GLB source-input policy is invalid." }
if (@($assetPolicy.source_texture_formats).Count -ne 1 -or $assetPolicy.source_texture_formats[0] -ne ".ktx2") { throw "KTX2 source/cook policy is invalid." }
if ($assetPolicy.cooked_runtime_geometry -ne "VERSIONED_SHARNOU_NATIVE_GEOMETRY_PACKAGE") { throw "Sharnou-native cooked geometry contract is missing." }
if ($assetPolicy.cooked_runtime_texture -ne "VERSIONED_ENGINE_NATIVE_OR_GPU_NATIVE_COOKED_TEXTURE") { throw "Cooked texture contract is missing." }
if ($assetPolicy.qualified_fbx_obj_importer_currently_established -ne $false) { throw "FBX/OBJ admission status must reflect the currently unqualified importer." }
if ($assetPolicy.silent_conversion -ne $false) { throw "Silent conversion must remain disabled." }
if ($manifest.project_schema_compatibility.canonical_new_project_schema -ne "sharnou-project/2") { throw "Canonical project schema must be sharnou-project/2." }
if ($manifest.project_schema_compatibility.legacy_import_schema -ne "sharnou-project/1") { throw "Legacy project import schema must remain sharnou-project/1." }
if ($manifest.project_schema_compatibility.silent_coercion -ne $false) { throw "Silent project-schema coercion must remain disabled." }

$engineCandidates = @()
foreach ($relative in $manifest.engine.runtime_candidates) { $engineCandidates += Join-Path $repoRoot $relative }
$enginePath = $engineCandidates | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1

if ($Command -eq "migrate") {
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $migrationPath -ProjectRoot $repoRoot
    exit $LASTEXITCODE
}

if ($Command -eq "compile") {
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $compilerPath -Source $sppSource -Output $programPath
    exit $LASTEXITCODE
}

function Invoke-SharnouContracts {
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $policyPath
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $avifPolicyPath
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    if (-not (Test-Path -LiteralPath $integrationPath -PathType Leaf)) {
        throw "Sharnou IDE/Engine integration contract missing: $integrationPath"
    }
}

function Invoke-SharnouCompile {
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $compilerPath -Source $sppSource -Output $programPath
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

function Invoke-SharnouEngine([string[]]$EngineArgs) {
    if (-not $enginePath) { throw "SharnouEngine.exe is not available in the configured runtime candidates." }
    $env:SHARNOU_IDE_SESSION = "1"
    $env:SHARNOU_IDE_REPOSITORY = "https://github.com/Sharnou/Sharnou-IDE"
    $env:SHARNOU_ENGINE_ID = "SharnouEngine"
    $env:SHARNOU_PROJECT_ID = "honour-war"
    Set-Location -LiteralPath $repoRoot
    & $enginePath @EngineArgs
    if ($LASTEXITCODE -ne 0) { throw "SharnouEngine exited with code $LASTEXITCODE." }
}

if ($Command -eq "generate" -or $Command -eq "full-generate" -or $Command -eq "auto") {
    Invoke-SharnouContracts
    Invoke-SharnouCompile
    Invoke-SharnouEngine @("--generate")
    if ($Command -eq "auto") {
        Invoke-SharnouEngine @("--self-test")
    }
    Write-Host "PASS: automatic Honour War generation completed through Sharnou-IDE -> SharnouEngine."
    if ($Command -eq "auto") {
        Write-Host "PASS: automatic post-generation SharnouEngine self-test completed."
    }
    exit 0
}

if ($Command -eq "validate") {
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $policyPath
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $avifPolicyPath
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    Write-Host "PASS: canonical project = honour-war."
    Write-Host "PASS: optional SPP authoring client = Sharnou-IDE."
    Write-Host "PASS: game runtime owner = SharnouEngine."
    Write-Host "PASS: glTF/GLB and KTX2 are source/cook inputs; registered adapters only."
    Write-Host "PASS: runtime geometry/textures require versioned Sharnou/Engine cooked packages."
    Write-Host "INFO: FBX/OBJ importer is not established; those files remain preserved/archive inputs."
    Write-Host "PASS: external tool download/bootstrap = disabled."
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $compilerPath -Source $sppSource -Output $programPath
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    if (-not $enginePath) {
        Write-Warning "Sharnou Engine executable not present in the local runtime candidates."
        Write-Warning "Source/project validation is complete; runtime execution requires a built SharnouEngine.exe."
        exit 0
    }
    Write-Host "PASS: Sharnou Engine runtime = $enginePath"
    exit 0
}

if (-not $enginePath) { throw "SharnouEngine.exe is not available in the configured runtime candidates." }
$env:SHARNOU_IDE_SESSION = "1"
$env:SHARNOU_IDE_REPOSITORY = "https://github.com/Sharnou/Sharnou-IDE"
$env:SHARNOU_ENGINE_ID = "SharnouEngine"
$env:SHARNOU_PROJECT_ID = "honour-war"
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File $compilerPath -Source $sppSource -Output $programPath
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Set-Location -LiteralPath $repoRoot
switch ($Command) {
    "self-test" { & $enginePath "--self-test"; exit $LASTEXITCODE }
    "runtime-test" { & $enginePath "--runtime-test=$RuntimeTestSeconds"; exit $LASTEXITCODE }
    "run" { & $enginePath; exit $LASTEXITCODE }
}
