import { module, test } from 'qunit';
import { setupTest } from 'user-management/tests/helpers';

module('Unit | Service | locale', function (hooks) {
  setupTest(hooks);

  test('it registers nested translations as dotted keys', async function (assert) {
    const locale = this.owner.lookup('service:locale');

    await locale.initialize();
    await locale.setLocale('en-us');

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
  });
});
