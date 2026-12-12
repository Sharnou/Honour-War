# Honour War — canonical Sharnou Engine project

Honour War (honour-war) is a canonical Sharnou Engine game project. Sharnou-IDE is an optional authoring/migration/review client; SharnouEngine is the game runtime and the target direct developer entry point. The final player delivery target is a standalone `HonourWar.exe` package.

- Game: 3D HD MMORPG/ARPG
- Platform: Windows 64-bit
- IDE: Sharnou-IDE
- Engine: SharnouEngine
- Protocol: Sharnou Project Protocol (SPP)
- Movement: Ragnarok Online-style click-to-move; no WASD

## Product authority and launch contract

- SharnouEngine.exe is the required direct developer entry point and must eventually own local-project selection, workspace and integrated workbench.
- Sharnou-IDE remains an optional Sharnou-owned authoring and review client. Its SPP/compiler/runtime bridge is a convenience workflow, not a prerequisite for Engine launch.
- HonourWar.exe (or the project-named standalone package) is the player delivery target and must run without SharnouEngine.exe or Sharnou-IDE.
- Current qualification status: direct Engine project/workbench workflow and standalone HonourWar.exe are not yet qualified. See #94, #101, #115 and #118.

No Unity, Unreal Engine, Visual Studio, MSBuild, Windows SDK development installation, CMake, vcpkg, or unrelated external programming-tool download is part of the active Sharnou toolchain path.

There is no automatic daily/background Honour War update system.

## Automatic project handoff

The canonical project files under Tools/SharnouIDE/ bind the repository to project id honour-war, Sharnou-IDE, and SharnouEngine.

SharnouEngine owns the authoritative project and asset-intake policy. Sharnou-IDE may submit supported source files through an optional, registered adapter workflow. The Engine preserves originals, verifies provenance, validates source containers and performs an explicit cook job. FBX/OBJ are not admitted until a Sharnou-owned importer is registered and independently qualified. Unknown formats may be preserved for inspection, but are not silently converted or admitted to generation/runtime.

## Canonical asset source and cooked-runtime policy

Asset source containers and final runtime packages are separate contract layers:

- **glTF 2.x (.gltf, .glb):** accepted authored/interchange/bootstrap input for 3D scenes, meshes, nodes, skins and animation data. Validated scene content is cooked into a versioned Sharnou-native geometry/scene package before production runtime delivery. Direct glTF/GLB final-runtime delivery is not the policy.
- **KTX2 (.ktx2):** canonical 3D texture input/cook container, including approved Basis Universal/KHR_texture_basisu profiles. Engine container validation, format selection/transcoding, mip/color-space handling, resource creation and GPU upload are distinct required stages. Direct KTX2 sampling is not assumed.
- **AVIF (.avif):** raster/2D/UI imagery such as HUD, icons, portraits, cards, menus, loading artwork and other approved raster visuals. AVIF is not a 3D material-texture substitute.
- **FBX/OBJ:** conditional source/interchange intake only if a Sharnou-owned importer is registered and independently qualified. No qualified FBX/OBJ importer is currently established, so these formats are preserved/archive/interchange inputs and are not admitted to active automated generation or runtime delivery.

The final active runtime uses Sharnou-native cooked geometry and a versioned Engine-native/GPU-native cooked texture representation. Each cook operation must preserve its input, record source/output SHA-256 hashes, adapter/tool identity, settings, schema/version and diagnostics. Unknown required extensions, unsupported content and malformed containers fail closed. A format being accepted as a source input does not prove its parser, importer, transcoder, GPU upload or runtime loader is implemented.

## Current Engine build orchestration and final player package

`Complete-Runtime.ps1` is the current optional IDE/tooling orchestration path. It validates project/SPP metadata, generates runtime descriptors, invokes the Engine build script, checks the resulting `SharnouEngine.exe` PE identity and runs the Engine's diagnostic commands. It is not proof of a completed Honour War game executable, and it does not currently produce `HonourWar.exe`.

The Engine compiler/source-language and build/import path remains gated by #83/#88/#89/#76. Final player packaging as an independent `HonourWar.exe` is governed by #115 and remains NOT QUALIFIED. The final package must not require either authoring application.

The current Engine source uses a constrained generated-scene/bootstrap intake. Production glTF/GLB parsing, KTX2/Basis decoding/transcoding and GPU residency remain separate gates (#129 and #72).

## Automatic Honour War / SharnouEngine jobs

When the user chooses the optional Sharnou-IDE workflow, that handoff is designed to perform project/asset work such as:

- format detection and validation
- source preservation and provenance hashing
- model/material/texture conversion and canonicalization
- dependency resolution
- SPP generation and compilation
- project graph synchronization
- SharnouEngine compatibility validation
- incremental rebuild/stale-output detection
- runtime smoke/self-test and runtime-test
- diagnostics and repair metadata
- real-runtime evidence capture

The active stack never downloads an external programming tool to perform one of these jobs.

## Canonical identity and runtime evidence

Every generation/build/test job must identify:
- project: honour-war
- IDE: Sharnou-IDE
- engine: SharnouEngine

A gameplay/build PASS requires the actual approved SharnouEngine executable to run. Static source inspection is not runtime evidence.

## Preserved game design

The migration preserves the existing Honour War content/data, including 70 character profiles, 35 jobs across 7 classes and 5 tiers, monsters, maps, equipment, cards, pets, quests/events, ageing/saved progression, and Ragnarok-style click movement.

See:
- `Engine/SharnouEngine/SHARNOU_ASSET_FORMATS.md`
- `Engine/SharnouEngine/sharnou_engine_architecture.json`
- `Tools/SharnouIDE/sharnou-ide-engine.integration.json`
- `Tools/SharnouIDE/honour-war.spp.json`
- `Tools/SharnouIDE/UNIVERSAL_ASSET_AUTOMATION.md`

© Sharnou — Honour War
