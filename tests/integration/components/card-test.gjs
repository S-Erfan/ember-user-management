import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UiCard from 'user-management/components/ui/card';

module('Integration | Component | ui/card', function (hooks) {
  setupRenderingTest(hooks);

  test('it composes content inside an elevated card', async function (assert) {
    await render(
      <template>
        <UiCard @variant="elevated" @padding="none" @class="test-card">
          Account details
        </UiCard>
      </template>,
    );

    assert.dom('.test-card').hasText('Account details');
    assert.dom('.test-card').hasClass('shadow-card');
    assert.dom('.test-card').hasClass('p-0');
  });
});
