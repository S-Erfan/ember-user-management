import Component from '@glimmer/component';
import { action } from '@ember/object';
import { tracked } from '@glimmer/tracking';

export default class UiModal extends Component {
  @tracked isOpen = !!this.args.isOpen;

  get overlayClasses() {
    return 'fixed inset-0 z-50 bg-slate-900/80 backdrop-blur-sm flex items-center justify-center p-4 transition-opacity duration-200';
  }

  get containerClasses() {
    const { size = 'md', class: customClass } = this.args;

    const sizes = {
      sm: 'max-w-sm',
      md: 'max-w-md',
      lg: 'max-w-lg',
      xl: 'max-w-xl',
      full: 'max-w-[600px]',
    };

    return [
      'relative z-50 w-full rounded-xl border border-slate-800 bg-slate-900 shadow-lg',
      sizes[size] || sizes.md,
      customClass || '',
    ]
      .filter(Boolean)
      .join(' ');
  }

  get headerClasses() {
    return 'flex items-center justify-between px-6 py-4 border-b border-slate-800';
  }

  get bodyClasses() {
    return 'px-6 py-4';
  }

  get footerClasses() {
    return 'flex items-center justify-end gap-3 px-6 py-4 border-t border-slate-800';
  }

  @action
  toggle() {
    this.isOpen = !this.isOpen;
    this.args.onToggle?.(this.isOpen);
  }

  @action
  close() {
    this.isOpen = false;
    this.args.onClose?.();
  }

  @action
  handleOverlayClick(event) {
    if (event.target === event.currentTarget) {
      this.close();
    }
  }

  <template>
    {{#if this.isOpen}}
      <div
        class={{this.overlayClasses}}
        role="dialog"
        aria-modal="true"
        aria-label={{@ariaLabel}}
        aria-labelledby="modal-title"
      >
        <div class={{this.containerClasses}}>
          {{#if @showHeader}}
            <div class={{this.headerClasses}}>
              <h2 id="modal-title" class="text-lg font-semibold text-white">
                {{@title}}
              </h2>
              <button
                type="button"
                class="rounded-lg p-2 text-slate-400 hover:bg-slate-800 hover:text-white transition-colors"
                aria-label="Close"
                {{on "click" this.close}}
              >
                <svg
                  width="20"
                  height="20"
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  stroke-width="2"
                  stroke-linecap="round"
                  stroke-linejoin="round"
                >
                  <line x1="18" y1="6" x2="6" y2="18"></line>
                  <line x1="6" y1="6" x2="18" y2="18"></line>
                </svg>
              </button>
            </div>
          {{/if}}

          <div class={{this.bodyClasses}}>{{yield}}</div>

          {{#if @showFooter}}
            <div class={{this.footerClasses}}>
              {{yield to="footer"}}
            </div>
          {{/if}}
        </div>
      </div>
    {{/if}}
  </template>
}
