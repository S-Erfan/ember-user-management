import Route from '@ember/routing/route';
import { service } from '@ember/service';

export default class UsersUiRoute extends Route {
  @service userRepository;

  model() {
    const users = this.userRepository.list();

    return {
      users,
      stats: this.userRepository.statsFor(users),
    };
  }
}
