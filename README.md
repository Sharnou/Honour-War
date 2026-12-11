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

Sharnou-IDE accepts any supplied source format at the intake boundary. It detects/classifies inputs, preserves originals, creates the required conversion/import job, and hands canonicalized output to SharnouEngine for validation. Unknown formats are preserved for inspection instead of silently discarded.

## Canonical runtime asset strategy

The asset strategy is complementary rather than mutually exclusive:

- **glTF 2.x (.gltf, .glb)** — 3D scene/model containers for meshes, nodes, skins and animations.
- **KTX2 (.ktx2)** — compressed GPU-facing 3D material textures using Basis Universal; glTF references them through `KHR_texture_basisu`.
- **AVIF (.avif)** — the shipped raster/2D visual format for UI, HUD, icons, portraits, cards, menus, backgrounds, skyboxes and distribution imagery.

AVIF-only applies to shipped raster/2D visuals. It does not reject glTF/GLB or KTX2, which are the complementary 3D asset formats.

FBX/OBJ remain approved source/interchange model inputs. They are converted before canonical runtime delivery. Other source formats may also enter through the Sharnou-IDE universal intake boundary when a registered adapter is available.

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
