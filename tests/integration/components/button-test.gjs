import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { click, render } from '@ember/test-helpers';
import UiButton from 'user-management/components/ui/button';

module('Integration | Component | ui/button', function (hooks) {
  setupRenderingTest(hooks);

  test('it renders its content with a safe default type', async function (assert) {
    await render(
      <template>
        <UiButton @variant="outline" @size="sm">
          Save changes
        </UiButton>
      </template>,
    );

    assert.dom('button').hasText('Save changes');
    assert.dom('button').hasAttribute('type', 'button');
    assert.dom('button').hasClass('border-border-interactive');
  });

  test('it disables itself while loading', async function (assert) {
    await render(
      <template>
        <UiButton @loading={{true}}>Saving</UiButton>
      </template>,
    );

    assert.dom('button').isDisabled();
    assert.dom('button').hasAttribute('aria-busy', 'true');
    assert.dom('button').hasText('Saving');
  });

  test('it respects the disabled argument', async function (assert) {
    await render(
      <template>
        <UiButton @disabled={{true}}>Unavailable</UiButton>
      </template>,
    );

    assert.dom('button').isDisabled();
  });

  test('it invokes its click callback', async function (assert) {
    this.set('clicked', false);
    this.set('handleClick', () => this.set('clicked', true));

    await render(
      <template>
        <UiButton @onClick={{this.handleClick}}>Save</UiButton>
      </template>,
    );

    await click('button');

    assert.true(this.clicked);
  });
});
