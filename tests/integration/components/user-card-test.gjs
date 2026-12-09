import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UserCard from 'user-management/components/user-card';

module('Integration | Component | user-card', function (hooks) {
  setupRenderingTest(hooks);

  test('it displays the supplied user details', async function (assert) {
    this.set('user', {
      firstName: 'Alex',
      lastName: 'Morgan',
      email: 'alex@example.com',
    });

    await render(<template><UserCard @user={{this.user}} /></template>);

    assert.dom('h2').hasText('Alex Morgan');
    assert.dom('p').hasText('alex@example.com');
  });
});
