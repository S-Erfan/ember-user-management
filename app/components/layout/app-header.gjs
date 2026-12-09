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
      class="sticky top-0 z-40 w-full border-b border-border bg-background/50 backdrop-blur"
    >
      <div
        class="mx-auto flex max-w-7xl flex-wrap items-center justify-between gap-space-4 px-space-4 py-space-4 sm:px-space-6"
      >
        <div class="flex items-center gap-space-4">
          <LinkTo @route="index" class="flex items-center gap-2">
            <div
              class="flex h-8 w-8 items-center justify-center rounded-control bg-action-primary"
            >
              <span class="font-bold text-on-action">U</span>
            </div>
            <span class="text-lg font-bold tracking-tight">
              <span class="text-action-primary-hover">User</span>Management
            </span>
          </LinkTo>
        </div>

        <nav class="flex flex-wrap items-center gap-space-4 sm:gap-space-6">
          <LinkTo
            @route="index"
            class="text-body-sm text-text-secondary transition hover:text-text-primary"
          >
            {{t "navigation.dashboard"}}
          </LinkTo>

          <LinkTo
            @route="users"
            class="text-body-sm font-medium text-action-primary-hover transition hover:text-focus"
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
