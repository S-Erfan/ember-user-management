# A. Executive Summary

This is an early Ember Octane/Glimmer application built with Vite and Embroider. It has a dark visual palette, a basic shared UI component set, and working English/Persian locale switching. The **home/dashboard route works**, and I inspected it in Chrome in both LTR and RTL.

The main feature is currently blocked: **both `/users` and `/users-ui` render blank and throw runtime errors**. The user data is a static fixture, the declared Warp Drive store has no consumers, and the visible add/search/filter/view/pagination controls have no wired behavior. The project is therefore a visual prototype rather than a functioning user-management application.

**Design System maturity: 2/5 — early foundation.** Design tokens and a coherent dark palette exist, but most component styling bypasses the tokens. Component contracts, accessibility, localization, and RTL behavior are inconsistent or unverified.

# B. Technology Stack

Verified through package metadata and installed packages:

- Ember.js (`ember-source`) 7.3.1; Ember CLI 7.3.0; Octane edition. App code primarily uses `.gjs`; no app `.hbs`, `.gts`, or TypeScript source was found.
- Vite 8.4.2, `@embroider/vite` 1.8.3, `@embroider/compat` 4.1.30, and `@embroider/router` 3.0.6. `vite.config.mjs` configures Ember, classic support, Tailwind, Babel, and ember-intl. `ember-cli-build.mjs` uses `compatBuild`/`buildOnce`.
- Tailwind CSS and `@tailwindcss/vite` 4.3.5. The Vite plugin and CSS entry are active; no separate Tailwind or PostCSS config exists.
- `ember-intl` 9.4.2 and `@ember-intl/vite` 2.3.1.
- State: tracked component state and a locale service. User records are a static JS array. A Warp Drive 5.8.2 store is declared but unused.
- Tests: QUnit 2.26.0, `ember-qunit` 9.2.2, `qunit-dom` 3.6.0, Testem 3.21.5. ESLint 9.39.5, ember-template-lint 7.9.4, Stylelint 17.16.0, Prettier 3.10.2.
- No installed component library or icon package was found; icons are inline SVGs.

# C. Current Architecture

```mermaid
flowchart TD
  Browser[index.html + Vite] --> App[Ember App / Router]
  App --> Init[Application route beforeModel]
  Init --> Locale[Locale service]
  Locale --> Intl[ember-intl translations]
  Locale --> Storage[localStorage locale]
  Locale --> DOM[html lang / dir]
  App --> Home[index route + home template]
  Home --> Header[AppHeader + LanguageSwitcher]
  Home --> Footer[AppFooter]
  App --> Users[users / users-ui routes]
  Users -. current runtime error .-> Templates[users.gjs / users-ui.gjs]
  Templates --> Fixtures[app/data/users.js]
  Fixtures --> Table[UserTable / UserRow / UserStatus]
  Store[Warp Drive store] -. no consumers found .-> App
```

The application is a single-page Ember shell, but it does not yet have clear application, domain, data, and design-system boundaries. There is no real persistence/API or authentication layer. Page calculations live alongside templates, two Users pages duplicate most of their markup, and there is no Sidebar component.

The application route awaits locale initialization before rendering. The home page then composes the header, translated landing content, and footer. The Users pages read directly from the fixture array, but currently fail before rendering.

# D. Design System Assessment

- **Tokens:** `tokens.css` defines slate/navy surfaces, blue primary colors, semantic colors, spacing, typography, radius, shadows, motion, and z-index. The palette broadly matches the requested visual direction. However, components mostly use direct Tailwind utilities rather than the variables; the tokens are not yet a reliable single source of truth.
- **Components:** Buttons, inputs, cards, badges, avatars, dropdowns, modals, pagination, tables, empty states, spinners, and stat cards exist. Their APIs and accessibility patterns are inconsistent. The generic table and domain-specific `UserTable` duplicate markup and styling.
- **Layout:** Home has a header, centered hero, and footer. There is no sidebar, and the “Dashboard” is a welcome/marketing page rather than an operational dashboard. The Users page’s stats/table/pagination cannot be inspected visually because its route crashes.
- **RTL:** The live home layout flips in Persian, but table utilities explicitly use `text-left` and `text-right`, so table alignment will not follow reading direction. There is no tested mobile navigation pattern.
- **Visual consistency:** Home styling follows the requested dark navy and blue palette. This is a positive observation, not a claim that the current styling is defective. The issues are inconsistent token adoption and component behavior, not subjective color preferences.

