---
name: project-architecture
description: Make bounded architecture changes in the Ember design-system repository. Use when deciding module placement, data boundaries, routes, services, or dependency direction.
---

# Project architecture

## Purpose and when to use

Use this skill when introducing a module, moving responsibility between routes/components/services, changing data access, or documenting architecture.

## Required workflow

1. Inspect existing folders, imports, route behavior, component call sites, and tests before moving code.
2. Put route data access in a route/repository boundary and return a clear model.
3. Keep fixtures under `app/data/`; reusable UI must receive data via arguments and must not import raw fixtures.
4. Put shared primitives in `app/components/ui/`, feature compositions in a feature folder, services in `app/services/`, pure helpers in `app/utils/`, and translations in `app/translations/`.
5. Preserve route behavior and existing public component APIs unless all callers/tests are updated.
6. Document dependency direction and any trade-off in the relevant architecture docs.

## Repository boundaries

```text
app/routes/                 route model and navigation boundary
app/templates/              route templates, composition only
app/components/ui/          reusable token-backed primitives
app/components/users/       Users-specific composition
app/data/                   mock fixtures only
app/services/               focused shared capabilities/repositories
app/utils/                  pure configuration/helpers
app/translations/           locale dictionaries
app/styles/                 tokens and Tailwind entry point
tests/                      unit, rendering, and route behavior
```

The `users` and `users-ui` routes must remain. Their shared presentation can be composed once and configured by arguments. The mock repository is the boundary that can later be replaced by an API adapter; shared components should not need to change.

## Do / don't

- Do choose the smallest boundary that prevents direct fixture coupling.
- Do keep route classes in `app/routes/`; route template modules are not `Route` subclasses.
- Do avoid introducing a global store, backend, or new framework for static mock data.
- Don't add dependencies only because they are already installed. Warp Drive is present in build/bootstrap files but is not the mock-data boundary.
- Don't create generic abstractions without multiple real consumers.
- Don't remove `users-ui` or rewrite the application stack.

## Example

`UsersRoute` obtains its model through `@service userRepository`; `UserManagementPage` receives `@users` and `@stats`; `UserTable` receives rows as arguments. The UI never imports `app/data/users.js`.

## Validation checklist

- [ ] Each module has one clear responsibility and imports flow in the documented direction.
- [ ] Both Users routes remain navigable and render the shared page.
- [ ] Reusable UI has no fixture/service dependency.
- [ ] No unnecessary package or global service was added.
- [ ] Route/data boundaries and mock-to-API replacement path are documented.
