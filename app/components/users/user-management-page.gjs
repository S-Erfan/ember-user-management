import Component from '@glimmer/component';
import { service } from '@ember/service';
import { pageTitle } from 'ember-page-title';
import { t } from 'ember-intl';

import AppFooter from '../layout/app-footer.gjs';
import AppHeader from '../layout/app-header.gjs';
import UiButton from '../ui/button.gjs';
import UiCard from '../ui/card.gjs';
import UiContainer from '../ui/container.gjs';
import UiInput from '../ui/input.gjs';
import UiStatCard from '../ui/stat-card.gjs';
import UserTable from '../user-table.gjs';

export default class UserManagementPage extends Component {
  @service intl;

  get totalUsers() {
    return this.intl.formatNumber(this.args.stats.total);
  }

  get activeUsers() {
    return this.intl.formatNumber(this.args.stats.active);
  }

  get inactiveUsers() {
    return this.intl.formatNumber(this.args.stats.inactive);
  }

  <template>
    {{pageTitle (t "users.title")}}

    <AppHeader />

    <div class="min-h-screen bg-background text-text-primary">
      <main class="py-space-12">
        <UiContainer @size="xl">
          <div
            class="flex flex-col justify-between gap-6 sm:flex-row sm:items-center"
          >
            <div>
              <p
                class="text-sm font-medium text-blue-400 uppercase tracking-wider"
              >
                {{@eyebrow}}
              </p>

              <h1 class="mt-2 text-3xl font-bold tracking-tight">
                {{t "users.title"}}
              </h1>

              <p class="mt-2 text-sm text-slate-400">
                {{t "users.description"}}
              </p>
            </div>

            <div class="flex items-center gap-3">
              <UiButton @variant="primary" @size="md">
                +
                {{t "users.addUser"}}
              </UiButton>
            </div>
          </div>

          <section class="mt-10 grid grid-cols-1 gap-4 sm:grid-cols-3">
            <UiStatCard
              @label={{t "users.totalUsers"}}
              @value={{this.totalUsers}}
              @caption={{t "users.statistics.totalCaption"}}
            />
            <UiStatCard
              @label={{t "users.activeUsers"}}
              @value={{this.activeUsers}}
              @caption={{t "users.statistics.activeCaption"}}
            />
            <UiStatCard
              @label={{t "users.inactiveUsers"}}
              @value={{this.inactiveUsers}}
              @caption={{t "users.statistics.inactiveCaption"}}
            />
          </section>

          <section class="mt-space-10">
            <UiCard @padding="none" @class="overflow-hidden">
              <div
                class="flex flex-col gap-space-4 border-b border-border px-space-5 py-space-4 sm:flex-row sm:items-center sm:justify-between"
              >
                <div>
                  <h2 class="font-semibold">{{t "users.allUsers"}}</h2>
                  <p class="mt-1 text-xs text-slate-500">
                    {{t "users.listDescription"}}
                  </p>
                </div>

                <div class="flex flex-wrap gap-3">
                  <UiInput
                    @id="users-search"
                    @label={{t "users.search"}}
                    @labelSrOnly={{true}}
                    @placeholder={{t "users.searchPlaceholder"}}
                    @wrapperClass="w-full sm:w-56"
                  />
                  <button
                    type="button"
                    class="rounded-lg border border-slate-700 px-4 py-2 text-sm text-slate-300 hover:bg-slate-800 transition-colors"
                  >
                    {{t "common.filter"}}
                  </button>
                </div>
              </div>

              <UserTable @users={{@users}} />

              <div
                class="flex items-center justify-between border-t border-border px-space-6 py-space-4"
              >
                <p class="text-xs text-slate-500">
                  {{t
                    "users.showing"
                    count=this.totalUsers
                    total=this.totalUsers
                  }}
                </p>

                <div class="flex gap-space-2">
                  <UiButton @variant="outline" @size="sm" @disabled={{true}}>
                    {{t "users.pagination.previous"}}
                  </UiButton>

                  <UiButton @variant="outline" @size="sm">
                    {{t "users.pagination.next"}}
                  </UiButton>
                </div>
              </div>
            </UiCard>
          </section>
        </UiContainer>
      </main>

      <AppFooter />
    </div>
  </template>
}
