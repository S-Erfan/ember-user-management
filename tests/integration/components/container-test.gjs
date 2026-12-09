import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UiContainer from 'user-management/components/ui/container';

module('Integration | Component | ui/container', function (hooks) {
  setupRenderingTest(hooks);

  test('it constrains content to the selected size', async function (assert) {
    await render(
      <template>
        <UiContainer @size="lg" @class="test-container">
          User management
        </UiContainer>
      </template>,
    );

    assert.dom('.test-container').hasText('User management');
    assert.dom('.test-container').hasClass('max-w-5xl');
    assert.dom('.test-container').hasClass('mx-auto');
  });
});
