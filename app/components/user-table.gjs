import Component from '@glimmer/component';
import UserRow from './user-row.gjs';
import { t } from 'ember-intl';

export default class UserTable extends Component {
  <template>
    <div class="overflow-x-auto">
      <table class="w-full min-w-full text-left text-sm border-collapse">
        <thead class="bg-slate-950/60">
          <tr>
            <th
              scope="col"
              class="px-6 py-4 text-xs uppercase font-medium text-slate-500 border-b border-slate-800"
            >
              {{t "users.name"}}
            </th>
            <th
              scope="col"
              class="px-6 py-4 text-xs uppercase font-medium text-slate-500 border-b border-slate-800"
            >
              {{t "users.email"}}
            </th>
            <th
              scope="col"
              class="px-6 py-4 text-xs uppercase font-medium text-slate-500 border-b border-slate-800"
            >
              {{t "users.role"}}
            </th>
            <th
              scope="col"
              class="px-6 py-4 text-xs uppercase font-medium text-slate-500 border-b border-slate-800"
            >
              {{t "users.status"}}
            </th>
            <th
              scope="col"
              class="px-6 py-4 text-xs uppercase font-medium text-slate-500 border-b border-slate-800 text-right"
            >
              {{t "users.actions"}}
            </th>
          </tr>
        </thead>

        <tbody class="divide-y divide-slate-800">
          {{#each @users key="id" as |user|}}
            <UserRow @user={{user}} />
          {{else}}
            <tr>
              <td colspan="5" class="px-6 py-12 text-center text-slate-500">
                {{t "users.noUsers"}}
              </td>
            </tr>
          {{/each}}
        </tbody>
      </table>
    </div>
  </template>
}
