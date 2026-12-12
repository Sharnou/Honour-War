# Honour War — optional IDE asset handoff and Engine-owned cooking

SharnouEngine.exe is the required developer product entry point. Sharnou-IDE is an optional authoring, migration and review client. The IDE may submit source-intake jobs, but it does not own the Engine's authoritative project/runtime state.

Optional IDE handoff:
Honour War -> optional Sharnou-IDE -> versioned SPP request -> SharnouEngine -> Honour War project/runtime.

## Owner-approved source and cooked-runtime roles

- glTF 2.x / GLB: authored/interchange/bootstrap geometry and scene source inputs. Validate the source and cook it into a versioned Sharnou-native geometry/scene package. Not final active runtime containers.
- KTX2: canonical 3D texture source/cook container. Validation, format selection/transcoding, mip/color-space policy, Engine resource creation and GPU upload are separate Engine-owned stages. Direct KTX2 sampling is not assumed.
- AVIF: shipped raster/2D/UI imagery only; not a 3D material-texture substitute.
- FBX/OBJ: conditional source/interchange inputs only after a Sharnou-owned importer is registered and independently qualified. No qualified importer is currently established; preserve existing files as archive/reference material.
- Unknown formats: preserve for inspection, but do not route into generation or runtime without a registered qualified adapter.

The input/cook path is provenance-bound and non-destructive: retain original source bytes and record source/output SHA-256, adapter identity/version, settings, schema, diagnostics and cook receipt. Malformed containers and unknown required content fail closed.

The presence of a file extension in this contract does not prove a parser, importer, cook compiler, texture transcoder, GPU upload or final runtime loader is implemented. Each stage remains separately gated. No daily unattended upgrade process is implied.
