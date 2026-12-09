import Component from '@glimmer/component';
import UserStatus from './user-status.gjs';
import { service } from '@ember/service';
import { t } from 'ember-intl';

export default class UserRow extends Component {
  @service intl;

  get user() {
    return this.args.user ?? {};
  }

  get roleLabel() {
    const role = this.user.role;
    const roleKey = {
      admin: 'users.roles.admin',
      editor: 'users.roles.editor',
      user: 'users.roles.user',
    }[role];

    return this.intl.t(roleKey ?? 'users.roles.unknown');
  }

  get fullName() {
    return `${this.user.firstName ?? ''} ${this.user.lastName ?? ''}`.trim();
  }

  get viewAriaLabel() {
    return this.intl.t('users.viewUser', { name: this.fullName });
  }

  <template>
    <tr
      class="border-b border-border transition-colors hover:bg-surface-elevated/40"
    >
      <td class="px-space-6 py-space-5 font-medium text-text-primary">
        {{this.fullName}}
      </td>

      <td class="px-space-6 py-space-5 text-text-secondary">
        {{this.user.email}}
      </td>

      <td class="px-space-6 py-space-5 text-text-secondary capitalize">
        {{this.roleLabel}}
      </td>

      <td class="px-space-6 py-space-5">
        <UserStatus @status={{this.user.status}} />
      </td>

      <td class="px-space-6 py-space-5 text-end">
        <button
          type="button"
          class="text-action-primary-hover transition-colors hover:text-focus"
          aria-label={{this.viewAriaLabel}}
        >
          {{t "common.view"}}
        </button>
      </td>
    </tr>
  </template>
}
