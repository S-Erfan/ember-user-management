import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UserCard from 'user-management/components/user-card';

module('Integration | Component | user-card', function (hooks) {
  setupRenderingTest(hooks);

  test('it renders', async function (assert) {
    // Updating values is achieved using autotracking, just like in app code. For example:
    // class State { @tracked myProperty = 0; }; const state = new State();
    // and update using state.myProperty = 1; await rerender();
    // Handle any actions with function myAction(val) { ... };

    await render(<template><UserCard /></template>);

    assert.dom().hasText('');

    // Template block usage:
    await render(
      <template>
        <UserCard>
          template block text
        </UserCard>
      </template>,
    );

    assert.dom().hasText('template block text');
  });
});
