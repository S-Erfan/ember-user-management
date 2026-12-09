import Component from '@glimmer/component';
import { service } from '@ember/service';
import UiBadge from './ui/badge.gjs';

export default class UserStatus extends Component {
  @service intl;

  get variant() {
    return (
      {
        active: 'success',
        inactive: 'warning',
        pending: 'info',
      }[this.args.status] ?? 'neutral'
    );
  }

  get translatedStatus() {
    const { status } = this.args;
    const keys = {
      active: 'users.active',
      inactive: 'users.inactive',
      pending: 'users.pending',
    };
    const key = keys[status] ?? 'users.unknownStatus';
    return this.intl.t(key);
  }

  <template>
    <UiBadge @variant={{this.variant}}>
      {{this.translatedStatus}}
    </UiBadge>
  </template>
}
