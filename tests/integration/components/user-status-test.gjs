import { module, test } from 'qunit';
import { setupRenderingTest } from 'user-management/tests/helpers';
import { render } from '@ember/test-helpers';
import UserStatus from 'user-management/components/user-status';

module('Integration | Component | user-status', function (hooks) {
  setupRenderingTest(hooks);

  test('it renders', async function (assert) {
    // Updating values is achieved using autotracking, just like in app code. For example:
    // class State { @tracked myProperty = 0; }; const state = new State();
    // and update using state.myProperty = 1; await rerender();
    // Handle any actions with function myAction(val) { ... };

    await render(<template><UserStatus /></template>);

    assert.dom().hasText('');

    // Template block usage:
    await render(
      <template>
        <UserStatus>
          template block text
        </UserStatus>
      </template>,
    );

    assert.dom().hasText('template block text');
  });
});
