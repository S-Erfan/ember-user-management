import { LinkTo } from '@ember/routing';
import { pageTitle } from 'ember-page-title';

<template>
  {{pageTitle "Users Ui"}}

  <div class="min-h-screen bg-slate-950 text-white">
    {{!-- <!-- Header --> --}}
    <header class="border-b border-slate-800">
      <div
        class="mx-auto flex max-w-7xl items-center justify-between px-6 py-5"
      >
        <LinkTo @route="index" class="text-lg font-bold">
          <span class="text-blue-400">User</span>Management
        </LinkTo>

        <nav class="flex items-center gap-6 text-sm">
          <LinkTo
            @route="index"
            class="text-slate-400 transition hover:text-white"
          >
            Home
          </LinkTo>

          <LinkTo @route="users" class="font-medium text-blue-400">
            Users
          </LinkTo>
        </nav>
      </div>
    </header>

    {{!-- <!-- Main --> --}}
    <main class="mx-auto max-w-7xl px-6 py-12">
      {{!-- <!-- Page Heading --> --}}
      <div
        class="flex flex-col justify-between gap-6 sm:flex-row sm:items-center"
      >
        <div>
          <p class="text-sm font-medium text-blue-400">MANAGEMENT</p>

          <h1 class="mt-2 text-3xl font-bold tracking-tight">
            Users
          </h1>

          <p class="mt-2 text-sm text-slate-400">
            Manage and organize your application users.
          </p>
        </div>

        <button
          type="button"
          class="rounded-lg bg-blue-600 px-5 py-3 text-sm font-semibold transition hover:bg-blue-500"
        >
          + Add User
        </button>
      </div>

      {{!-- <!-- Stats --> --}}
      <section class="mt-10 grid grid-cols-1 gap-4 sm:grid-cols-3">
        <div class="rounded-xl border border-slate-800 bg-slate-900 p-5">
          <p class="text-sm text-slate-400">Total Users</p>
          <p class="mt-3 text-3xl font-bold">128</p>
          <p class="mt-2 text-xs text-slate-500">All registered users</p>
        </div>

        <div class="rounded-xl border border-slate-800 bg-slate-900 p-5">
          <p class="text-sm text-slate-400">Active Users</p>
          <p class="mt-3 text-3xl font-bold text-emerald-400">96</p>
          <p class="mt-2 text-xs text-slate-500">Currently active</p>
        </div>

        <div class="rounded-xl border border-slate-800 bg-slate-900 p-5">
          <p class="text-sm text-slate-400">Inactive Users</p>
          <p class="mt-3 text-3xl font-bold text-amber-400">32</p>
          <p class="mt-2 text-xs text-slate-500">Currently inactive</p>
        </div>
      </section>

      {{!-- <!-- Users Table --> --}}
      <section
        class="mt-10 overflow-hidden rounded-xl border border-slate-800 bg-slate-900"
      >
        <div
          class="flex flex-col gap-4 border-b border-slate-800 p-5 sm:flex-row sm:items-center sm:justify-between"
        >
          <div>
            <h2 class="font-semibold">All Users</h2>
            <p class="mt-1 text-xs text-slate-500">
              A list of all users in your workspace.
            </p>
          </div>

          <div class="flex flex-wrap gap-3">
            <input
              aria-label="test"
              type="search"
              placeholder="Search users..."
              class="w-full rounded-lg border border-slate-700 bg-slate-950 px-4 py-2 text-sm text-white outline-none placeholder:text-slate-600 focus:border-blue-500 sm:w-56"
            />

            <button
              type="button"
              class="rounded-lg border border-slate-700 px-4 py-2 text-sm text-slate-300 hover:bg-slate-800"
            >
              Filter
            </button>
          </div>
        </div>

        <div class="overflow-x-auto">
          <table class="w-full min-w-[650px] text-left text-sm">
            <thead class="bg-slate-950/60 text-xs uppercase text-slate-500">
              <tr>
                <th class="px-6 py-4 font-medium">Name</th>
                <th class="px-6 py-4 font-medium">Email</th>
                <th class="px-6 py-4 font-medium">Role</th>
                <th class="px-6 py-4 font-medium">Status</th>
                <th class="px-6 py-4 text-right font-medium">Action</th>
              </tr>
            </thead>

            <tbody class="divide-y divide-slate-800">
              <tr class="transition hover:bg-slate-800/40">
                <td class="px-6 py-5 font-medium">Alex Morgan</td>
                <td class="px-6 py-5 text-slate-400">alex@example.com</td>
                <td class="px-6 py-5 text-slate-300">Admin</td>
                <td class="px-6 py-5">
                  <span
                    class="rounded-full bg-emerald-500/10 px-3 py-1 text-xs text-emerald-400"
                  >
                    Active
                  </span>
                </td>
                <td class="px-6 py-5 text-right">
                  <button
                    type="button"
                    class="text-blue-400 hover:text-blue-300"
                  >
                    View
                  </button>
                </td>
              </tr>

              <tr class="transition hover:bg-slate-800/40">
                <td class="px-6 py-5 font-medium">Sarah Johnson</td>
                <td class="px-6 py-5 text-slate-400">sarah@example.com</td>
                <td class="px-6 py-5 text-slate-300">Editor</td>
                <td class="px-6 py-5">
                  <span
                    class="rounded-full bg-emerald-500/10 px-3 py-1 text-xs text-emerald-400"
                  >
                    Active
                  </span>
                </td>
                <td class="px-6 py-5 text-right">
                  <button
                    type="button"
                    class="text-blue-400 hover:text-blue-300"
                  >
                    View
                  </button>
                </td>
              </tr>

              <tr class="transition hover:bg-slate-800/40">
                <td class="px-6 py-5 font-medium">Michael Chen</td>
                <td class="px-6 py-5 text-slate-400">michael@example.com</td>
                <td class="px-6 py-5 text-slate-300">User</td>
                <td class="px-6 py-5">
                  <span
                    class="rounded-full bg-amber-500/10 px-3 py-1 text-xs text-amber-400"
                  >
                    Inactive
                  </span>
                </td>
                <td class="px-6 py-5 text-right">
                  <button
                    type="button"
                    class="text-blue-400 hover:text-blue-300"
                  >
                    View
                  </button>
                </td>
              </tr>

              <tr class="transition hover:bg-slate-800/40">
                <td class="px-6 py-5 font-medium">Emma Wilson</td>
                <td class="px-6 py-5 text-slate-400">emma@example.com</td>
                <td class="px-6 py-5 text-slate-300">User</td>
                <td class="px-6 py-5">
                  <span
                    class="rounded-full bg-emerald-500/10 px-3 py-1 text-xs text-emerald-400"
                  >
                    Active
                  </span>
                </td>
                <td class="px-6 py-5 text-right">
                  <button
                    type="button"
                    class="text-blue-400 hover:text-blue-300"
                  >
                    View
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <div
          class="flex items-center justify-between border-t border-slate-800 px-6 py-4"
        >
          <p class="text-xs text-slate-500">
            Showing 4 of 128 users
          </p>

          <div class="flex gap-2">
            <button
              type="button"
              disabled
              class="rounded-lg border border-slate-800 px-3 py-2 text-xs text-slate-600"
            >
              Previous
            </button>

            <button
              type="button"
              class="rounded-lg border border-slate-700 px-3 py-2 text-xs text-slate-300 hover:bg-slate-800"
            >
              Next
            </button>
          </div>
        </div>
      </section>
    </main>
  </div>
</template>
