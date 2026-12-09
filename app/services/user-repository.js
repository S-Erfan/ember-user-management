import Service from '@ember/service';
import { users as mockUsers } from '../data/users';

export default class UserRepository extends Service {
  list() {
    return mockUsers.map((user) => ({ ...user }));
  }

  statsFor(users) {
    return {
      total: users.length,
      active: users.filter((user) => user.status === 'active').length,
      inactive: users.filter((user) => user.status === 'inactive').length,
    };
  }
}
