import Route from '@ember/routing/route';
import { service } from '@ember/service';

export default class ApplicationRoute extends Route {
  @service locale;

  async beforeModel() {
    await this.locale.initialize();
  }
}