# E. Ember.js Assessment

The code generally uses modern Ember patterns: Glimmer components, `.gjs`, `@tracked`, `@action`, `@service`, `LinkTo`, and route hooks. Locale initialization is awaited in `app/routes/application.js`.

The major Ember issue is the Users template structure: files under `app/templates` export classes extending `Route`, even though separate route modules exist. Ember treats the exported template class as a template factory, causing the runtime failure documented below. One Glimmer component also has an empty backing class that fails ESLint.

No other deprecated Ember API was positively identified. The Warp Drive store’s current API use was not found to be wrong; it is simply unused.

# F. i18n/l10n Assessment

- The `en-us` and `fa-ir` dictionaries each have **67 leaf keys**, with matching key sets. A static scan found no missing keys for literal translation calls in app code. `users.count` uses ICU plural syntax in both dictionaries.
- In Chrome, switching English to Persian changed visible translations, document title, `<html lang>` to `fa-IR`, and `dir` to `rtl` **without a page reload**. The locale switcher and service therefore work for the inspected home route.
- User-facing English remains hardcoded in the Users templates (captions, list description, pagination text, and `MANAGEMENT` in `users-ui`), the footer, and user role labels. These remain English under Persian.
- There is no number/date/currency formatting in the current UI. The fixture contains no relevant date or currency fields.
- `Vazirmatn` is declared in CSS, but no font asset is present in `public/`; the browser falls back to system sans. Local-storage read/write failures are swallowed, so locale display can still change while persistence silently fails.
- Translation parity is not covered by an automated test, although the current dictionaries match.

# G. Tailwind and Styling Assessment

Tailwind 4 is integrated through Vite and `@import "tailwindcss"` in `app/styles/app.css`. The live home page demonstrated that utilities in `.gjs` files are being detected and applied. There is no evidence of a current Tailwind generation failure.

The main styling gap is that component classes largely bypass the CSS tokens. There are no explicit custom breakpoints, theme toggle, or RTL logical-property convention. Reduced-motion variables exist, but component motion utilities are specified directly. Stylelint reports 32 errors across the two stylesheet files.

# H. Accessibility Assessment

Positive evidence: the home page uses semantic `header`, `nav`, and `main`; the language picker is a native `<select>` with an accessible label; table headers use `scope="col"`; the application updates document language and direction.

Verified issues and risks:

- The footer’s `text-slate-600` on the `#020617` page background computes to **2.66:1**. Slate-500 on slate-900 surface computes to **3.75:1**. Both are below 4.5:1 for normal-sized text. White on blue-600 computes to 5.17:1.
- The Users search input is supplied a placeholder but no `@label`/`@for`; a placeholder is not a robust accessible name.
- The dropdown trigger declares `aria-haspopup="listbox"` while the popup uses `role="menu"` and menu items. Keyboard navigation, Escape handling, and focus management are absent.
- The modal has dialog roles but no focus trap, initial focus, Escape handling, or focus restoration. Its `aria-labelledby` may point to a missing heading when the header is hidden. These components are unused in current app flows, so this is component-level risk.
- Users routes rendering blank is a blocking usability and accessibility problem. Table RTL alignment is also physical rather than logical.
- No screen-reader, keyboard, mobile, or automated axe/WCAG scan was performed; those results remain unverified.

# I. Performance and Scalability

No measurable performance bottleneck was established. The fixture contains only four users, so there is no basis to claim current list processing is costly. A production bundle-size analysis was not run because it would create build output.

The larger future risks are architectural: no data/API boundary, no actual search/filter/pagination pipeline, no loading/error state connected to a data source, direct fixture coupling, and duplicated page/table code. No memory leak or long-lived subscription was found in the reviewed source.

# J. Testing and Code Quality

Safe checks were run without installing dependencies or editing source:

- `npm ls --depth=0`: passed.
- `ember-template-lint app tests`: passed, 47 files.
- ESLint: **failed** with one error, `ember/no-empty-glimmer-component-classes` in `app/components/user-table.gjs`.
- Stylelint: **failed** with 32 errors in `app/styles/app.css` and `app/styles/tokens.css`.
- Prettier `--check`: **failed** for seven files: app footer, badge, dropdown, empty state, user card, tokens, and index template.
- Tests were **not run**: the project test command builds into `dist` before starting Testem, which would create project output contrary to the audit-only constraint. Existing component tests mostly render without arguments and assert empty text/block yield; route unit tests only assert route existence. No acceptance, RTL, accessibility, locale parity, or interactive Users workflow tests exist.
- Initial Vite startup was blocked by a command lock reporting a process at `localhost:4200` (PID 2236); that endpoint refused connections. A local server was started on `127.0.0.1:4173` with `--bypass-lock`. The development build completed, but browser inspection exposed the route failures below. The server and temporary browser files were cleaned.
- Final `git status`, `git diff --stat`, and `git diff --check` were clean.

