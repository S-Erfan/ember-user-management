import Component from '@glimmer/component';
import { action } from '@ember/object';
import { tracked } from '@glimmer/tracking';
import { LinkTo } from '@ember/routing';
import { service } from '@ember/service';
import { t } from 'ember-intl';

import LanguageSwitcher from '../shared/language-switcher.gjs';

export default class AppHeader extends Component {
  @service locale;

  @tracked showUserMenu = false;

  @action
  toggleUserMenu() {
    this.showUserMenu = !this.showUserMenu;
  }

  @action
  closeUserMenu() {
    this.showUserMenu = false;
  }

  <template>
    <header
      class="w-full border-b border-slate-800 bg-slate-950/50 backdrop-blur sticky top-0 z-40"
    >
      <div
        class="mx-auto flex max-w-7xl items-center justify-between px-6 py-4"
      >
        <div class="flex items-center gap-4">
          <LinkTo @route="index" class="flex items-center gap-2">
            <div
              class="w-8 h-8 rounded-lg bg-blue-600 flex items-center justify-center"
            >
              <span class="text-white font-bold">U</span>
            </div>
            <span class="text-lg font-bold tracking-tight">
              <span class="text-blue-400">User</span>Management
            </span>
          </LinkTo>
        </div>

        <nav class="flex items-center gap-6">
          <LinkTo
            @route="index"
            class="text-sm text-slate-400 transition hover:text-white"
          >
            {{t "navigation.dashboard"}}
          </LinkTo>

          <LinkTo
            @route="users"
            class="text-sm font-medium text-blue-400 transition hover:text-blue-300"
          >
            {{t "navigation.users"}}
          </LinkTo>

          <div class="relative inline-block">

            <LanguageSwitcher />
          </div>
        </nav>
      </div>
    </header>
  </template>
}
