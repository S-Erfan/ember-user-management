import UserRow from './user-row.gjs';
import { t } from 'ember-intl';

<template>
  <div class="overflow-x-auto">
    <table class="w-full min-w-full border-collapse text-start text-body-sm">
      <caption class="sr-only">{{t "users.tableCaption"}}</caption>
      <thead class="bg-background/60">
        <tr>
          <th
            scope="col"
            class="border-b border-border px-space-6 py-space-4 text-label font-medium text-text-muted uppercase"
          >
            {{t "users.name"}}
          </th>
          <th
            scope="col"
            class="border-b border-border px-space-6 py-space-4 text-label font-medium text-text-muted uppercase"
          >
            {{t "users.email"}}
          </th>
          <th
            scope="col"
            class="border-b border-border px-space-6 py-space-4 text-label font-medium text-text-muted uppercase"
          >
            {{t "users.role"}}
          </th>
          <th
            scope="col"
            class="border-b border-border px-space-6 py-space-4 text-label font-medium text-text-muted uppercase"
          >
            {{t "users.status"}}
          </th>
          <th
            scope="col"
            class="border-b border-border px-space-6 py-space-4 text-end text-label font-medium text-text-muted uppercase"
          >
            {{t "users.actions"}}
          </th>
        </tr>
      </thead>

      <tbody class="divide-y divide-border">
        {{#each @users key="id" as |user|}}
          <UserRow @user={{user}} />
        {{else}}
          <tr>
            <td
              colspan="5"
              class="px-space-6 py-space-12 text-center text-text-muted"
            >
              {{t "users.noUsers"}}
            </td>
          </tr>
        {{/each}}
      </tbody>
    </table>
  </div>
</template>
