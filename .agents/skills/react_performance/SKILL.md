
---
name: react-performance
description: Diagnose and optimize React web application performance, including rendering, JavaScript execution, network requests, loading, bundle size, memory, and Core Web Vitals. Use when profiling or improving user-perceived responsiveness.
---

# React Performance Engineering

## Purpose

Build fast React applications by measuring bottlenecks and optimizing rendering, JavaScript execution, network behavior, resource loading, and browser rendering.

## When to Use

- Slow initial page loading.
- Unnecessary component rendering.
- Laggy interactive interfaces.
- Large JavaScript bundles.
- Poor Core Web Vitals.
- Slow data-heavy dashboards.
- Large image or media assets.
- Performance reviews before production.

## Core Principles

1. Measure before optimizing.
2. Identify the actual bottleneck.
3. Optimize user-perceived performance.
4. Avoid unnecessary rendering.
5. Reduce unnecessary JavaScript work.
6. Load resources according to user needs.
7. Consider real-world network and device conditions.
8. Verify improvements with measurements.

## Performance Areas

### Rendering

- Keep components focused.
- Avoid unnecessary state updates.
- Use stable keys.
- Avoid expensive work during render.
- Apply memoization only when it provides value.
- Avoid excessive context updates.
- Use appropriate list virtualization.

Do not assume every render is expensive. Optimize only when measurement shows a problem.

### React Optimization

Understand:
- Reconciliation.
- Component rendering.
- `React.memo`.
- `useMemo`.
- `useCallback`.
- Context propagation.
- Lazy loading.
- Suspense.
- Concurrent rendering concepts.

Memoization should solve a demonstrated problem, not become a default coding style.

### Bundle Optimization

- Analyze bundle composition.
- Remove unused dependencies.
- Use route-level code splitting.
- Lazy-load heavy features.
- Avoid importing entire libraries unnecessarily.
- Compress and cache static assets.
- Review third-party scripts.

### Network Performance

- Reduce duplicate requests.
- Cache appropriate responses.
- Use pagination.
- Parallelize independent requests.
- Avoid blocking the initial render on unrelated data.
- Support cancellation.
- Use appropriate retry behavior.

### Image and Asset Optimization

- Serve appropriately sized images.
- Use modern image formats where supported.
- Lazy-load below-the-fold media.
- Define image dimensions to reduce layout shifts.
- Use responsive image sources.
- Compress fonts and assets appropriately.

### Browser Rendering

Investigate:
- Layout recalculation.
- Paint operations.
- Compositing.
- Large DOM trees.
- Forced synchronous layout.
- Expensive shadows and filters.
- Excessive DOM updates.

### Core Web Vitals

Understand and monitor:
- LCP: Largest Contentful Paint.
- INP: Interaction to Next Paint.
- CLS: Cumulative Layout Shift.

Use current official guidance for thresholds and measurement interpretation. Do not rely on outdated performance targets.

## Profiling Workflow

1. Reproduce the issue.
2. Record the affected page and device conditions.
3. Use browser performance tools.
4. Inspect React rendering with React DevTools Profiler.
5. Inspect network waterfalls.
6. Analyze bundle size.
7. Identify the actual bottleneck.
8. Apply one meaningful optimization at a time.
9. Measure again.

## Useful Tools

- Chrome DevTools Performance.
- React DevTools Profiler.
- Lighthouse.
- Web Vitals monitoring.
- Bundle analyzers.
- Network throttling.
- Real User Monitoring tools.

Choose tools based on the issue and application environment.

## Performance Budgets

Define measurable budgets for:
- Initial load.
- JavaScript bundle size.
- LCP.
- INP.
- CLS.
- Route transitions.
- API response and rendering behavior.

Set budgets based on product requirements and target users.

## Testing

- Test on lower-powered devices.
- Test slow network conditions.
- Measure production builds.
- Test long-running sessions.
- Check large lists and dashboards.
- Monitor real-user performance where possible.

## Anti-Patterns

- Optimizing without profiling.
- Adding `useMemo` and `useCallback` everywhere.
- Loading all routes and features immediately.
- Rendering thousands of DOM elements unnecessarily.
- Using oversized images.
- Blocking the main thread with expensive calculations.
- Ignoring third-party scripts.
- Measuring only on a developer machine.

## Review Checklist

- [ ] Initial loading is measured.
- [ ] Rendering bottlenecks are understood.
- [ ] Bundle size is analyzed.
- [ ] Images and assets are optimized.
- [ ] Network requests are efficient.
- [ ] Core Web Vitals are monitored.
- [ ] Main-thread work is controlled.
- [ ] Real-device conditions are tested.
- [ ] Improvements are verified.

## Expected Output

Provide:

1. Performance diagnosis.
2. Bottleneck classification.
3. Recommended optimizations.
4. Code changes.
5. Measurement evidence or plan.
6. Performance budgets.
7. Regression testing strategy.

## Related Skills

- `react-architecture`
- `react-component-engineering`
- `react-state-management`
- `rendering-performance`
- `asset-optimization`
- `ui-profiling`
- `ui-performance-review`
