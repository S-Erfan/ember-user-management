import { LinkTo } from '@ember/routing';
import { pageTitle } from 'ember-page-title';
import AppHeader from '../components/layout/app-header.gjs';
import AppFooter from '../components/layout/app-footer.gjs';
import { t } from 'ember-intl';

<template>
  {{pageTitle (t "common.appName")}}

  <AppHeader />

  <main class="flex flex-1 items-center justify-center px-6 my-6 min-h-[80svh]">
    <section class="w-full max-w-3xl text-center">
      <div
        class="mb-6 inline-flex rounded-full border border-blue-500/20 bg-blue-500/10 px-4 py-2 text-xs font-medium text-blue-400"
      >
        {{t "users.title"}}
      </div>

      <h1 class="text-4xl font-bold tracking-tight sm:text-6xl">
        {{t "home.title"}}
        <span class="block mt-2 text-blue-400">
          {{t "home.subtitle"}}
        </span>
      </h1>

      <p class="mx-auto mt-6 max-w-xl text-base leading-7 text-slate-400">
        {{t "home.description"}}
      </p>

      <div class="mt-10 flex flex-wrap items-center justify-center gap-4">
        <LinkTo
          @route="users"
          class="rounded-lg bg-blue-600 px-6 py-3 text-sm font-semibold text-white transition hover:bg-blue-500"
        >
          {{t "home.manageUsers"}}
        </LinkTo>

        <a
          href="https://emberjs.com/"
          target="_blank"
          rel="noopener noreferrer"
          class="rounded-lg border border-slate-700 px-6 py-3 text-sm font-semibold text-slate-300 transition hover:border-slate-500 hover:text-white"
        >
          {{t "home.learnMore"}}
        </a>
      </div>

      <div
        class="mt-20 grid grid-cols-3 gap-4 border-t border-slate-800 pt-8"
      >
        <div>
          <p class="text-2xl font-bold">01</p>
          <p class="mt-2 text-xs text-slate-500">{{t "home.simple"}}</p>
        </div>

        <div>
          <p class="text-2xl font-bold">02</p>
          <p class="mt-2 text-xs text-slate-500">{{t "home.organized"}}</p>
        </div>

        <div>
          <p class="text-2xl font-bold">03</p>
          <p class="mt-2 text-xs text-slate-500">{{t "home.efficient"}}</p>
        </div>
      </div>
    </section>
  </main>

  <AppFooter />
</template>
