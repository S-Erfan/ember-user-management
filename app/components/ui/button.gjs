import Component from '@glimmer/component';
import { action } from '@ember/object';

export default class UiButton extends Component {
  get classes() {
    const {
      variant = 'primary',
      size = 'md',
      fullWidth = false,
      class: customClass,
    } = this.args;

    const base =
      'inline-flex items-center justify-center gap-space-2 whitespace-nowrap rounded-control font-semibold transition-colors focus-visible:ring-2 focus-visible:ring-offset-2 focus-visible:ring-focus disabled:pointer-events-none disabled:opacity-50';

    const variants = {
      primary:
        'bg-action-primary text-on-action hover:bg-action-primary-hover active:bg-action-primary-active',
      secondary:
        'bg-surface-elevated text-text-primary hover:bg-border-interactive',
      outline:
        'border border-border-interactive bg-transparent text-text-secondary hover:bg-surface-elevated',
      ghost:
        'bg-transparent text-text-secondary hover:bg-surface-elevated hover:text-text-primary',
      danger:
        'bg-status-danger text-background hover:brightness-110 active:brightness-95',
    };

    const sizes = {
      sm: 'px-space-3 py-space-2 text-label',
      md: 'px-space-4 py-space-2 text-body-sm',
      lg: 'px-space-6 py-space-3 text-body',
    };

    return [
      base,
      variants[variant] ?? variants.primary,
      sizes[size] ?? sizes.md,
      fullWidth ? 'w-full' : '',
      customClass ?? '',
    ]
      .filter(Boolean)
      .join(' ');
  }

  get buttonType() {
    return this.args.type ?? 'button';
  }

  get isDisabled() {
    return Boolean(this.args.disabled || this.args.loading);
  }

  @action
  handleClick(event) {
    if (this.isDisabled) {
      return;
    }

    this.args.onClick?.(event);
  }

  <template>
    <button
      type={{this.buttonType}}
      class={{this.classes}}
      disabled={{this.isDisabled}}
      aria-label={{@ariaLabel}}
      aria-busy={{if @loading "true"}}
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
          aria-hidden="true"
        >
          <path d="M12 2a10 10 0 0 0-10 10" />
        </svg>
      {{/if}}

      {{#if @icon}}
        <span class="flex-shrink-0">{{@icon}}</span>
      {{/if}}

      {{yield}}

      {{#if @trailingIcon}}
        <span class="flex-shrink-0">{{@trailingIcon}}</span>
      {{/if}}
    </button>
  </template>
}
