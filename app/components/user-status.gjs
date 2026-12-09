import Component from '@glimmer/component';
import { service } from '@ember/service';

export default class UserStatus extends Component {
  @service intl;

  get statusClasses() {
    const { status } = this.args;

    const base = 'rounded-full px-3 py-1 text-xs font-semibold border';

    const styles = {
      active: 'border-emerald-500/20 bg-emerald-500/10 text-emerald-400',
      inactive: 'border-amber-500/20 bg-amber-500/10 text-amber-400',
      pending: 'border-blue-500/20 bg-blue-500/10 text-blue-400',
    };

    return [base, styles[status] ?? styles.pending].filter(Boolean).join(' ');
  }

  get translatedStatus() {
    const { status } = this.args;
    const keys = {
      active: 'users.active',
      inactive: 'users.inactive',
      pending: 'users.pending',
    };
    const key = keys[status] ?? 'users.active';
    return this.intl.t(key);
  }

  <template>
    <span class={{this.statusClasses}} aria-label={{this.translatedStatus}}>
      {{this.translatedStatus}}
    </span>
  </template>
}
