import Component from '@glimmer/component';
import { action } from '@ember/object';
import { tracked } from '@glimmer/tracking';

export default class UiDropdown extends Component {
  @tracked isOpen = false;

  get triggerClasses() {
    return 'inline-flex items-center gap-2 rounded-lg border border-slate-700 bg-slate-950 px-3 py-2 text-sm text-slate-300 focus:outline-none focus:ring-1 focus:ring-blue-500 transition-colors';
  }

  get menuClasses() {
    const { align = 'right', class: customClass } = this.args;

    const alignClass = align === 'left' ? 'left-0' : 'right-0';

    return [
      'absolute z-50 mt-2 w-48 rounded-lg border border-slate-800 bg-slate-900 shadow-lg py-2',
      alignClass,
      customClass || '',
    ]
      .filter(Boolean)
      .join(' ');
  }

  get menuItemClasses() {
    return 'flex w-full items-center gap-3 rounded-md px-3 py-2 text-sm text-slate-300 hover:bg-slate-800 hover:text-white transition-colors';
  }

  @action
  toggle() {
    this.isOpen = !this.isOpen;
  }

  @action
  close() {
    this.isOpen = false;
  }

  @action
  selectItem(item) {
    this.args.onSelect?.(item);
    this.close();
  }

  <template>
    <div class="relative inline-block">
      <button
        type="button"
        class={{this.triggerClasses}}
        aria-expanded={{this.isOpen}}
        aria-haspopup="listbox"
        {{on "click" this.toggle}}
      >
        {{@yield to="trigger"}}
        <svg
          width="16"
          height="16"
          viewBox="0 0 24 24"
          fill="none"
          stroke="currentColor"
          stroke-width="2"
          stroke-linecap="round"
          stroke-linejoin="round"
          class="flex-shrink-0 transition-transform duration-200 {{if this.isOpen 'rotate-180'}}"
        >
          <polyline points="6 9 12 15 18 9"></polyline>
        </svg>
      </button>

      {{#if this.isOpen}}
        <div class={{this.menuClasses}} role="menu" aria-label={{@ariaLabel}}>
          {{#each @items as |item|}}
            <button
              type="button"
              class={{this.menuItemClasses}}
              role="menuitem"
              {{on "click" (fn this.selectItem item)}}
            >
              {{item.label}}
            </button>
          {{/each}}
        </div>
      {{/if}}
    </div>
  </template>
}
