import Component from '@glimmer/component';
import UiLoadingSpinner from './loading-spinner.gjs';
import UiEmptyState from './empty-state.gjs';

export default class UiTable extends Component {
  get wrapperClasses() {
    return 'overflow-x-auto';
  }

  get tableClasses() {
    return 'w-full min-w-full text-left text-sm border-collapse';
  }

  get theadClasses() {
    return 'bg-slate-950/60';
  }

  get headerCellClasses() {
    return 'px-6 py-4 text-xs uppercase font-medium text-slate-500 border-b border-slate-800';
  }

  get tbodyClasses() {
    return 'divide-y divide-slate-800';
  }

  get rowClasses() {
    return 'transition hover:bg-slate-800/40 border-b border-slate-800';
  }

  get cellClasses() {
    return 'px-6 py-5';
  }

  getCellValue(row, key) {
    return row[key];
  }

  <template>
    <div class={{this.wrapperClasses}}>
      <table class={{this.tableClasses}}>
        <thead class={{this.theadClasses}}>
          <tr>
            {{#each @columns as |column|}}
              <th scope="col" class={{this.headerCellClasses}}>
                {{#if column.renderHeader}}
                  {{column.renderHeader}}
                {{else}}
                  {{column.label}}
                {{/if}}
              </th>
            {{/each}}
          </tr>
        </thead>

        <tbody class={{this.tbodyClasses}}>
          {{#if @isLoading}}
            <tr>
              <td
                colspan={{@columns.length}}
                class="px-6 py-12 text-center text-slate-500"
              >
                <UiLoadingSpinner />
                <p class="mt-3 text-sm text-slate-400">Loading...</p>
              </td>
            </tr>
          {{else if @isEmpty}}
            <tr>
              <td
                colspan={{@columns.length}}
                class="px-6 py-12 text-center text-slate-500"
              >
                <UiEmptyState
                  title={{@emptyTitle}}
                  description={{@emptyDescription}}
                />
              </td>
            </tr>
          {{else}}
            {{#each @rows as |row|}}
              <tr class={{this.rowClasses}}>
                {{#each @columns as |column|}}
                  <td class={{this.cellClasses}}>
                    {{#if column.renderCell}}
                      {{column.renderCell row}}
                    {{else}}
                      {{this.getCellValue row column.key}}
                    {{/if}}
                  </td>
                {{/each}}
              </tr>
            {{/each}}
          {{/if}}
        </tbody>
      </table>
    </div>
  </template>
}
