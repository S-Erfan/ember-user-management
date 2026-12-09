# Architecture

This repository is an independent Design System/reference application. It demonstrates reusable UI foundations and a small mock-data-driven Users page; it does not provide a backend, authentication, or a full admin product.

## Layers and ownership

| Layer                | Location                                                                    | Responsibility                                                                                                    |
| -------------------- | --------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- |
| Application shell    | `app/routes/application.js`, `app/components/layout/`                       | Initialize shared locale state; compose header and footer.                                                        |
| Routes and templates | `app/routes/`, `app/templates/`                                             | Load route data and hand it to page components. Templates compose; route classes do not live in `.gjs` templates. |
| Feature examples     | `app/components/users/`                                                     | Page-level presentation for the Users reference route.                                                            |
| Shared UI            | `app/components/ui/`                                                        | Small, reusable primitives with explicit arguments and yielded content.                                           |
| Feature data         | `app/data/`                                                                 | Local mock fixtures only.                                                                                         |
| Data boundary        | `app/services/user-repository.js`                                           | Clone fixture records and provide route-level derived counts.                                                     |
| Localization         | `app/services/locale.js`, `app/translations/`, `app/utils/locale-config.js` | Register messages, restore/persist locale, and update document language and direction.                            |
| Styling foundation   | `app/styles/app.css`, `app/styles/tokens.css`                               | Load Tailwind and expose primitive, semantic, and component-level design values.                                  |
| Tests                | `tests/`                                                                    | QUnit unit and rendering tests, plus route-level application tests.                                               |

## Route and mock-data flow

```mermaid
flowchart TD
  App[Application route] --> Locale[Locale service]
  U[/users route/] --> Repo[User repository]
  UI[/users-ui route/] --> Repo
  Repo --> Fixtures[app/data/users.js]
  Repo --> Model[Users and statistics model]
  Model --> Templates[Route templates]
  Templates --> Page[UserManagementPage]
  Page --> Primitives[Button, Input, Card, Container]
  Page --> Table[UserTable]
  Table --> Row[UserRow]
  Row --> Status[UserStatus and Badge]
  Locale --> Intl[ember-intl]
  Locale --> Document[html lang and dir]
```

Both routes use `userRepository.list()` and `statsFor()`. The repository returns shallow copies, so reusable UI and route code do not import the raw fixture. Route templates pass the model to `UserManagementPage`; `users-ui` retains a distinct translated eyebrow.

## Dependency boundaries

- A route may use a focused service to obtain route data. Presentation calculations that belong to a reusable primitive stay out of routes.
- Feature page components may compose shared UI components and feature components.
- Shared UI components receive values and callbacks through arguments. They do not import fixtures or read route/service internals.
- Mock fixtures stay under `app/data/`; only their repository/service boundary imports them.
- Localization messages stay in `app/translations/`; use ember-intl rather than hardcoding user-facing UI copy.
- Avoid adding global services, data frameworks, or a backend for static reference fixtures.
- Warp Drive remains in the existing application bootstrap/dependencies, but the mock-user flow does not use it. Do not extend its use for static fixtures without a separate, concrete requirement.

## Replacing mock data later

Keep the component-facing model stable (`users` plus the route's `stats`). A future API adapter can replace the internals of the repository and make the route model asynchronous while continuing to pass resolved values to the same page and shared components. This is a migration path, not an API integration currently present in the repository.

## Where to add things

- New primitive/composite: `app/components/ui/`.
- New feature page composition: `app/components/<feature>/`.
- New route class/template: `app/routes/<feature>.js` and `app/templates/<feature>.gjs`.
- New fixture and its boundary: `app/data/<feature>.js` and a focused repository under `app/services/`.
- New translation: both locale dictionaries under `app/translations/`.
- New design value: primitive/semantic definitions in `app/styles/tokens.css`.
- New tests: colocated by test purpose under `tests/integration/` or `tests/unit/`.
