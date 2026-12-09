import Component from '@glimmer/component';

export default class UiEmptyState extends Component {
  get iconClasses() {
    return 'w-12 h-12 mx-auto text-slate-600';
  }

  <template>
    <div class="text-center py-12">
      <div class={{this.iconClasses}}>
        {{#if @icon}}
          {{@icon}}
        {{else}}
          <svg
            width="24"
            height="24"
            viewBox="0 0 24 24"
            fill="none"
            stroke="currentColor"
            stroke-width="1.5"
            stroke-linecap="round"
            stroke-linejoin="round"
          >
            <path d="M20 13V6a2 2 0 0 0-2-2H6a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2z"></path>
          </svg>
        {{/if}}
      </div>

      {{#if @title}}
        <h3 class="mt-4 text-sm font-semibold text-white">{{@title}}</h3>
      {{/if}}

      {{#if @description}}
        <p class="mt-1 text-sm text-slate-500">{{@description}}</p>
      {{/if}}

      {{#if @action}}
        <div class="mt-6">{{yield to="action"}}</div>
      {{/if}}
    </div>
  </template>
}
