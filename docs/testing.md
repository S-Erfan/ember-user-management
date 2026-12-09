# Testing and quality

The repository uses QUnit 2, ember-qunit, `@ember/test-helpers`, qunit-dom, and Testem. Tests are organized by responsibility:

- `tests/unit/`: focused service and route-class tests.
- `tests/integration/components/`: Glimmer component rendering and interaction tests.
- `tests/integration/routes/`: application route rendering, data flow, and locale switching.
- `tests/test-helper.js`: QUnit and Ember application setup.

## Commands

```sh
npm test
npm run lint
npm run lint:js
npm run lint:hbs
npm run lint:css
npm run lint:format
npm run build
```

`npm test` first builds the development test application and then runs Testem. During local development, the QUnit runner is also served at `/tests/index.html` by the Vite server.

## Test expectations

- Assert public behavior: rendered content, callback invocation, disabled/loading state, input labeling/error association, token variant classes, or route output.
- Test both routes and preserve `/users-ui`.
- Verify locale dictionary parity and that switching locale updates `lang`, `dir`, translated UI, and direction-aware behavior without route navigation.
- Test repositories independently of components and avoid importing fixture data into reusable UI.
- Add accessibility tests for semantics and names at the point new controls are introduced.

## Windows build note

Embroider Vite may need Windows permission to create symbolic links in a temporary directory. If `npm test` or `npm run build` fails with `EPERM` while creating a symlink, enable Developer Mode or use an account with the symlink privilege, then rerun the command. Do not report the test suite as passed if the build phase prevents Testem from starting.
