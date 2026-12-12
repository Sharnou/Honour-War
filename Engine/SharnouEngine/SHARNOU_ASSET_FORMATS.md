# Sharnou Engine Asset Formats

## Owner-approved source and cooked-runtime contract

### 3D geometry and scene input
- `.gltf` / `.glb`: authored, interchange and bootstrap 3D scene/model containers.
- Validate source metadata, buffers, bufferViews, accessors, indices, topology, transforms, hierarchy, materials, skins, animation and required extensions.
- Cook accepted content into a versioned Sharnou-native geometry/scene package.
- glTF/GLB are not the final active production runtime representation.

### 3D texture input
- `.ktx2`: canonical 3D texture intake/cook container, including only explicitly accepted Basis Universal/KHR_texture_basisu profiles.
- Validation, target-format selection/transcoding, mip/color-space policy, Engine resource creation, GPU upload and fence completion are separate stages.
- Direct KTX2 runtime sampling is not assumed. A texture is not runtime-ready until the final cooked resource is supported by the selected adapter and upload completion is proven.

### Raster and 2D
- `.avif`: shipped raster/2D/UI imagery such as icons, HUD, portraits, menus and backgrounds.
- AVIF is not a 3D material-texture substitute.

### Conditional source/interchange intake
- FBX and OBJ may be admitted only through a registered, versioned Sharnou-owned importer that has independently passed its own corpus and provenance requirements.
- No qualified FBX/OBJ importer is currently established. Until then, such files are archive/reference inputs only.
- Unknown source formats may be preserved for inspection, but must not be admitted to generation or runtime without a qualified adapter.

## Cooked runtime and provenance
- Final geometry: versioned Sharnou-native geometry/scene package.
- Final textures: versioned Engine-native/GPU-native cooked texture resource/package.
- Every output binds original source SHA-256, cooked output SHA-256, adapter/compiler identity, version, settings, schema and diagnostics.
- Source files remain immutable. Unknown required extensions and unsupported combinations fail closed.
- Structural parsing alone does not qualify cooking, GPU upload, streaming or rendering.

No Unity or Unreal runtime is involved. No external compiler, IDE or toolchain is downloaded.
