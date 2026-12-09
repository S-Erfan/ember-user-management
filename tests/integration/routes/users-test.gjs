import { module, test } from 'qunit';
import { setupApplicationTest } from 'user-management/tests/helpers';
import { currentURL, select, visit } from '@ember/test-helpers';

module('Integration | Route | users', function (hooks) {
  setupApplicationTest(hooks);

  hooks.beforeEach(async function () {
    const locale = this.owner.lookup('service:locale');
    await locale.initialize();
    await locale.setLocale('en-us');
  });

  test('it renders the users route from repository data', async function (assert) {
    await visit('/users');

    assert.strictEqual(currentURL(), '/users');
    assert.dom('h1').hasText('Users');
    assert.dom('tbody tr').exists({ count: 4 });
  });

  test('it keeps users-ui and its distinct page label', async function (assert) {
    await visit('/users-ui');

    assert.strictEqual(currentURL(), '/users-ui');
    assert.dom('h1').hasText('Users');
    assert.ok(
      document.querySelector('main').textContent.includes('Management'),
    );
    assert.dom('tbody tr').exists({ count: 4 });
  });

  test('it switches locale and direction without leaving the route', async function (assert) {
    await visit('/users');
    await select('select', 'fa-ir');

    assert.strictEqual(currentURL(), '/users');
    assert.strictEqual(document.documentElement.lang, 'fa-ir');
    assert.strictEqual(document.documentElement.dir, 'rtl');
    assert.dom('h1').hasText('کاربران');
    assert.dom('label').hasText('جستجوی کاربران');
    assert.dom('tbody button').hasAttribute('aria-label', 'مشاهده Alex Morgan');
  });
});
