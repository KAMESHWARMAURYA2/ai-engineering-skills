
---
name: asset-optimization
description: Optimize images, videos, fonts, icons, illustrations, and other application assets for loading speed, rendering efficiency, storage, and visual quality.
---

# Asset Optimization

## Purpose

Reduce asset loading time, memory consumption, application size, and network usage while preserving visual quality.

## When to Use

- Optimizing application startup.
- Reducing web bundle or mobile application size.
- Building image-heavy applications.
- Implementing image galleries.
- Building video editors.
- Optimizing fonts and icons.
- Improving media loading performance.

## Core Principles

### 1. Choose Appropriate Asset Formats

Select formats based on the content and platform.

Examples:

- JPEG: photographic images.
- PNG: transparency and lossless raster graphics.
- WebP: web-oriented compressed images.
- AVIF: modern compressed images where supported.
- SVG: scalable vector graphics.
- GIF: simple legacy animation where appropriate.
- MP4 or WebM: video delivery depending on platform support.
- WOFF2: web font delivery.

Do not convert every asset to one format without considering compatibility and quality.

### 2. Image Dimensions and Resolution

- Avoid loading full-resolution images for small previews.
- Generate thumbnails for galleries.
- Use suitable resolution for target display density.
- Support responsive image sizes.
- Avoid unnecessary upscaling.
- Preserve aspect ratios.

### 3. Image Loading Strategy

Use:
- Lazy loading.
- Progressive loading where supported.
- Placeholders.
- Thumbnail-to-full-resolution transitions.
- Appropriate caching.
- Request prioritization.

Prioritize visible and important content.

### 4. Compression

Balance:
- File size.
- Visual quality.
- Decode cost.
- Transparency.
- Color accuracy.

Inspect compressed assets rather than assuming smaller always means better.

### 5. Video and Audio

Consider:
- Codec compatibility.
- Resolution.
- Bitrate.
- Duration.
- Streaming versus full download.
- Preview generation.
- Audio format.
- Export requirements.

Avoid loading large media files entirely into memory without a clear reason.

### 6. Font Optimization

- Include only required font weights and styles.
- Use appropriate font formats.
- Avoid duplicate font files.
- Consider variable fonts where supported.
- Provide fallback fonts.
- Ensure multilingual text coverage.

### 7. Icons and Illustrations

- Prefer consistent icon systems.
- Avoid embedding unnecessarily large assets.
- Use vectors where suitable.
- Avoid excessive duplicated icons.
- Keep illustration dimensions appropriate.

### 8. Asset Delivery and Caching

For network-delivered assets, consider:
- CDN usage.
- Cache headers.
- Versioning.
- Content hashing.
- Cache invalidation.
- Responsive delivery.

### 9. Application Bundles

Inspect:
- Unused assets.
- Duplicate files.
- Large dependencies.
- Unused fonts.
- Oversized startup assets.
- Platform-specific assets included unnecessarily.

## Optimization Workflow

1. Inventory application assets.
2. Identify large and frequently used files.
3. Understand target devices and platforms.
4. Select appropriate formats.
5. Generate required image sizes.
6. Compress assets.
7. Implement lazy loading and caching.
8. Validate visual quality.
9. Measure bundle size and loading performance.
10. Automate asset checks in CI where appropriate.

## Anti-Patterns

- Using full-resolution images everywhere.
- Bundling unused assets.
- Loading every gallery image immediately.
- Excessive image compression.
- Using raster images for scalable icons unnecessarily.
- Shipping all font weights without need.
- Caching without an invalidation strategy.

## Review Checklist

- [ ] Asset inventory exists.
- [ ] Appropriate formats are selected.
- [ ] Image dimensions match their usage.
- [ ] Compression quality is checked.
- [ ] Lazy loading is implemented where useful.
- [ ] Fonts are optimized.
- [ ] Video and audio are handled efficiently.
- [ ] Cache behavior is defined.
- [ ] Bundle size is measured.
- [ ] Visual quality is preserved.

## Expected Output

Provide:
1. Asset inventory.
2. Optimization opportunities.
3. Format and resolution recommendations.
4. Compression strategy.
5. Loading and caching strategy.
6. Before-and-after size measurements.
7. Visual quality validation.

## Related Skills

- ui-implementation
- rendering-performance
- mobile-performance
- desktop-performance
- memory-management-ui
- ui-profiling
