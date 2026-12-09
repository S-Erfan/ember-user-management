import Component from '@glimmer/component';

export default class UiStatCard extends Component {
  get valueClasses() {
    return 'mt-3 text-3xl font-bold text-white';
  }

  get labelClasses() {
    return 'text-sm text-slate-400';
  }

  get captionClasses() {
    return 'mt-2 text-xs text-slate-500';
  }

  get iconClasses() {
    return 'w-6 h-6 text-slate-600';
  }

  <template>
    <div class="rounded-xl border border-slate-800 bg-slate-900 p-5">
      {{#if @icon}}
        <div class="mb-3">{{@icon}}</div>
      {{/if}}

      <p class={{this.labelClasses}}>{{@label}}</p>
      <p class={{this.valueClasses}}>{{@value}}</p>
      {{#if @caption}}
        <p class={{this.captionClasses}}>{{@caption}}</p>
      {{/if}}
    </div>
  </template>
}
