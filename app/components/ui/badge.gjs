import Component from '@glimmer/component';

export default class UiBadge extends Component {
  get classes() {
    const { variant = 'neutral', size = 'md', class: customClass } = this.args;

    const base = 'inline-flex items-center rounded-full border px-2 py-0.5 font-semibold transition-colors';

    const variants = {
      success:
        'border-emerald-500/20 bg-emerald-500/10 text-emerald-400',
      warning:
        'border-amber-500/20 bg-amber-500/10 text-amber-400',
      danger:
        'border-red-500/20 bg-red-500/10 text-red-400',
      info:
        'border-blue-500/20 bg-blue-500/10 text-blue-400',
      neutral:
        'border-slate-700 bg-transparent text-slate-400',
    };

    const sizes = {
      sm: 'text-xs px-1.5 py-0',
      md: 'text-xs px-2 py-0.5',
      lg: 'text-sm px-2.5 py-1',
    };

    return [
      base,
      variants[variant] || variants.neutral,
      sizes[size] || sizes.md,
      customClass || '',
    ]
      .filter(Boolean)
      .join(' ');
  }

  <template>
    <span class={{this.classes}} aria-label={{@ariaLabel}}>
      {{@yield}}
    </span>
  </template>
}
