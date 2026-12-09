import Component from '@glimmer/component';

export default class UiContainer extends Component {
  get classes() {
    const { size = 'xl', class: customClass } = this.args;

    const sizes = {
      md: 'max-w-3xl',
      lg: 'max-w-5xl',
      xl: 'max-w-7xl',
      full: 'max-w-none',
    };

    return [
      'mx-auto w-full px-space-4 sm:px-space-6',
      sizes[size] ?? sizes.xl,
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
