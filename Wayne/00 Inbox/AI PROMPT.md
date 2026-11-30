## 8. Performance (frontend only)
Build for speed from the start. Targets on a throttled mobile profile:
LCP under 2.5s, INP under 200ms, CLS under 0.1.

- Code: split JavaScript by route and lazy-load heavy components (checkout,
  modals, voice pill, carousel). Import only what is used from icon and utility
  libraries, avoid adding extra CSS libraries beyond Tailwind v4, and report the
  bundle size per route.
- Images: AVIF or WebP, resized to the displayed size, with srcset and sizes.
  Hero image loads eagerly with fetchpriority="high"; everything below the fold
  uses loading="lazy". Every image has width/height or aspect-ratio (carousel
  cards use 4:5) so nothing shifts while loading.
- Fonts: WOFF2 only, font-display swap, subset to needed characters, variable
  fonts where available. Preload only the ACTIVE pairing; lazy-load inactive
  pairings when the switcher opens. Fallback stacks use size-adjust to prevent
  layout shift.
- First render: pre-render or statically generate pages where possible, keep
  critical CSS small, defer non-essential scripts (analytics, widgets).
- Animation: animate transform and opacity only. The voice pill's width
  expansion is the one exception, so isolate it (own layer, contain: layout).
  The cursor-grid background uses a single canvas or CSS variables updated via
  requestAnimationFrame, never many DOM nodes, and pauses when off-screen, on
  touch devices and under prefers-reduced-motion.
- Rendering: virtualize long lists (project grid at scale), keep state local,
  memoize expensive components, and generate skeleton loaders from the layout
  config so loading feels instant.
- Delivery: assume CDN hosting with Brotli, hashed filenames for long-term
  caching, and preconnect only to third-party origins actually used.
- Deliverable: a short performance report listing the Lighthouse scores, the
  three Core Web Vitals, bundle size per route, and the top three remaining
  bottlenecks with fixes.