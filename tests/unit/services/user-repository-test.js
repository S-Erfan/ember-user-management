import { module, test } from 'qunit';
import { setupTest } from 'user-management/tests/helpers';

module('Unit | Service | user-repository', function (hooks) {
  setupTest(hooks);

  test('it returns detached mock records', function (assert) {
    const repository = this.owner.lookup('service:user-repository');
    const firstRead = repository.list();
    firstRead[0].firstName = 'Changed';

    const secondRead = repository.list();

    assert.strictEqual(secondRead[0].firstName, 'Alex');
  });

  test('it calculates user counts from a supplied collection', function (assert) {
    const repository = this.owner.lookup('service:user-repository');

    assert.deepEqual(repository.statsFor(repository.list()), {
      total: 4,
      active: 2,
      inactive: 1,
    });
  });
});
