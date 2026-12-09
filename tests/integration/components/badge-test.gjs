import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UiBadge from 'user-management/components/ui/badge';

module('Integration | Component | ui/badge', function (hooks) {
  setupRenderingTest(hooks);

  test('it renders content with a semantic status variant', async function (assert) {
    await render(
      <template>
        <UiBadge @variant="success">Active</UiBadge>
      </template>,
    );

    assert.dom('span').hasText('Active');
    assert.dom('span').hasClass('text-status-success');
  });
});
