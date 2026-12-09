import Component from '@glimmer/component';
import { action } from '@ember/object';

export default class UiPagination extends Component {
  get pageButtons() {
    const { totalPages = 1 } = this.args;
    const pages = [];
    for (let i = 1; i <= totalPages; i++) {
      pages.push(i);
    }
    return pages;
  }

  get isFirstPage() {
    return this.args.currentPage <= 1;
  }

  get isLastPage() {
    return this.args.currentPage >= this.args.totalPages;
  }

  isActivePage(page) {
    return page === this.args.currentPage;
  }

  get pageItemClasses() {
    const { page, currentPage = 1 } = this.args;
    const isActive = page === currentPage;

    const base =
      'rounded-lg border px-3 py-2 text-xs transition-colors focus:outline-none focus:ring-1';

    if (isActive) {
      return `${base} bg-blue-600 border-blue-600 text-white`;
    }

    return `${base} border-slate-800 text-slate-300 hover:bg-slate-800 hover:text-white`;
  }

  get prevButtonClasses() {
    const base =
      'rounded-lg border px-3 py-2 text-xs transition-colors focus:outline-none focus:ring-1';

    if (this.isFirstPage) {
      return `${base} border-slate-800 text-slate-600 cursor-not-allowed`;
    }

    return `${base} border-slate-700 text-slate-300 hover:bg-slate-800 hover:text-white`;
  }

  get nextButtonClasses() {
    const base =
      'rounded-lg border px-3 py-2 text-xs transition-colors focus:outline-none focus:ring-1';

    if (this.isLastPage) {
      return `${base} border-slate-800 text-slate-600 cursor-not-allowed`;
    }

    return `${base} border-slate-700 text-slate-300 hover:bg-slate-800 hover:text-white`;
  }

  @action
  goToPage(page) {
    if (this.args.onPageChange) {
      this.args.onPageChange(page);
    }
  }

  @action
  goToPrevious() {
    if (!this.isFirstPage) {
      this.args.onPageChange?.(this.args.currentPage - 1);
    }
  }

  @action
  goToNext() {
    if (!this.isLastPage) {
      this.args.onPageChange?.(this.args.currentPage + 1);
    }
  }

  <template>
    <div
      class="flex items-center justify-between border-t border-slate-800 px-6 py-4"
    >
      <p class="text-xs text-slate-500">
        Showing
        {{@totalItems}}
        items
      </p>

      <div class="flex gap-2">
        <button
          type="button"
          class={{this.prevButtonClasses}}
          disabled={{this.isFirstPage}}
          aria-label="Previous page"
          {{on "click" this.goToPrevious}}
        >
          Previous
        </button>

        {{#each this.pageButtons as |page|}}
          <button
            type="button"
            class={{this.pageItemClasses page=page currentPage=@currentPage}}
            aria-label="Page {{page}}"
            aria-current={{this.isActivePage page}}
            {{on "click" (fn this.goToPage page)}}
          >
            {{page}}
          </button>
        {{/each}}

        <button
          type="button"
          class={{this.nextButtonClasses}}
          disabled={{this.isLastPage}}
          aria-label="Next page"
          {{on "click" this.goToNext}}
        >
          Next
        </button>
      </div>
    </div>
  </template>
}
