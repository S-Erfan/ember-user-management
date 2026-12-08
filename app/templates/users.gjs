import { pageTitle } from 'ember-page-title';

import { users } from '../data/users.js';
import UserTable from '../components/user-table.gjs';

<template>
  {{pageTitle "Users"}}

  <main class="mx-auto max-w-7xl px-6 py-12">
    <h1 class="text-3xl font-bold">Users</h1>

    <p class="mt-2 text-sm text-slate-400">
      Manage your application users.
    </p>

    <section
      class="mt-8 overflow-hidden rounded-xl border border-slate-800 bg-slate-900"
    >
      <UserTable @users={{users}} />
    </section>
  </main>
</template>
