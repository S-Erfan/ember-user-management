# Roadmap

This roadmap is for the independent Design System/reference application. It does not imply that the listed product workflows already exist.

## Next foundation improvements

1. **Complete token adoption** — migrate remaining existing widgets and page styles from direct Tailwind palette utilities to semantic tokens as they are changed; decide whether dedicated breakpoint tokens are needed.
2. **Improve reference component docs** — add focused usage examples and document component contract changes as the component set grows.
3. **Expand quality automation** — add accessibility automation and visual regression coverage only when the project has a stable browser-test workflow.
4. **Increase localization coverage** — add number/date/currency examples only when corresponding data is introduced; keep both catalogs structurally aligned.
5. **Add product patterns selectively** — only introduce complex forms, filters, pagination, dialogs, or data tables when a concrete design-system example requires them.

## Current scope boundaries

- The Users routes render local fixture data; there is no backend, authentication, or data persistence.
- Add User, Filter, and pagination controls are visual examples, not complete workflows.
- The theme is dark-only; no theme-switcher is included.
- Search is an input example; it is not currently connected to filtering.

Keep future work incremental, backed by an actual use case, and compatible with the existing Ember/Vite/Tailwind/ember-intl stack.
