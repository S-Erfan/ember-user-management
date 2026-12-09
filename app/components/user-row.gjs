import Component from '@glimmer/component';
import UserStatus from './user-status.gjs';
import { t } from 'ember-intl';

export default class UserRow extends Component {
  get user() {
    return this.args.user ?? {};
  }

  get roleLabel() {
    const role = this.user.role;
    const roleMap = {
      admin: 'Admin',
      editor: 'Editor',
      user: 'User',
    };
    return roleMap[role] ?? role;
  }

  get fullName() {
    return `${this.user.firstName ?? ''} ${this.user.lastName ?? ''}`.trim();
  }

  get viewAriaLabel() {
    return `View ${this.fullName}`;
  }

  <template>
    <tr
      class="border-b border-slate-800 hover:bg-slate-800/40 transition-colors"
    >
      <td class="px-6 py-5 font-medium text-white">
        {{this.fullName}}
      </td>

      <td class="px-6 py-5 text-slate-400">
        {{this.user.email}}
      </td>

      <td class="px-6 py-5 text-slate-300 capitalize">
        {{this.roleLabel}}
      </td>

      <td class="px-6 py-5">
        <UserStatus @status={{this.user.status}} />
      </td>

      <td class="px-6 py-5 text-right">
        <button
          type="button"
          class="text-blue-400 hover:text-blue-300 transition-colors"
          aria-label={{this.viewAriaLabel}}
        >
          {{t "common.view"}}
        </button>
      </td>
    </tr>
  </template>
}
