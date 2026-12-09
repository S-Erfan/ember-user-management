---
name: ember-component-development
description: Build or modify Ember 7 Glimmer components in this repository. Use for component APIs, state, actions, and composition work.
---

# Ember component development

## Purpose and when to use

Use this skill when creating or changing components in `app/components/`, including reference primitives under `ui/` and feature compositions under `users/`.

## Required workflow

1. Inspect the component, its tests, and every current call site before changing its public API.
2. Decide whether the responsibility is a reusable primitive (`app/components/ui/`) or a feature-specific component (`app/components/users/`).
3. Implement a Glimmer component in `.gjs` with explicit arguments and a colocated `<template>`.
4. Keep route data in the route model/repository; pass values and callbacks into the component.
5. Add rendering tests for the public contract and meaningful states.
6. Run the focused test and lint checks; inspect the final diff.

## Repository conventions

- Extend `@glimmer/component`; use `@tracked` only for mutable local state.
- Use getters for derived values and `@action` for event handlers. Do not mutate arguments or perform side effects during rendering.
- Use `@service` only when the component genuinely needs a shared service. A primitive must not import `app/data/users.js`.
- Prefer composition and yielded content over primitive-specific business logic.
- Keep arguments consistent: descriptive names, sensible defaults, and explicit callbacks such as `@onClick`/`@onInput`.
- Preserve HTML semantics (`button`, `label`, `input`) and forward loading, disabled, and accessible-name behavior where relevant.

## Example

`app/components/ui/button.gjs` is the reference for a shared control; `app/components/user-status.gjs` is feature-specific and should compose a shared badge rather than own another visual badge system.

```gjs
import Component from '@glimmer/component';
import { action } from '@ember/object';

export default class ExampleControl extends Component {
  @action
  activate(event) {
    this.args.onActivate?.(event);
  }

  <template>
    <button type="button" {{on "click" this.activate}}>
      {{yield}}
    </button>
  </template>
}
```

## Do / don't

- Do keep an API small and observable through tests.
- Do keep derived values derived rather than duplicating tracked state.
- Don't put a `Route` subclass in `app/templates/*.gjs`.
- Don't make primitives depend on routes, user fixture shapes, or product-specific services.
- Don't add variants, state, or lifecycle hooks without a concrete use case.

## Validation checklist

- [ ] Existing usages remain valid or are migrated together.
- [ ] Accessible name, keyboard interaction, focus, disabled, and loading states are intentional.
- [ ] Tests cover default rendering and the behavior introduced.
- [ ] `npm run lint` and the focused test pass.
