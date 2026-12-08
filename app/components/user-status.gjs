export default function UserStatus({ status }) {
  const statusStyles = {
    active: 'bg-emerald-500/10 text-emerald-400',
    inactive: 'bg-amber-500/10 text-amber-400',
    pending: 'bg-blue-500/10 text-blue-400',
  };

  const style = statusStyles[status] ?? statusStyles.pending;

  <template>
    <span class="rounded-full px-3 py-1 text-xs {{style}}">
      {{status}}
    </span>
  </template>
}
