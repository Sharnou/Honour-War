# Compatibility policy filename retained for existing invocation paths.
# This validator now checks the owner-approved source-to-cooked asset contract.
$ErrorActionPreference = "Stop"
$root = [IO.Path]::GetFullPath((Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) ".."))
$integration = Join-Path $root "Tools\SharnouIDE\sharnou-ide-engine.integration.json"
$engine = Join-Path $root "Engine\SharnouEngine\sharnou_engine_architecture.json"
$project = Join-Path $root "Tools\SharnouIDE\honour-war.spp.json"

foreach ($path in @($integration,$engine,$project)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Sharnou source/cook asset policy manifest missing: $path"
    }
}
$i = Get-Content -LiteralPath $integration -Raw | ConvertFrom-Json
$e = Get-Content -LiteralPath $engine -Raw | ConvertFrom-Json
$p = Get-Content -LiteralPath $project -Raw | ConvertFrom-Json

if ($i.project_id -ne "honour-war" -or $i.canonical -ne $true) { throw "Canonical project identity mismatch." }
if ($i.ide.role -ne "optional-authoring-migration-and-review-client") { throw "IDE must remain an optional client." }
if ($i.engine.role -ne "authoritative-game-runtime") { throw "Engine runtime authority mismatch." }
if ($i.asset_policy.registered_source_intake_only -ne $true) { throw "Source intake must use registered adapters only." }
if (@($i.asset_policy.source_geometry_formats).Count -ne 2 -or @($i.asset_policy.source_geometry_formats) -notcontains ".gltf" -or @($i.asset_policy.source_geometry_formats) -notcontains ".glb") { throw "glTF/GLB source geometry policy mismatch." }
if (@($i.asset_policy.source_texture_formats).Count -ne 1 -or $i.asset_policy.source_texture_formats[0] -ne ".ktx2") { throw "KTX2 3D texture source policy mismatch." }
if ($i.asset_policy.cooked_runtime_geometry -ne "VERSIONED_SHARNOU_NATIVE_GEOMETRY_PACKAGE") { throw "Cooked geometry output contract mismatch." }
if ($i.asset_policy.cooked_runtime_texture -ne "VERSIONED_ENGINE_NATIVE_OR_GPU_NATIVE_COOKED_TEXTURE") { throw "Cooked texture output contract mismatch." }
if (@($i.asset_policy.raster_output_formats).Count -ne 1 -or $i.asset_policy.raster_output_formats[0] -ne ".avif") { throw "AVIF raster output contract mismatch." }
if ($i.asset_policy.qualified_fbx_obj_importer_currently_established -ne $false) { throw "FBX/OBJ adapter availability must not be inferred." }

if ($i.project_schema_policy.canonical_new_projects -ne "sharnou-project/2") { throw "Canonical project schema mismatch." }
if ($i.project_schema_policy.legacy_import -ne "sharnou-project/1") { throw "Legacy import schema mismatch." }
if ($i.project_schema_policy.migration -ne "EXPLICIT_DETERMINISTIC_NON_DESTRUCTIVE_V1_TO_V2") { throw "Explicit non-destructive migration contract missing." }
if ($i.project_schema_policy.silent_coercion -ne $false) { throw "Silent project schema coercion is forbidden." }

if ($e.canonical_project_id -ne "honour-war") { throw "Engine canonical project identity mismatch." }
if ($e.authoring_controller -ne "Sharnou-IDE (optional)") { throw "Engine authoring-client role mismatch." }
if ($e.runtime_authority -ne "SharnouEngine") { throw "Engine runtime authority mismatch." }
if (@($e.asset_pipeline.source_geometry_inputs).Count -ne 2 -or @($e.asset_pipeline.source_geometry_inputs) -notcontains ".gltf" -or @($e.asset_pipeline.source_geometry_inputs) -notcontains ".glb") { throw "Engine geometry source-input policy mismatch." }
if ($e.asset_pipeline.cooked_runtime_geometry -ne "VERSIONED_SHARNOU_NATIVE_GEOMETRY_PACKAGE") { throw "Engine cooked geometry contract mismatch." }
if (@($e.asset_pipeline.source_texture_inputs).Count -ne 1 -or $e.asset_pipeline.source_texture_inputs[0] -ne ".ktx2") { throw "Engine KTX2 source-input policy mismatch." }
if ($e.asset_pipeline.cooked_runtime_texture -ne "VERSIONED_ENGINE_NATIVE_OR_GPU_NATIVE_COOKED_TEXTURE") { throw "Engine cooked texture contract mismatch." }
if ($e.implementation_truth.asset_conversion -ne "NOT_QUALIFIED" -or $e.implementation_truth.gpu_texture_upload -ne "NOT_QUALIFIED") { throw "Unqualified asset pipeline status must remain explicit." }

if ($p.schema -ne "sharnou-project/2") { throw "Honour War new-project manifest must use sharnou-project/2." }
if ($p.project_schema_compatibility.legacy_import_schema -ne "sharnou-project/1" -or $p.project_schema_compatibility.silent_coercion -ne $false) { throw "Project schema migration compatibility policy mismatch." }

Write-Host "PASS: glTF/GLB are source inputs; Sharnou-native cooked geometry is the runtime target."
Write-Host "PASS: KTX2 is 3D texture input/cook; AVIF is raster/2D/UI only."
Write-Host "PASS: FBX/OBJ remain blocked until a Sharnou-owned importer is independently qualified."
Write-Host "PASS: sharnou-project/2 canonical; v1 migration explicit and non-destructive."
Write-Host "INFO: Contract checks do not qualify importer, cooker, transcoder, GPU upload or runtime implementation."
