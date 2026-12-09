# Design system

The initial theme is the existing dark navy and blue visual identity. There is no theme-switching UI; tokens establish a stable dark foundation and a future extension point.

## Token levels

Definitions live in `app/styles/tokens.css`. `app/styles/app.css` imports Tailwind and the token file, and Vite processes Tailwind CSS 4 with `@tailwindcss/vite`.

1. **Primitive tokens** use the `--primitive-*` prefix for the raw palette, spacing, font families/sizes/weights, line heights, radii, shadows, border width, durations, easing, and z-index scale.
2. **Semantic tokens** use `--ds-color-*` names such as `--ds-color-background`, `--ds-color-surface`, `--ds-color-text-primary`, `--ds-color-action-primary`, and `--ds-color-status-success`. These express UI intent rather than a specific component.
3. **Component tokens** are limited to shared needs that semantic tokens do not cover: currently control/card radii and card shadow (`--ds-radius-control`, `--ds-radius-card`, `--ds-shadow-card`).

Tailwind's `@theme inline` maps those variables to utilities such as `bg-background`, `text-text-secondary`, `border-border`, `rounded-control`, `rounded-card`, and `shadow-card`. Prefer those mapped utilities for shared components. Avoid introducing component-only values when a semantic token suffices.

The current palette includes slate navy surfaces, blue primary/focus states, emerald success, amber warning, red danger, and blue informational status. Some pre-existing widgets still use direct Tailwind palette utilities; migrate them when they are next materially changed rather than doing unrelated churn.

## Typography, spacing, and direction

- `--ds-font-body` uses the system sans stack; RTL documents use `--ds-font-persian`, which prefers `vazirmatn` and falls back to system sans. No font file is bundled.
- The theme maps body/label sizes, weights, line heights, and spacing values to named Tailwind utilities such as `text-body-sm`, `text-label`, and `px-space-4`.
- Tailwind's responsive breakpoints remain the source of responsive behavior; no separate breakpoint-token layer is defined yet.
- Use logical alignment and spacing (`text-start`, `text-end`, `ms-*`, `me-*`) when layout follows text direction. Use physical LTR styling only for intentionally LTR content such as email addresses.

## Theme and motion

The CSS variables in `:root` are the dark theme. Add a future theme by defining the same semantic variable names under a theme selector; do not add a theme control until there is a product requirement. Global styles provide visible focus and reduced-motion behavior.

## Reference component APIs

Components live under `app/components/ui/` and use yielded content for composition:

- **`UiButton`**: `@variant` (`primary`, `secondary`, `outline`, `ghost`, `danger`), `@size` (`sm`, `md`, `lg`), `@type` (defaults to `button`), `@disabled`, `@loading`, `@fullWidth`, `@ariaLabel`, `@icon`, `@trailingIcon`, `@onClick`, and optional `@class`.
- **`UiInput`**: `@id`, `@label`, `@labelSrOnly`, `@type`, `@value`, `@placeholder`, `@disabled`, `@required`, `@error`, `@errorMessage`, `@wrapperClass`, `@class`, `@onInput`, and `@onChange`. Provide a stable `@id` when rendering a label or error message.
- **`UiBadge`**: `@variant` (`success`, `warning`, `danger`, `info`, `neutral`), `@size` (`sm`, `md`, `lg`), optional `@ariaLabel` / `@class`, and yielded text.
- **`UiCard`**: `@variant` (`default`, `elevated`), `@padding` (`none`, `sm`, `md`, `lg`), optional `@class`, and yielded content.
- **`UiContainer`**: `@size` (`md`, `lg`, `xl`, `full`), optional `@class`, and yielded content.

Keep state and feature-specific business rules outside these primitives. Add a variant only for an observable, meaningful use case and include its expected interaction in a rendering test.