# K. Critical Findings

### EMBER-001 — Users route templates crash during rendering
- **Category:** Confirmed bug / Ember routing
- **Severity:** Critical
- **File path:** `app/templates/users.gjs`, `app/templates/users-ui.gjs`, `app/routes/users.js`, `app/routes/users-ui.js`
- **Evidence:** Both template files export classes extending `Route`; separate route modules also export Route classes. Chrome showed empty bodies for `/users` and `/users-ui`. Vite reported `Class constructor UsersRoute cannot be invoked without 'new'`, and the equivalent `UsersUiRoute` error.
- **Explanation:** Ember attempts to use the class exported from the template module as a template factory.
- **Impact:** Both user screens fail completely; the primary feature is unavailable.
- **Recommendation:** Keep route classes in `app/routes` and use the supported route-template/component pattern for `.gjs`; add route acceptance tests.
- **Dependencies:** Resolve before assessing Users-page behavior.

### FUNC-001 — User-management controls are presentation-only
- **Category:** Confirmed functional gap / architectural risk
- **Severity:** High for a product expected to manage users
- **File path:** `app/templates/users.gjs`, `app/components/ui/button.gjs`, `app/components/ui/input.gjs`, `app/components/user-row.gjs`
- **Evidence:** Add User has no `@onClick`; Filter and pagination are plain buttons without actions; search receives no `# A. Executive Summary

This is an early Ember Octane/Glimmer application using Vite, Embroider, Tailwind, and ember-intl. The home/dashboard route runs and was inspected in Chrome in both English and Persian. **Both Users routes render a blank page and throw a runtime error**, so the core user-management screen is currently unavailable.

The app is best understood as a visual prototype rather than a functional user-management system: user records are static fixtures, the declared data store is unused, and the add, search, filter, pagination, and view controls are not wired to behavior.

Strong foundations include modern Ember patterns, a dark navy/blue palette, generated Tailwind styles in `.gjs` templates, and a locale switcher that updates translations and document direction without reloading. The main weaknesses are the broken Users routes, lack of a data/domain boundary, inconsistent use of design tokens, nonfunctional controls, accessibility gaps, and failing code-quality checks.

**Design System maturity: 2/5 — early foundation.** Tokens and a coherent visual direction exist, but tokens do not govern most component styling. Shared interaction patterns, accessible form patterns, RTL logical alignment, and verified component behavior are incomplete.

# B. Technology Stack

Verified through `package.json`, the lockfile, and installed packages (`npm ls --depth=0`):

- **Ember:** `ember-source` 7.3.1, Ember CLI 7.3.0, Octane edition. App source primarily uses `.gjs` class-and-template files; no `.hbs`, `.gts`, or TypeScript app source was found.
- **Build and routing:** Vite 8.4.2, `@embroider/vite` 1.8.3, `@embroider/compat` 4.1.30, `@embroider/router` 3.0.6. `vite.config.mjs` configures classic Ember support, Ember, Tailwind, Babel, and ember-intl; `ember-cli-build.mjs` uses `compatBuild`/`buildOnce`.
- **CSS:** Tailwind CSS 4.3.5 and `@tailwindcss/vite` 4.3.5. The app imports Tailwind directly; no separate PostCSS or Tailwind config was found.
- **Internationalization:** `ember-intl` 9.4.2 and `@ember-intl/vite` 2.3.1.
- **State/data:** tracked component state and a locale service; user records are a static JS array. Warp Drive 5.8.2 is installed and a store is declared, but no consumers were found.
- **Testing/quality:** QUnit 2.26.0, `ember-qunit` 9.2.2, `qunit-dom` 3.6.0, Testem 3.21.5; ESLint 9.39.5, ember-template-lint 7.9.4, Stylelint 17.16.0, Prettier 3.10.2.
- No installed component library or icon package was found. Icons are inline SVGs.

# C. Current Architecture

```mermaid
flowchart TD
  Browser[index.html + Vite] --> App[Ember App / Router]
  App --> Init[Application route beforeModel]
  Init --> Locale[Locale service]
  Locale --> Intl[ember-intl translations]
  Locale --> Storage[localStorage locale]
  Locale --> DOM[html lang / dir]
  App --> Home[index route + home template]
  Home --> Header[AppHeader + LanguageSwitcher]
  Home --> Footer[AppFooter]
  App --> Users[users / users-ui routes]
  Users -. current runtime error .-> Templates[users.gjs / users-ui.gjs]
  Templates --> Fixtures[app/data/users.js]
  Fixtures --> Table[UserTable / UserRow / UserStatus]
  Store[Warp Drive store] -. no consumers found .-> App
