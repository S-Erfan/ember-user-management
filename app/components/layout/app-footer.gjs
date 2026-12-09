import Component from '@glimmer/component';
import { t } from 'ember-intl';

export default class AppFooter extends Component {
  get currentYear() {
    return new Date().getFullYear();
  }

  <template>
    <footer class="border-t border-border px-space-6 py-space-5 text-center">
      <p class="text-label text-text-muted">
        {{t "common.footer" year=this.currentYear}}
      </p>
    </footer>
  </template>
}
