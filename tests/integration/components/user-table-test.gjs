import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UserTable from 'user-management/components/user-table';

module('Integration | Component | user-table', function (hooks) {
  setupRenderingTest(hooks);

  test('it renders', async function (assert) {
    // Updating values is achieved using autotracking, just like in app code. For example:
    // class State { @tracked myProperty = 0; }; const state = new State();
    // and update using state.myProperty = 1; await rerender();
    // Handle any actions with function myAction(val) { ... };

    await render(<template><UserTable /></template>);

    assert.dom().hasText('');

    // Template block usage:
    await render(
      <template>
        <UserTable>
          template block text
        </UserTable>
      </template>,
    );

    assert.dom().hasText('template block text');
  });
});
