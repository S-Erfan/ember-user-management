import Component from '@glimmer/component';

export default class AppFooter extends Component {
  get currentYear() {
    return new Date().getFullYear();
  }

  <template>
    <footer class="border-t border-slate-800 px-6 py-5 text-center">
      <p class="text-xs text-slate-600">
        User Management · Built with Ember.js &copy; {{this.currentYear}}
      </p>
    </footer>
  </template>
}
