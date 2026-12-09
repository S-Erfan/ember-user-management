import Component from '@glimmer/component';

export default class UiCard extends Component {
  get classes() {
    const { variant = 'default', class: customClass } = this.args;

    const base =
      'rounded-xl border border-slate-800 bg-slate-900 transition-colors hover:border-slate-700';

    const variants = {
      default: '',
      interactive: 'hover:bg-slate-800 cursor-pointer',
      elevated: 'shadow-lg',
    };

    const padding = this.bodyClasses;

    return [base, variants[variant] || '', padding, customClass || '']
      .filter(Boolean)
      .join(' ');
  }

  get bodyClasses() {
    return this.args.padded ? 'p-6' : 'p-0';
  }

  <template>
    <article class={{this.classes}} aria-label={{@ariaLabel}}>
      {{#if @header}}
        <div class="mb-4">
          {{@yield to="header"}}
        </div>
      {{/if}}

      <div class={{this.bodyClasses}}>
        {{yield}}
      </div>
    </article>
  </template>
}
