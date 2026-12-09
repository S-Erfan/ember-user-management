# Ember User Management Design System

An independent Ember reference application for developing reusable design-system components and user-management interface patterns. It uses local mock data only; it has no backend or production user-management workflows.

## Technology

- Ember 7.3.1 with Glimmer and `.gjs` components
- Vite 8.4.2 with Embroider Vite 1.8.3
- Tailwind CSS 4.3.5 through `@tailwindcss/vite`
- ember-intl 9.4.2
- QUnit 2.26.0, ember-qunit 9.1.0, and Testem 3.21.0
- Node.js 20.19 or later

## Setup and commands

```sh
npm install
npm run start
```

Use the local URL printed by Vite (normally `http://localhost:5173`). The QUnit browser runner is available at `/tests/index.html`.

```sh
npm test             # Build the development test app, then run Testem
npm run build        # Production build
npm run lint         # JavaScript, templates, CSS, and formatting checks
npm run lint:js      # ESLint
npm run lint:hbs     # Ember template lint
npm run lint:css     # Stylelint
npm run lint:format  # Prettier check
```

On Windows, Embroider's build may require permission to create temporary symbolic links. If a build reports `EPERM` for a symlink, enable Windows Developer Mode or use an account with the symlink privilege.

## Project guide

- [Architecture](./docs/architecture.md): application layers, routes, data flow, and module boundaries.
- [Design system](./docs/design-system.md): tokens, dark theme, and reference component APIs.
- [Development](./docs/development.md): adding components and mock-data-driven pages.
- [Localization](./docs/localization.md): English/Persian translation and RTL workflow.
- [Testing](./docs/testing.md): tests, quality commands, and validation guidance.
- [Roadmap](./docs/roadmap.md): scoped opportunities for future work.
- [Agent instructions](./.github/copilot-instructions.md) and [development skills](./.github/skills/).

The `/users` and `/users-ui` routes are retained as reference examples. Their controls are illustrative; this project is not a complete admin panel.
