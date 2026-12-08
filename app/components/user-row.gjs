import UserStatus from './user-status.gjs';

<template>
  <tr class="border-b border-slate-800 hover:bg-slate-800/40">
    <td class="px-6 py-5 font-medium">
      {{@user.firstName}}
      {{@user.lastName}}
    </td>

    <td class="px-6 py-5 text-slate-400">
      {{@user.email}}
    </td>

    <td class="px-6 py-5 text-slate-300">
      {{@user.role}}
    </td>

    <td class="px-6 py-5">
      <UserStatus @status={{@user.status}} />
    </td>

    <td class="px-6 py-5 text-right">
      <button type="button" class="text-blue-400 hover:text-blue-300">
        View
      </button>
    </td>
  </tr>
</template>
