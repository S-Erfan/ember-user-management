import Component from '@glimmer/component';

export default class UiCard extends Component {
  get classes() {
    const {
      variant = 'default',
      padding = 'md',
      class: customClass,
    } = this.args;

    const variants = {
      default: 'border-border bg-surface',
      elevated: 'border-border-interactive bg-surface-elevated shadow-card',
    };

    const paddings = {
      none: 'p-0',
      sm: 'p-space-3',
      md: 'p-space-4',
      lg: 'p-space-6',
    };

    return [
      'rounded-card border',
      variants[variant] ?? variants.default,
      paddings[padding] ?? paddings.md,
      customClass ?? '',
    ]
      .filter(Boolean)
      .join(' ');
  }

  <template>
    <div class={{this.classes}}>
      {{yield}}
    </div>
  </template>
}
