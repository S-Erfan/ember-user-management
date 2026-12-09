import Component from '@glimmer/component';
import { action } from '@ember/object';

export default class UiInput extends Component {
  get classes() {
    const { error = false, class: customClass } = this.args;

    const base =
      'block w-full rounded-lg bg-slate-950 border px-3 py-2 text-sm text-white transition-colors focus:outline-none focus:ring-1 disabled:bg-slate-900 disabled:text-slate-500 disabled:border-slate-800 disabled:cursor-not-allowed placeholder:text-slate-600';

    const borderColor = error
      ? 'border-red-500 focus:ring-red-500'
      : 'border-slate-700 focus:ring-blue-500';

    const labelClasses = [
      'block text-sm font-medium mb-1',
      error ? 'text-red-400' : 'text-slate-300',
      customClass || '',
    ]
      .filter(Boolean)
      .join(' ');

    return {
      input: [base, borderColor].filter(Boolean).join(' '),
      label: labelClasses,
    };
  }

  get inputType() {
    return this.args.type ?? 'text';
  }

  @action
  handleInput(event) {
    this.args.onInput?.(event.target.value);
  }

  @action
  handleChange(event) {
    this.args.onChange?.(event.target.value);
  }

  <template>
    <div class={{@wrapperClass}}>
      {{#if @label}}
        <label for={{@for}} class={{this.classes.label}}>
          {{@label}}
        </label>
      {{/if}}

      <input
        id={{@for}}
        type={{this.inputType}}
        class={{this.classes.input}}
        value={{@value}}
        placeholder={{@placeholder}}
        disabled={{@disabled}}
        aria-invalid={{@error}}
        aria-required={{@required}}
        {{on "input" this.handleInput}}
        {{on "change" this.handleChange}}
      />

      {{#if @error}}
        <p class="mt-1 text-xs text-red-400">{{@errorMessage}}</p>
      {{/if}}
    </div>
  </template>
}
