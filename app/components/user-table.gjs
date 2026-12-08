import UserRow from './user-row.gjs';

<template>
  <div class="overflow-x-auto">
    <table class="w-full min-w-[650px] text-left text-sm">
      <thead class="bg-slate-950/60 text-xs uppercase text-slate-500">
        <tr>
          <th class="px-6 py-4">Name</th>
          <th class="px-6 py-4">Email</th>
          <th class="px-6 py-4">Role</th>
          <th class="px-6 py-4">Status</th>
          <th class="px-6 py-4 text-right">Action</th>
        </tr>
      </thead>

      <tbody class="divide-y divide-slate-800">
        {{#each @users key="id" as |user|}}
          <UserRow @user={{user}} />
        {{else}}
          <tr>
            <td colspan="5" class="px-6 py-12 text-center text-slate-500">
              No users found.
            </td>
          </tr>
        {{/each}}
      </tbody>
    </table>
  </div>
</template>
