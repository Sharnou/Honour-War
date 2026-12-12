# Honour War — Sharnou Engine Migration

Honour War's active engine is Sharnou Engine, a custom native Engine implementation. Engine is the direct developer product host; Sharnou-IDE is an optional authoring/migration/review client.

## Replaced runtime engines

Unity and Unreal Engine 5.8 are not used by the active project. The previous Unity implementation is retained only as a legacy reference. No active Sharnou Engine build links against Unity or Unreal.

## Development environment

- Required product entry point: `SharnouEngine.exe` (direct local-folder/workspace operation is the target).
- Optional authoring client: Sharnou-IDE. Its SPP/runtime bridge is a convenience path, not a prerequisite for direct Engine launch.
- Windows 64-bit and Direct3D runtime integration through SharnouEngine.
- No external compiler, IDE, build-system, SDK or programming-tool bootstrap.
- Local project use must not require GitHub authorization.

## Migration rule

Existing Honour War design data and progression must be preserved. Migration is an implementation replacement, not a game-design reset.

The native Engine must retain the existing:
- 7 classes;
- 5 class tiers;
- 70 class/gender profiles;
- skills and scaling rules;
- monsters and maps;
- equipment, items and cards;
- pets and pet skills/equipment;
- quests/events;
- character ageing and saved progression;
- click-to-move controls;
- @go X:Y coordinate travel;
- real gameplay screenshot/runtime-test requirements.

## Owner-approved asset source/runtime boundary

This is the normative Honour War source/cooked-runtime policy:

1. **glTF/GLB** are approved authored/interchange/bootstrap 3D scene/geometry inputs. Validated content must be cooked into a versioned Sharnou-native geometry/scene package. Direct glTF/GLB final-runtime delivery is not approved.
2. **KTX2** is the canonical 3D texture intake/cook container. Validation, format selection/transcoding, mip and color-space handling, Engine resource creation and GPU upload are distinct Engine-owned stages. Direct KTX2 sampling is not assumed.
3. **AVIF** is the shipped raster/2D/UI image format. It is not a substitute for 3D material textures.
4. **FBX/OBJ** are conditional source/interchange intake only if a Sharnou-owned importer is registered and independently qualified. No qualified importer is currently established; historical files remain archive/reference inputs and are not active runtime assets.

Every import/cook operation must preserve the original source and bind source/output SHA-256, adapter identity/version, settings, schema version and diagnostics. Unsupported required content fails closed. An accepted source format is not proof of a parser, importer, transcoder, GPU upload or runtime loader.

## Runtime qualification boundary

The current source contains limited bootstrap/intake scaffolding only. Full glTF/GLB parsing and cook, full KTX2/Basis validation/transcode, GPU residency, final native cooked-package loading and real gameplay rendering each require their own exact-head tests and runtime evidence. No final Honour War executable or production asset pipeline is claimed by this policy document.
