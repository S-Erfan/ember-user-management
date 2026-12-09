import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UserRow from 'user-management/components/user-row';

module('Integration | Component | user-row', function (hooks) {
  setupRenderingTest(hooks);

  test('it displays a user and gives its action an accessible name', async function (assert) {
    const locale = this.owner.lookup('service:locale');
    await locale.initialize();
    await locale.setLocale('en-us');

    this.set('user', {
      firstName: 'Alex',
      lastName: 'Morgan',
      email: 'alex@example.com',
      role: 'admin',
      status: 'active',
    });

    await render(
      <template>
        <table>
          <tbody>
            <UserRow @user={{this.user}} />
          </tbody>
        </table>
      </template>,
    );

    assert
      .dom('tbody tr')
      .hasText('Alex Morgan alex@example.com Admin Active View');
    assert.dom('tbody button').hasAttribute('aria-label', 'View Alex Morgan');
  });
});
