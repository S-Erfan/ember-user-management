import Service from '@ember/service';
import { tracked } from '@glimmer/tracking';
import { action } from '@ember/object';
import { service } from '@ember/service';

import enTranslations from '../translations/en-us';
import faTranslations from '../translations/fa-ir';

import {
  DEFAULT_LOCALE,
  AVAILABLE_LOCALES,
  LOCALE_CONFIG,
  LOCALE_STORAGE_KEY,
} from '../utils/locale-config';

function flattenTranslations(translations, prefix = '') {
  return Object.entries(translations).reduce((flattened, [key, value]) => {
    const translationKey = prefix ? `${prefix}.${key}` : key;

    if (typeof value === 'string') {
      flattened[translationKey] = value;
    } else {
      Object.assign(flattened, flattenTranslations(value, translationKey));
    }

    return flattened;
  }, {});
}

export default class LocaleService extends Service {
  @service intl;

  @tracked currentLocale = DEFAULT_LOCALE;
  @tracked isInitialized = false;

  get availableLocales() {
    return AVAILABLE_LOCALES;
  }

  get currentConfig() {
    return LOCALE_CONFIG[this.currentLocale];
  }

  get direction() {
    return this.currentConfig.direction;
  }

  get isRTL() {
    return this.direction === 'rtl';
  }

  /**
   * Initialize translations and restore saved locale.
   * Call this once before the application renders.
   */
  async initialize() {
    if (this.isInitialized) {
      return;
    }

    this.intl.addTranslations('en-us', flattenTranslations(enTranslations));
    this.intl.addTranslations('fa-ir', flattenTranslations(faTranslations));

    const locale = this._getStoredLocale();

    await this.intl.setLocale([locale]);

    this.currentLocale = locale;
    this._updateDocument(locale);

    this.isInitialized = true;
  }

  /**
   * Change application locale.
   */
  @action
  async setLocale(locale) {
    if (!AVAILABLE_LOCALES.includes(locale)) {
      return;
    }

    if (locale === this.currentLocale && this.isInitialized) {
      return;
    }

    await this.intl.setLocale([locale]);

    this.currentLocale = locale;

    this._persistLocale(locale);
    this._updateDocument(locale);
  }

  /**
   * Read saved locale safely.
   */
  _getStoredLocale() {
    if (typeof localStorage === 'undefined') {
      return DEFAULT_LOCALE;
    }

    try {
      const storedLocale = localStorage.getItem(LOCALE_STORAGE_KEY);

      return AVAILABLE_LOCALES.includes(storedLocale)
        ? storedLocale
        : DEFAULT_LOCALE;
    } catch {
      return DEFAULT_LOCALE;
    }
  }

  /**
   * Persist selected locale.
   */
  _persistLocale(locale) {
    if (typeof localStorage === 'undefined') {
      return;
    }

    try {
      localStorage.setItem(LOCALE_STORAGE_KEY, locale);
    } catch {
      // Storage may be unavailable.
    }
  }

  /**
   * Update HTML language and direction.
   */
  _updateDocument(locale) {
    if (typeof document === 'undefined') {
      return;
    }

    const config = LOCALE_CONFIG[locale];

    document.documentElement.lang = config.htmlLang;
    document.documentElement.dir = config.direction;

    document.documentElement.dataset.locale = locale;
  }
}
