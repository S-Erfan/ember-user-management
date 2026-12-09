import Component from '@glimmer/component';

export default class UserCard extends Component {
  get user() {
    return this.args.user ?? {};
  }

  get fullName() {
    return `${this.user.firstName ?? ''} ${this.user.lastName ?? ''}`.trim();
  }

  <template>
    <article class="user-card rounded-xl border border-slate-800 bg-slate-900 p-6">
      <h2 class="text-lg font-semibold text-white">{{this.fullName}}</h2>
      <p class="mt-1 text-sm text-slate-400">{{this.user.email}}</p>
    </article>
  </template>
}
