import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { fillIn, render } from '@ember/test-helpers';
import UiInput from 'user-management/components/ui/input';

module('Integration | Component | ui/input', function (hooks) {
  setupRenderingTest(hooks);

  test('it associates its label with the input and emits changes', async function (assert) {
    this.set('capturedValue', '');
    this.set('handleInput', (value) => this.set('capturedValue', value));

    await render(
      <template>
        <UiInput
          @id="email"
          @label="Email address"
          @onInput={{this.handleInput}}
        />
      </template>,
    );

    assert.dom('label').hasAttribute('for', 'email');
    assert.dom('#email').hasAttribute('id', 'email');

    await fillIn('#email', 'alex@example.com');

    assert.strictEqual(this.capturedValue, 'alex@example.com');
  });

  test('it describes an invalid input with its error message', async function (assert) {
    await render(
      <template>
        <UiInput
          @id="email"
          @label="Email address"
          @error={{true}}
          @errorMessage="Enter a valid email address."
        />
      </template>,
    );

    assert.dom('#email').hasAttribute('aria-invalid', 'true');
    assert.dom('#email').hasAttribute('aria-describedby', 'email-error');
    assert.dom('#email-error').hasText('Enter a valid email address.');
  });

  test('it respects the disabled argument', async function (assert) {
    await render(
      <template>
        <UiInput @id="email" @label="Email address" @disabled={{true}} />
      </template>,
    );

    assert.dom('#email').isDisabled();
  });
});
