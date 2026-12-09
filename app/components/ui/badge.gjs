import Component from '@glimmer/component';

export default class UiBadge extends Component {
  get classes() {
    const { variant = 'neutral', size = 'md', class: customClass } = this.args;

    const base = 'inline-flex items-center rounded-full border font-semibold';

    const variants = {
      success:
        'border-status-success/20 bg-status-success/10 text-status-success',
      warning:
        'border-status-warning/20 bg-status-warning/10 text-status-warning',
      danger: 'border-status-danger/20 bg-status-danger/10 text-status-danger',
      info: 'border-status-info/20 bg-status-info/10 text-status-info',
      neutral:
        'border-border-interactive bg-surface-elevated text-text-secondary',
    };

    const sizes = {
      sm: 'px-space-2 py-space-1 text-label',
      md: 'px-space-2 py-space-1 text-label',
      lg: 'px-space-3 py-space-1 text-body-sm',
    };

    return [
      base,
      variants[variant] ?? variants.neutral,
      sizes[size] ?? sizes.md,
      customClass ?? '',
    ]
      .filter(Boolean)
      .join(' ');
  }

  <template>
    <span class={{this.classes}} aria-label={{@ariaLabel}}>
      {{yield}}
    </span>
  </template>
}