```

The app is a single-page Ember shell, but it does not yet have distinct application, domain, shared-component, and data layers. Route classes are nearly empty, while page calculations and templates are embedded in `app/templates/*.gjs`. The two Users routes have near-duplicate markup and both fail at runtime. There is no backend/API boundary, authentication layer, or Sidebar component.

# D. Design System Assessment

- **Tokens:** `tokens.css` defines slate/navy surfaces, blue primary colors, semantic colors, spacing, typography, radius, shadows, motion, and z-index. The palette broadly matches the requested dark navy and blue direction. However, most components use Tailwind palette and spacing classes directly rather than these variables. The token file is not yet a reliable single source of truth; primitive/semantic token layers and theme switching are absent.
- **Components:** Button, input, card, badge, avatar, dropdown, modal, pagination, table, empty state, spinner, and stat card components exist. Their APIs and accessibility behavior vary. Generic `UiTable` and domain `UserTable` duplicate structure and styling; the Users page uses `UserTable`. Most UI components are unused or lack meaningful tests.
- **Layout:** The home route has a header, centered hero, and footer. There is no Sidebar. The home route acts as “Dashboard” but is a welcome page, not an operational dashboard. The Users markup includes stats and a table, but it cannot be inspected live because the route crashes.
- **RTL/responsive:** The home page renders Persian text and the header direction flips. Table classes use physical `text-left`/`text-right`, however, so alignment will not follow RTL logically. Some responsive utilities exist, but the header has no compact/mobile navigation pattern.
- **Observed inconsistency:** On the Dashboard, the Users link still appears active. Its styling is hardcoded in `app-header.gjs`, not derived from the current route.

# E. Ember.js Assessment

The project broadly uses modern Ember 7 patterns: Glimmer components, `.gjs`, `@tracked`, `@action`, `@service`, `LinkTo`, and route `beforeModel`. Locale initialization is awaited, and runtime inspection confirmed translation and direction changes without reload.

The main Ember problem is that the `.gjs` modules under `app/templates` export classes extending `Route`, even though separate route modules exist. Ember attempts to use those exported classes as route template factories, causing both Users routes to fail. The empty `UserTable` backing class is also caught by ESLint. No other deprecated Ember API was positively identified. The Warp Drive store’s presence is not evidence of incorrect API usage; it is simply unused.

# F. i18n/l10n Assessment

- The `en-us` and `fa-ir` dictionaries each contain **67 leaf keys**, with identical key sets. A static scan found no missing keys for literal translation calls in app code. `users.count` uses ICU plural syntax in both dictionaries. The parity check is not automated.
- Runtime verification: switching English → Persian updates page text, document title, `<html lang="fa-IR">`, and `dir="rtl"` without reloading. An in-page marker survived the switch. The locale is read from and written to localStorage.
- **Localization gap:** English literals remain in the Users templates (stat captions, list description, pagination text, and `MANAGEMENT` in `users-ui`), footer text, and role labels. They will remain English in Persian. Relevant code is in `users.gjs`, `users-ui.gjs`, `app-footer.gjs`, and `user-row.gjs`.
- There is no date, number, or currency formatting in the current UI. No relevant date/currency data is present in the fixture.
- `Vazirmatn` is declared as the Persian font, but no font asset was found in `public/`; browser rendering falls back to system sans. Local-storage errors are caught silently, so locale selection can work while persistence fails.

# G. Tailwind and Styling Assessment

Tailwind 4 is integrated through `@tailwindcss/vite`, and `app.css` imports Tailwind. The live home page showed utility styling from `.gjs` templates, confirming current class detection works. No separate PostCSS config is needed for this observed setup.

The main styling issue is divergence between tokens and utility classes, not CSS generation failure. There are no explicit custom breakpoints, RTL logical-utility conventions, or theme toggle. `prefers-reduced-motion` changes token variables, while component motion uses Tailwind utilities directly. Stylelint reports 32 errors across the two CSS files.

# H. Accessibility Assessment

Static source and local browser checks show semantic `main`, `header`, `nav`, links, table headers with `scope="col"`, a native language `<select>`, and visible focus styling. Locale direction and document language update correctly.

Verified issues and risks:

- **Contrast:** Footer `text-slate-600` on the `#020617` page background computes to **2.66:1**, below 4.5:1 for small normal text. Slate-500 on slate-900 surface computes to **3.75:1**. White on blue-600 computes to 5.17:1. These are palette-based contrast calculations; the Users route itself currently cannot be visually audited because it crashes.
- **Search input:** `UiInput` renders a label only when `@label` exists. The Users page supplies a placeholder only, not a label/ID pair; placeholder text is not a robust accessible name.
- **Dropdown/modal primitives:** The dropdown trigger declares `aria-haspopup="listbox"` but renders a `role="menu"` popup, with no keyboard movement, Escape, or focus handling. The modal has dialog roles but no focus trap, initial focus, Escape handling, or focus restoration; its `aria-labelledby` may reference a missing title when the header is hidden. These components are unused currently, so these are component-level risks, not observed live flows.
- The user table’s explicit left/right alignment does not adapt to RTL.
- No automated axe/WCAG scan or screen-reader/keyboard audit was performed; those results remain unverified.

# I. Performance and Scalability

No measurable performance bottleneck is demonstrated. The live home route rendered, and the fixture has only four users; there is no evidence that current list processing is expensive. Production bundle size was not measured because production build output would create files, which the audit prohibited.

The future scaling risk is architectural: static data, no wired search/filter/pagination pipeline, no API loading/error states, and no consumer for the declared store. There is no measured memory leak or high-cost rendering issue in the reviewed source.

# J. Testing and Code Quality

Safe, non-mutating checks and browser inspection were used. No dependencies were installed and no project files were changed.

- `npm ls --depth=0`: passed; installed versions were verified.
- `ember-template-lint app tests`: passed, 47 files.
- ESLint: **failed** with one error, `ember/no-empty-glimmer-component-classes`, in `user-table.gjs`.
- Stylelint: **failed**, 32 errors across `app.css` and `tokens.css`.
- Prettier `--check`: **failed**, 7 files: `app-footer.gjs`, `badge.gjs`, `dropdown.gjs`, `empty-state.gjs`, `user-card.gjs`, `tokens.css`, and `templates/index.gjs`.
- Tests were **not run**: the project test command builds into `dist` before starting Testem; generating repository output would violate the no-file-change requirement. Existing component tests mostly render without arguments and assert empty text/block yield; route unit tests only assert route existence. There are no application acceptance, locale parity, RTL, accessibility, or interactive Users-flow tests.
- The first Vite startup attempt was blocked by a command lock reporting a process at `localhost:4200` (PID 2236); that endpoint refused connections. A local server was started on `127.0.0.1:4173` with `--bypass-lock`. Its development build completed, and Chrome inspection exposed the route failures below. The server and temporary browser artifacts were stopped/cleaned. Final Git status/diff checks were clean.

# K. Critical Findings

### EMBER-001 — Users route templates crash during rendering
- **Category:** Confirmed bug / Ember routing
- **Severity:** Critical
- **File path:** `app/templates/users.gjs`, `app/templates/users-ui.gjs`, `app/routes/users.js`, `app/routes/users-ui.js`
- **Evidence:** Both template files export a class extending `Route` with an embedded template; separate route modules also export Route classes. Chrome showed empty bodies for `/users` and `/users-ui`. Vite reported `Class constructor UsersRoute cannot be invoked without 'new'`, and the equivalent `UsersUiRoute` error.
- **Explanation:** Ember attempts to use the class exported from the template module as a template factory.
- **Impact:** Both user screens fail completely; the primary feature is unavailable.
- **Recommendation:** Keep route classes in `app/routes` and use the supported route-template/component pattern for `.gjs`; add acceptance/render tests for both routes.
- **Dependencies:** Resolve before assessing Users-page behavior or wiring controls.

### FUNC-001 — User-management controls are presentation-only
- **Category:** Confirmed functional gap / architectural risk
- **Severity:** High for a product expected to manage users
- **File path:** `app/templates/users.gjs`, `app/components/ui/button.gjs`, `app/components/ui/input.gjs`, `app/components/user-row.gjs`
- **Evidence:** Add User has no `@onClick`; Filter and pagination are plain buttons without actions; search receives no `@onInput`; View has no action. Users come from a static array in `app/data/users.js`.
- **Explanation:** No add/edit/delete/search/filter/view/pagination operation changes data or route state.
- **Impact:** The application is a static mock, not a functional user-management workflow.
- **Recommendation:** Define the intended data boundary and workflows before connecting controls; keep domain mutation and loading/error state out of presentational components.
- **Dependencies:** After EMBER-001 and a product/API decision.

### ARCH-001 — Duplicate route/page implementations and competing table layers
- **Category:** Architectural risk / code quality
- **Severity:** Medium
- **File path:** `app/templates/users.gjs`, `app/templates/users-ui.gjs`, `app/components/ui/table.gjs`, `app/components/user-table.gjs`
- **Evidence:** `users` and `users-ui` repeat page calculations/layout; the generic table and UserTable each own table structure and styling, while the page uses UserTable.
- **Explanation:** Fixes and design changes must be repeated, increasing drift and making the canonical route/table contract unclear.
- **Impact:** Higher maintenance cost and inconsistent UI.
- **Recommendation:** Choose a canonical Users route and table implementation; retain separate components only where responsibilities genuinely differ.
- **Dependencies:** Coordinate with EMBER-001.

### ARCH-002 — No application data/domain boundary
- **Category:** Architectural risk
- **Severity:** Medium
- **File path:** `app/data/users.js`, `app/services/store.js`, `app/templates/users.gjs`
- **Evidence:** User records are a module-level array; page statistics filter that array in the template module; the exported Warp Drive store is not used elsewhere.
- **Explanation:** The UI is coupled to fixture shape and has no observable source of truth, persistence, API errors, or domain operations.
- **Impact:** Real data integration is likely to spread data logic through route/template code.
- **Recommendation:** Decide whether Warp Drive is the intended data layer and establish a clear route/service boundary; otherwise remove the unused foundation when implementation is approved.
- **Dependencies:** Product/data-source decision. This does not imply the Warp Drive API itself is incorrect.

### DS-001 — Tokens exist but do not govern most component styling
- **Category:** Design-system foundation gap / design inconsistency
- **Severity:** Medium
- **File path:** `app/styles/tokens.css`, `app/styles/app.css`, `app/components/ui/button.gjs`
- **Evidence:** Tokens define color, spacing, radius, and type scales, while components use hardcoded Tailwind values; only a small subset of variables is referenced by global styles.
- **Explanation:** Token changes can fail to update components, and values can drift as the system grows. The palette direction itself is coherent; this is not a subjective color-choice defect.
- **Impact:** Theme changes and consistent maintenance become harder.
- **Recommendation:** Establish a small semantic-token contract and use it where shared components need consistent values; avoid abstractions for values without repeated use.
- **Dependencies:** Before broad component consolidation.

### DS-002 — Users link appears active on the Dashboard
- **Category:** Confirmed navigation-state bug / design inconsistency
- **Severity:** Low
- **File path:** `app/components/layout/app-header.gjs`
- **Evidence:** Users link has a fixed active-looking class; Chrome on `/` showed Dashboard and Users with Users visually active.
- **Explanation:** Navigation communicates the wrong current location and has no semantic active-state indicator.
- **Impact:** Users can be misled about their current route.
- **Recommendation:** Derive styling and `aria-current` from route state.
- **Dependencies:** None.

### I18N-001 — Hardcoded English remains in Persian UI paths
- **Category:** Confirmed localization gap
- **Severity:** Medium
- **File path:** `app/templates/users.gjs`, `app/templates/users-ui.gjs`, `app/components/layout/app-footer.gjs`, `app/components/user-row.gjs`
- **Evidence:** User stat captions, list/pagination text, `MANAGEMENT`, footer copy, and role labels are literal English.
- **Explanation:** These strings remain untranslated when `fa-ir` is selected.
- **Impact:** Persian UI is mixed-language.
- **Recommendation:** Add translation keys for user-facing literals and test visible-page parity. Existing catalogs match; no missing literal keys were found.
- **Dependencies:** Resolve route rendering first.

### A11Y-001 — Small muted text fails contrast on key dark surfaces
- **Category:** Verified WCAG contrast issue
- **Severity:** Medium
- **File path:** `app/components/layout/app-footer.gjs`, `app/styles/tokens.css`, `app/templates/users.gjs`
- **Evidence:** Footer `text-slate-600` on `#020617` computes to 2.66:1; slate-500 on slate-900 computes to 3.75:1. Both are below 4.5:1 for normal-sized text. White on blue-600 computes to 5.17:1.
- **Explanation:** Low-contrast text is difficult to read, especially for low-vision users.
- **Impact:** WCAG AA contrast failure for affected text.
- **Recommendation:** Adjust foreground/background pairings and verify all semantic text states against AA thresholds.
- **Dependencies:** None; rerun contrast checks after token adoption.

### A11Y-002 — Search field has placeholder but no programmatic label
- **Category:** Component accessibility issue
- **Severity:** Medium
- **File path:** `app/components/ui/input.gjs`, `app/templates/users.gjs`
- **Evidence:** `UiInput` renders a label only when `@label` is supplied; the Users page supplies only `@placeholder`.
- **Explanation:** Assistive technologies may not receive a robust accessible name for the search control.
- **Impact:** The search field may be difficult to identify and use with assistive technology.
- **Recommendation:** Provide a visible or visually hidden label and guarantee its ID/label association in the component API.
- **Dependencies:** Resolve EMBER-001 to verify in the rendered page.

### A11Y-003 — Dropdown/modal primitives do not complete keyboard semantics
- **Category:** Component-level accessibility risk
- **Severity:** Medium
- **File path:** `app/components/ui/dropdown.gjs`, `app/components/ui/modal.gjs`
- **Evidence:** Dropdown claims listbox on its trigger but renders menu/menuitems, with no keyboard movement, Escape, or focus handling. Modal has dialog roles but no focus management; its labelled-by ID is unconditional even when its header can be hidden.
- **Explanation:** If adopted, these primitives may have incomplete keyboard and screen-reader interactions.
- **Impact:** Keyboard users may not be able to operate or exit overlays reliably.
- **Recommendation:** Choose matching ARIA patterns and implement/test the complete keyboard/focus lifecycle before using these components.
- **Dependencies:** Before these components enter a product flow.

### I18N-002 — RTL table alignment is physical, not logical
- **Category:** RTL implementation inconsistency
- **Severity:** Low
- **File path:** `app/components/user-table.gjs`, `app/components/user-table.gjs`
- **Evidence:** The table uses `text-left` and its final heading uses `text-right`, independent of document direction.
- **Explanation:** After route repair, Persian column alignment may remain English-oriented.
- **Impact:** Table layout can feel inconsistent with RTL reading order.
- **Recommendation:** Use logical start/end alignment where it should follow reading direction; explicitly isolate truly LTR data such as email addresses.
- **Dependencies:** Resolve EMBER-001 and verify in the browser.

### CODE-001 — UiPagination page-style API is inconsistent
- **Category:** Code quality / unverified component defect
- **Severity:** Low
- **File path:** `app/components/ui/pagination.gjs`, `app/components/ui/pagination.gjs`
- **Evidence:** `pageItemClasses` is a zero-argument getter reading `this.args.page/currentPage`, while the template supplies named `page` and `currentPage` arguments to it. This component is not used by the current page, so the issue was not runtime-reproduced.
- **Explanation:** The active-page styling cannot reliably use the values passed at the invocation site and may fail when rendered.
- **Impact:** Pagination may render incorrectly or fail when adopted.
- **Recommendation:** Align the component API and template invocation, then add a rendering test with active and inactive pages.
- **Dependencies:** Before adopting the generic pagination component.

### QUALITY-001 — Lint and formatting checks do not pass
- **Category:** Code quality / CI risk
- **Severity:** Medium
- **File path:** `app/components/user-table.gjs`, `app/styles/app.css`, `app/styles/tokens.css`
- **Evidence:** ESLint reports one empty Glimmer class error; Stylelint reports 32 errors; Prettier flags 7 files. Template lint passes.
- **Explanation:** Current local quality checks are inconsistent; CI using these commands can fail and future diffs may accumulate style churn.
- **Impact:** Reduced confidence in automated quality gates.
- **Recommendation:** Decide the intended formatter/linter conventions, then address failures in focused changes and enforce checks in CI.
- **Dependencies:** None; keep cleanup separate from unrelated feature work.

# L. Recommended Implementation Roadmap

1. **Phase 1 — Critical bugs and stability**
   - **Objectives:** Restore `/users` and `/users-ui` rendering; add a route acceptance test.
   - **Findings:** EMBER-001.
   - **Likely modules:** `app/routes`, `app/templates`, route tests.
   - **Dependencies:** First.
   - **Expected outcome:** Both routes render and blank-page regressions fail tests.
   - **Risk:** Medium; route/template ownership needs correction.

2. **Phase 2 — Architecture corrections**
   - **Objectives:** Choose canonical Users route; define user data boundary; decide whether Warp Drive is intended; wire interactions to actual state/data.
   - **Findings:** FUNC-001, ARCH-001, ARCH-002.
   - **Likely modules:** routes/templates, `app/data`, `app/services`, user components.
   - **Dependencies:** Phase 1 and product/API decisions.
   - **Expected outcome:** One coherent user workflow with explicit loading/error/mutation state.
   - **Risk:** Medium–high depending on backend scope.

3. **Phase 3 — Design System foundation**
   - **Objectives:** Adopt a minimal set of semantic tokens; align active/focus/disabled contrast states; document direction-aware conventions.
   - **Findings:** DS-001, A11Y-001, DS-002.
   - **Likely modules:** `app/styles/tokens.css`, `app/styles/app.css`, shared components/header.
   - **Dependencies:** None; agree on shared styling ownership first.
   - **Expected outcome:** A maintainable, testable design foundation without unnecessary abstractions.
   - **Risk:** Low–medium.

4. **Phase 4 — Component system improvements**
   - **Objectives:** Unify generic and domain table responsibility; normalize prop contracts; implement/verify button, input, pagination, modal, and dropdown behavior.
   - **Findings:** ARCH-001, FUNC-001, CODE-001, A11Y-003.
   - **Likely modules:** `app/components/ui`, `app/components/user-*`, focused integration tests.
   - **Dependencies:** Phases 1–3.
   - **Expected outcome:** Reusable components with documented and tested behavior.
   - **Risk:** Medium.

5. **Phase 5 — i18n and RTL/LTR completion**
   - **Objectives:** Translate literals/roles, standardize localized labels, adopt logical alignment, add key-parity and runtime switch tests; decide font delivery.
   - **Findings:** I18N-001, I18N-002.
   - **Likely modules:** `app/translations`, `app/components`, Users templates, styles.
   - **Dependencies:** Phase 1; ideally after Phase 3.
   - **Expected outcome:** Consistent en-us/fa-ir UI, document metadata, and RTL layout.
   - **Risk:** Medium.

6. **Phase 6 — Accessibility and responsive improvements**
   - **Objectives:** Label controls, complete keyboard/focus behavior, verify contrast and responsive navigation/table layouts at multiple viewports.
   - **Findings:** A11Y-001–003, I18N-002.
   - **Likely modules:** UI components, header/layout, route templates, accessibility tests.
   - **Dependencies:** Phases 1, 3–5.
   - **Expected outcome:** Measurable accessibility and RTL/responsive confidence.
   - **Risk:** Medium.

7. **Phase 7 — Testing and quality automation**
   - **Objectives:** Clear lint/format issues; add route acceptance, meaningful component, locale parity, RTL, and accessibility checks; ensure CI runs them.
   - **Findings:** QUALITY-001 and testing gaps in section J.
   - **Likely modules:** `tests/**`, lint/format config, CI workflows.
   - **Dependencies:** Begin early for route regression coverage; broaden as phases land.
   - **Expected outcome:** Repeatable checks for route, locale, and component regressions.
   - **Risk:** Low–medium.

# M. Questions and Unknowns

- **Verified:** Home/dashboard behavior, English/Persian translation switching without reload, `lang`/`dir` updates, Tailwind styling in `.gjs`, and both Users route failures were observed locally in Chrome.
- **Unverified:** Users-page visuals/keyboard behavior after route repair; mobile/zoom behavior; actual screen-reader experience; production bundle size/build; runtime dependency vulnerability status; real API/authentication/server behavior.
- Product decisions needed before implementation: whether `/users-ui` is temporary or should remain; intended backend/data-store source; which add/edit/delete/search/filter/pagination flows are in scope; whether a Sidebar is part of the target design; and whether Persian font assets should be bundled.
- No exploitable XSS or secret exposure was evidenced in reviewed code. No unsafe HTML APIs, network/data submission, or auth implementation were found. Dependency security was not audited with an online advisory service.

**Audit-only compliance:** No repository file was edited, created, deleted, or installed. Final Git status/diff checks were clean. No fixes were applied; implementation should wait for separate approval.
