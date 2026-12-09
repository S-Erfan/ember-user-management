# Localization and direction

The supported ember-intl locale identifiers are `en-us` and `fa-ir`. Catalogs are maintained in `app/translations/en-us.js` and `app/translations/fa-ir.js`; keep their nested key structures aligned.

## Runtime flow

- `app/routes/application.js` awaits `locale.initialize()` before route rendering.
- `app/services/locale.js` registers both dictionaries as dotted keys for ember-intl, restores the stored locale, and updates the document.
- `app/utils/locale-config.js` is the source of locale metadata, direction, canonical HTML language tag, and storage key.
- The header's `LanguageSwitcher` calls `locale.setLocale()`; it updates the active app without a page reload and persists the selection in local storage.
- HTML uses canonical BCP 47 tags (`en-US`, `fa-IR`) and matching `dir` values (`ltr`, `rtl`); the service's internal IDs remain lowercase.

## Adding messages

1. Add the same nested key to both dictionaries.
2. Use `t` in templates or `intl.t()` in component/service logic.
3. Use ICU placeholders for dynamic values, keeping placeholder names consistent across locales.
4. Run the locale tests; they check catalog key parity, dotted lookup, and direction updates.

Do not hardcode translated role/status labels or accessible names. Locale-aware numeric display should use `intl.formatNumber()`, as the Users page does for counts. For dates or currency when those values are introduced, use ember-intl's `formatDate()` / `formatNumber()` options rather than manually formatting strings. No date or currency fields currently exist in the mock data.

Use logical CSS properties and start/end alignment for direction-sensitive layouts. Email addresses and other explicitly LTR identifiers may remain LTR when their content requires it.
