import { module, test } from 'qunit';
import { setupTest } from 'user-management/tests/helpers';

module('Unit | Route | users-ui', function (hooks) {
  setupTest(hooks);

  test('it exists', function (assert) {
    let route = this.owner.lookup('route:users-ui');
    assert.ok(route);
  });
});
