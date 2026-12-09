import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UserTable from 'user-management/components/user-table';

module('Integration | Component | user-table', function (hooks) {
  setupRenderingTest(hooks);

  test('it renders the repository users and a captioned table', async function (assert) {
    const locale = this.owner.lookup('service:locale');
    const userRepository = this.owner.lookup('service:user-repository');
    await locale.initialize();
    await locale.setLocale('en-us');

    this.set('users', userRepository.list());

    await render(<template><UserTable @users={{this.users}} /></template>);

    assert.dom('caption').hasText('Users and their account details');
    assert.dom('tbody tr').exists({ count: 4 });
  });
});
