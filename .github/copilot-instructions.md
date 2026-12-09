# Repository instructions

## Project shape

- This is an Ember Octane application using Ember 7, Glimmer, `.gjs`, Vite, Embroider, Tailwind CSS 4, and ember-intl. Verify installed package APIs before relying on examples from another version.
- Keep the product as an independent Design System/reference application. Use mock data only; do not add a backend or a data framework for static fixtures.
- Preserve both `users` and `users-ui` routes and the existing dark navy/blue visual identity.
- Add primitive and composite UI components under `app/components/ui/`; feature-specific examples belong under a feature directory such as `app/components/users/`.
- Keep mock fixtures under `app/data/`, their access behind a focused service/repository under `app/services/`, and routes responsible for route data rather than presentation calculations.
- Keep translations under `app/translations/`, locale configuration under `app/utils/`, and design tokens under `app/styles/`.

## Ember and JavaScript

- Use native ES modules and modern Glimmer components. Put route classes in `app/routes/`; route templates under `app/templates/` should be templates, not subclasses of `Route`.
- Use `@tracked` for mutable local state, getters for derived state, `@action` for event handlers, and `@service` only for shared capabilities with a clear responsibility.
- Treat component arguments as read-only. Expose concise, explicit arguments and event callbacks; do not reach into route, fixture, or unrelated service internals from a reusable UI component.
- Avoid side effects in getters and template evaluation. Keep page-level composition out of low-level primitives.
- Do not add dependencies, global services, or abstraction layers without a concrete use case.

## Styling and localization

- Use the semantic design tokens exposed by the Tailwind theme for shared component styling. Keep raw palette/spacing values in the token source, not scattered across components.
- Prefer Tailwind utilities and existing tokens; do not use arbitrary values when a suitable token exists.
- Use logical direction-aware utilities such as `ms-*`, `me-*`, `text-start`, and `text-end` unless content is intentionally LTR.
- Translate user-facing text with ember-intl. Keep English and Persian catalogs structurally aligned and preserve `lang`, `dir`, and locale persistence behavior.
- Components must work in the existing dark theme without assuming a theme-switching UI.

## Component quality

- Give controls accessible names, native semantics, visible focus, disabled/loading behavior where relevant, and predictable keyboard behavior.
- Add a component variant only for a meaningful use case. Prefer composition to feature-specific conditionals inside primitives.
- Do not introduce complex DataTable, Modal, Dropdown, Form, or Navigation systems unless a real requirement needs them.

## Validation

- Run the narrowest relevant tests first, then `npm run lint`, `npm test`, and `npm run build` for broad changes.
- Do not use autofix or suppress a rule merely to make validation pass. Inspect the diff after formatting or lint fixes.
- Update the relevant documentation and tests with behavior changes. Do not edit the existing untracked `docs/design-system-plan-1.md` unless explicitly asked.
