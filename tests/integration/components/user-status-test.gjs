import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UserStatus from 'user-management/components/user-status';

module('Integration | Component | user-status', function (hooks) {
  setupRenderingTest(hooks);

  test('it uses the shared status badge and localized label', async function (assert) {
    const locale = this.owner.lookup('service:locale');
    await locale.initialize();
    await locale.setLocale('en-us');

    await render(<template><UserStatus @status="active" /></template>);

    assert.dom('span').hasText('Active');
    assert.dom('span').hasClass('text-status-success');
  });
});
