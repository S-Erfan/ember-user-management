import Component from '@glimmer/component';

export default class UiAvatar extends Component {
  get classes() {
    const { size = 'md', class: customClass } = this.args;

    const sizes = {
      sm: 'w-6 h-6 text-xs',
      md: 'w-8 h-8 text-sm',
      lg: 'w-10 h-10 text-base',
    };

    return [
      'flex-shrink-0 rounded-full border border-slate-700 bg-slate-800 flex items-center justify-center font-medium text-slate-300',
      sizes[size] || sizes.md,
      customClass || '',
    ]
      .filter(Boolean)
      .join(' ');
  }

  get initials() {
    const { firstName, lastName, name } = this.args;
    if (name) {
      return name
        .split(' ')
        .map((n) => n[0])
        .slice(0, 2)
        .join('')
        .toUpperCase();
    }
    if (firstName || lastName) {
      return `${firstName?.charAt(0) ?? ''}${lastName?.charAt(0) ?? ''}`.toUpperCase();
    }
    return '?';
  }

  <template>
    <div class={{this.classes}} aria-label={{@ariaLabel}}>
      {{#if @src}}
        <img
          src={{@src}}
          alt={{@alt}}
          class="w-full h-full rounded-full object-cover"
        />
      {{else}}
        {{this.initials}}
      {{/if}}
    </div>
  </template>
}
