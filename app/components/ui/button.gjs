import Component from '@glimmer/component';
import { action } from '@ember/object';

export default class UiButton extends Component {
  get classes() {
    const {
      variant = 'primary',
      size = 'md',
      disabled = false,
      loading = false,
      fullWidth = false,
      class: customClass,
    } = this.args;

    const base =
      'inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-md font-semibold transition-all duration-200 focus:outline-none focus:ring-2 focus:ring-offset-2 disabled:opacity-50 disabled:pointer-events-none';

    const variants = {
      primary:
        'bg-blue-600 text-white focus:ring-blue-500 hover:bg-blue-500 active:bg-blue-700',
      secondary:
        'bg-slate-800 text-white focus:ring-slate-600 hover:bg-slate-700 active:bg-slate-900',
      outline:
        'border border-slate-700 bg-transparent text-slate-300 focus:ring-blue-500 hover:bg-slate-800 hover:border-slate-600',
      ghost:
        'bg-transparent text-slate-400 focus:ring-blue-500 hover:bg-slate-800 hover:text-white',
      danger:
        'bg-red-600 text-white focus:ring-red-500 hover:bg-red-500 active:bg-red-700',
    };

    const sizes = {
      sm: 'px-3 py-1.5 text-xs',
      md: 'px-4 py-2 text-sm',
      lg: 'px-6 py-3 text-base',
    };

    return [
      base,
      variants[variant] || variants.primary,
      sizes[size] || sizes.md,
      fullWidth ? 'w-full' : '',
      disabled ? 'disabled' : '',
      loading ? 'opacity-75 cursor-not-allowed' : '',
      customClass || '',
    ]
      .filter(Boolean)
      .join(' ');
  }

  get iconClasses() {
    return 'flex-shrink-0';
  }

  @action
  handleClick(event) {
    if (this.args.disabled || this.args.loading) {
      return;
    }
    this.args.onClick?.(event);
  }

  <template>
    <button
      type="{{@type}}"
      class={{this.classes}}
      disabled={{@disabled}}
      aria-label={{@ariaLabel}}
      {{on "click" this.handleClick}}
    >
      {{#if @loading}}
        <svg
          width="14"
          height="14"
          viewBox="0 0 24 24"
          fill="none"
          stroke="currentColor"
          stroke-width="2"
          stroke-linecap="round"
          stroke-linejoin="round"
          class="flex-shrink-0 animate-spin text-current"
        >
          <circle cx="12" cy="12" r="10" />
        </svg>
      {{/if}}

      {{#if @icon}}
        <span class={{this.iconClasses}}>{{@icon}}</span>
      {{/if}}

      {{@yield}}

      {{#if @trailingIcon}}
        <span class={{this.iconClasses}}>{{@trailingIcon}}</span>
      {{/if}}
    </button>
  </template>
}
