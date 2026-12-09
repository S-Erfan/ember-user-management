import Route from '@ember/routing/route';
import { pageTitle } from 'ember-page-title';
import AppHeader from '../components/layout/app-header.gjs';
import AppFooter from '../components/layout/app-footer.gjs';
import UserTable from '../components/user-table.gjs';
import UiButton from '../components/ui/button.gjs';
import UiStatCard from '../components/ui/stat-card.gjs';
import UiInput from '../components/ui/input.gjs';
import { users } from '../data/users.js';
import { t } from 'ember-intl';

export default class UsersRoute extends Route {
  get totalUsers() {
    return users.length;
  }

  get activeUsers() {
    return users.filter((u) => u.status === 'active').length;
  }

  get inactiveUsers() {
    return users.filter((u) => u.status === 'inactive').length;
  }

  <template>
    {{pageTitle (t "users.title")}}

    <AppHeader />

    <div class="min-h-screen bg-slate-950 text-white">
      <main class="mx-auto max-w-7xl px-6 py-12">
        <div
          class="flex flex-col justify-between gap-6 sm:flex-row sm:items-center"
        >
          <div>
            <p
              class="text-sm font-medium text-blue-400 uppercase tracking-wider"
            >
              {{t "users.title"}}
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
            @caption="All registered users"
          />
          <UiStatCard
            @label={{t "users.activeUsers"}}
            @value={{this.activeUsers}}
            @caption="Currently active"
          />
          <UiStatCard
            @label={{t "users.inactiveUsers"}}
            @value={{this.inactiveUsers}}
            @caption="Currently inactive"
          />
        </section>

        <section
          class="mt-10 overflow-hidden rounded-xl border border-slate-800 bg-slate-900"
        >
          <div
            class="flex flex-col gap-4 border-b border-slate-800 p-5 sm:flex-row sm:items-center sm:justify-between"
          >
            <div>
              <h2 class="font-semibold">{{t "users.allUsers"}}</h2>
              <p class="mt-1 text-xs text-slate-500">
                A list of all users in your workspace.
              </p>
            </div>

            <div class="flex flex-wrap gap-3">
              <UiInput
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

          <div class="overflow-x-auto">
            <UserTable @users={{users}} />
          </div>

          <div
            class="flex items-center justify-between border-t border-slate-800 px-6 py-4"
          >
            <p class="text-xs text-slate-500">
              Showing
              {{this.totalUsers}}
              of
              {{this.totalUsers}}
              users
            </p>

            <div class="flex gap-2">
              <button
                type="button"
                disabled
                class="rounded-lg border border-slate-800 px-3 py-2 text-xs text-slate-600"
              >
                {{t "users.pagination.previous"}}
              </button>

              <button
                type="button"
                class="rounded-lg border border-slate-700 px-3 py-2 text-xs text-slate-300 hover:bg-slate-800 transition-colors"
              >
                {{t "users.pagination.next"}}
              </button>
            </div>
          </div>
        </section>
      </main>

      <AppFooter />
    </div>
  </template>
}
