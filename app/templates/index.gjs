import { LinkTo } from '@ember/routing';
import { pageTitle } from 'ember-page-title';

<template>
  {{pageTitle "Home | User Management"}}

  <div class="min-h-screen bg-slate-950 text-white flex flex-col">
    <header class="w-full border-b border-slate-800">
      <div
        class="mx-auto flex max-w-6xl items-center justify-between px-6 py-5"
      >
        <LinkTo @route="index" class="text-lg font-bold tracking-tight">
          <span class="text-blue-400">User</span>Management
        </LinkTo>

        <LinkTo
          @route="users"
          class="text-sm text-slate-400 transition hover:text-white"
        >
          Users
        </LinkTo>
      </div>
    </header>

    <main class="flex flex-1 items-center justify-center px-6">
      <section class="w-full max-w-3xl text-center">
        <div
          class="mb-6 inline-flex rounded-full border border-blue-500/20 bg-blue-500/10 px-4 py-2 text-xs font-medium text-blue-400"
        >
          USER MANAGEMENT SYSTEM
        </div>

        <h1 class="text-4xl font-bold tracking-tight sm:text-6xl">
          Manage your users.
          <span class="block mt-2 text-blue-400">
            Keep things simple.
          </span>
        </h1>

        <p class="mx-auto mt-6 max-w-xl text-base leading-7 text-slate-400">
          A simple workspace to organize, monitor and manage your users from one
          place.
        </p>

        <div class="mt-10 flex flex-wrap items-center justify-center gap-4">
          <LinkTo
            @route="users"
            class="rounded-lg bg-blue-600 px-6 py-3 text-sm font-semibold text-white transition hover:bg-blue-500"
          >
            Manage Users
          </LinkTo>

          <a
            href="https://emberjs.com/"
            target="_blank"
            rel="noopener noreferrer"
            class="rounded-lg border border-slate-700 px-6 py-3 text-sm font-semibold text-slate-300 transition hover:border-slate-500 hover:text-white"
          >
            Learn More
          </a>
        </div>

        <div
          class="mt-20 grid grid-cols-3 gap-4 border-t border-slate-800 pt-8"
        >
          <div>
            <p class="text-2xl font-bold">01</p>
            <p class="mt-2 text-xs text-slate-500">Simple</p>
          </div>

          <div>
            <p class="text-2xl font-bold">02</p>
            <p class="mt-2 text-xs text-slate-500">Organized</p>
          </div>

          <div>
            <p class="text-2xl font-bold">03</p>
            <p class="mt-2 text-xs text-slate-500">Efficient</p>
          </div>
        </div>
      </section>
    </main>

    <footer class="border-t border-slate-800 px-6 py-5 text-center">
      <p class="text-xs text-slate-600">
        User Management · Built with Ember.js
      </p>
    </footer>
  </div>
</template>
