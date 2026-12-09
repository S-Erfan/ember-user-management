---
name: testing-and-quality
description: Add or update QUnit tests and run the project's lint, formatting, build, and test workflows. Use for validation and quality infrastructure changes.
---

# Testing and quality

## Purpose and when to use

Use this skill when adding tests, changing test setup, interpreting quality failures, or validating implementation changes.

## Required workflow

1. Inspect `tests/test-helper.js`, `tests/helpers/index.js`, the nearest test, and relevant npm scripts.
2. Test externally observable behavior with QUnit, `ember-qunit`, and `qunit-dom`; use rendering tests for component contracts and application tests for routing/locale integration.
3. Add only focused cases that would fail if the behavior regressed.
4. Run the narrowest test first, then the documented full checks when appropriate.
5. Report exact failures. Do not claim a command passed if it failed or was not run.

## Repository conventions

- Use `setupRenderingTest` for components and `setupApplicationTest` for route-level browser behavior.
- Cover default and meaningful variants, disabled/loading states, callback behavior, and accessible names for reference controls.
- Test both `en-us` and `fa-ir`, including `lang`/`dir` updates and locale changes without reload.
- Keep translation parity checks deterministic and independent of browser timing.
- Existing commands: `npm test`, `npm run build`, `npm run lint`, `npm run lint:js`, `npm run lint:css`, `npm run lint:hbs`, and `npm run lint:format`.
- `npm test` builds into `dist` before Testem; use it for full validation and clean generated output only when appropriate.

## Example

Follow `tests/integration/components/user-table-test.gjs` for the project’s GJS rendering-test syntax, but assert meaningful output/interaction rather than empty default text.

## Do / don't

- Do assert behavior and public API, not private implementation details.
- Do inspect the test command exit code and full relevant failure.
- Don't weaken lint rules, add broad retries, or snapshot large markup to hide regressions.
- Don't run autofix commands without reviewing the resulting diff.

## Validation checklist

- [ ] Tests fail before the behavior exists and pass after implementation.
- [ ] Focused test and relevant lint checks pass.
- [ ] Full lint/test/build status is reported accurately.
- [ ] Generated artifacts and final diff are reviewed.
