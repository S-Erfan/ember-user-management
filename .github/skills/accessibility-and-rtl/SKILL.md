---
name: accessibility-and-rtl
description: Implement and review accessible, keyboard-operable, RTL/LTR-aware UI in this Ember project. Use for controls, layouts, translations, and interaction patterns.
---

# Accessibility and RTL

## Purpose and when to use

Use this skill for any user-facing control, layout, translated content, direction-sensitive styling, or accessibility review.

## Required workflow

1. Identify the semantic HTML element and its accessible name before styling.
2. Check keyboard operation, visible focus, disabled/error/loading feedback, and state announcements.
3. Verify locale changes update the actual document `lang` and `dir` through the locale service.
4. Use logical alignment/spacing (`text-start`, `text-end`, `ms-*`, `me-*`) unless a value must remain LTR, such as an email address.
5. Check text contrast against the rendered surface and test both `en-us` and `fa-ir`.
6. Add focused rendering/interaction tests for the behavior.

## Repository conventions

- Prefer native controls (`button`, `input`, `select`) and labels over custom ARIA widgets.
- Give each input a programmatic label; placeholders are supplemental, not labels.
- Keep status understandable without color alone.
- For custom menus/dialogs, implement the complete keyboard/focus lifecycle before exposing ARIA roles.
- Use the existing locale service and ember-intl; do not set direction ad hoc in individual components.
- Keep mixed-direction data such as email addresses intentionally LTR when needed, without forcing the surrounding Persian layout LTR.

## Example

The shared `Input` component should receive a stable `@id` and `@label`; the page supplies translated copy with `{{t "users.search"}}`. Avoid a placeholder-only input.

```gjs
<UiInput
  @id="user-search"
  @label={{t "users.search"}}
  @value={{this.query}}
  @onInput={{this.updateQuery}}
/>
```

## Do / don't

- Do use `aria-current` for the active route when visual active state is shown.
- Do respect reduced motion and provide visible focus.
- Don't choose ARIA roles that conflict with the widget's actual keyboard model.
- Don't use left/right utilities for direction-aware content without a reason.
- Don't treat a static source review as proof of screen-reader or WCAG conformance.

## Validation checklist

- [ ] Controls have names, correct semantics, and keyboard access.
- [ ] Focus remains visible and overlays manage focus correctly.
- [ ] Contrast meets the relevant WCAG AA threshold.
- [ ] `lang`, `dir`, translation, alignment, and mixed-direction data are correct in both locales.
- [ ] Tests cover locale and interaction behavior.
