import { module, test } from 'qunit';
import { setupTest } from 'user-management/tests/helpers';
import enTranslations from '../../../app/translations/en-us';
import faTranslations from '../../../app/translations/fa-ir';

function translationKeys(translations, prefix = '') {
  return Object.entries(translations).flatMap(([key, value]) => {
    const path = prefix ? `${prefix}.${key}` : key;

    return typeof value === 'string' ? [path] : translationKeys(value, path);
  });
}

module('Unit | Service | locale', function (hooks) {
  setupTest(hooks);

  test('supported locale dictionaries have matching keys', function (assert) {
    assert.deepEqual(
      translationKeys(faTranslations).sort(),
      translationKeys(enTranslations).sort(),
    );
  });

  test('it registers nested translations as dotted keys and updates direction', async function (assert) {
    const locale = this.owner.lookup('service:locale');

    await locale.initialize();
    await locale.setLocale('en-us');

    assert.strictEqual(locale.direction, 'ltr');
    assert.strictEqual(document.documentElement.lang, 'en-US');
    assert.strictEqual(document.documentElement.dir, 'ltr');
    assert.strictEqual(
      locale.intl.t('home.title'),
      'Welcome to User Management',
    );
    assert.strictEqual(locale.intl.t('home.manageUsers'), 'Manage Users');
    assert.strictEqual(locale.intl.t('users.fields.name'), 'Full Name');
    assert.strictEqual(locale.intl.t('common.filter'), 'Filter');
    assert.strictEqual(locale.intl.t('users.pagination.next'), 'Next');

    await locale.setLocale('fa-ir');

    assert.strictEqual(
      locale.intl.t('home.title'),
      'به سیستم مدیریت کاربران خوش آمدید',
    );
    assert.strictEqual(locale.intl.t('home.manageUsers'), 'مدیریت کاربران');
    assert.strictEqual(locale.direction, 'rtl');
    assert.strictEqual(document.documentElement.lang, 'fa-IR');
    assert.strictEqual(document.documentElement.dir, 'rtl');
    assert.strictEqual(locale.intl.formatNumber(4), '۴');
  });
});
