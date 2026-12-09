---
name: design-system-development
description: Extend the repository's token-backed dark design system and reusable UI components. Use for themes, tokens, variants, and visual consistency work.
---

# Design system development

## Purpose and when to use

Use this skill for changes to tokens, theme wiring, shared UI primitives, and visual consistency across the reference application.

## Required workflow

1. Inspect `app/styles/tokens.css`, `app/styles/app.css`, the affected component, and its call sites.
2. Prefer an existing primitive or semantic token; add a token only for a repeated or meaningful design decision.
3. Map semantic CSS variables through the existing Tailwind 4 `@theme` integration.
4. Implement a component variant only when it represents a real reusable state or visual contract.
5. Verify the generated styles with the existing Vite pipeline and test relevant states.
6. Update `docs/design-system.md` when tokens, theme usage, or component conventions change.

## Repository conventions

- Preserve the Dark Navy + Blue identity and the existing dark theme as the initial supported theme.
- Keep primitives, semantic tokens, and component-specific tokens conceptually distinct. Add component tokens only when semantic tokens are insufficient.
- Shared components use semantic theme utilities; feature pages may compose them with layout utilities.
- Use the existing `Button`, `Input`, `Badge`, `Card`, and `Container` APIs before creating alternatives.
- Keep responsive breakpoints and token names centralized. Use logical CSS/Tailwind properties for RTL.

## Example

For a new surface, first use the semantic surface utility exposed from `--ds-color-surface`; do not introduce a new hex color directly into a component such as `app/components/ui/card.gjs`.

```gjs
<template>
  <div class="rounded-card border border-border bg-surface p-space-4">
    {{yield}}
  </div>
</template>
```

Use the exact utility names defined by `@theme` in `app/styles/app.css`.

## Do / don't

- Do preserve contrast and distinguish content, border, action, and status roles.
- Do check token effects across both locale directions and component states.
- Don't recreate Tailwind's existing layout utilities as custom abstractions.
- Don't use arbitrary values when an existing token covers the need.
- Don't add a theme-switching UI or a large component framework without approval.

## Validation checklist

- [ ] The shared token is defined once and consumed by the component.
- [ ] Default, hover, focus, disabled, and loading states remain visually coherent.
- [ ] The component works in English LTR and Persian RTL.
- [ ] Tailwind output contains the intended class and tests/lint pass.
