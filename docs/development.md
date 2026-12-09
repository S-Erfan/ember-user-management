# Development workflow

Use the repository instructions in `.github/copilot-instructions.md` and the focused skills under `.github/skills/` when working with Ember components, tokens, accessibility/RTL, testing, or architecture.

## Adding a UI component

1. Decide whether it is a reusable primitive (`app/components/ui/`) or a feature-specific composition (`app/components/<feature>/`).
2. Inspect existing components and token names before adding styles or abstractions.
3. Give the component a small, explicit argument API. Treat arguments as read-only; use tracked state only for mutable local state and `@action` for callbacks.
4. Use semantic token utilities and logical direction-aware styles.
5. Keep controls keyboard-operable and provide labels, focus, disabled/loading, and error semantics where relevant.
6. Add a focused rendering test under `tests/integration/components/`.

Example composition using existing primitives:

```gjs
import Component from "@glimmer/component";
import UiButton from "../ui/button.gjs";
import UiCard from "../ui/card.gjs";

export default class ExamplePanel extends Component {
  <template>
    <UiCard @padding="md">
      <h2 class="text-heading-sm text-text-primary">{{@title}}</h2>
      <UiButton @variant="primary" @onClick={{@onConfirm}}>
        {{@confirmLabel}}
      </UiButton>
    </UiCard>
  </template>
}
```

Keep the component's API independent of a specific route or fixture. Translate labels at the feature/page boundary or pass translated text as arguments.

## Adding a mock-data-driven page

Follow the existing Users flow:

1. Put the mock records in `app/data/<feature>.js`.
2. Expose a focused repository/service under `app/services/`; reusable UI must not import the fixture.
3. Load data in `app/routes/<feature>.js` and return a small route model.
4. Compose the page in `app/components/<feature>/` and the route template in `app/templates/<feature>.gjs`.
5. Add matching keys to both translation catalogs and test the repository, route rendering, and locale-sensitive behavior.

For comparison, `app/routes/users.js` obtains a cloned list and counts from `userRepository`, while `app/templates/users.gjs` passes those values to `UserManagementPage`. No API call or data framework is involved. Keep a future API adapter behind the repository boundary so page and shared UI APIs can remain stable.

## Commands

```sh
npm run start
npm test
npm run build
npm run lint
```

Run the narrowest relevant test and lint selector while iterating, then run the repository-wide quality commands for broader changes. Inspect the final diff; do not apply autofixes or weaken rules without reviewing the resulting changes.
