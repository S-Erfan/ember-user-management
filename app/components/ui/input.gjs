import Component from '@glimmer/component';
import { action } from '@ember/object';

export default class UiInput extends Component {
  get inputClasses() {
    const { error = false, class: customClass } = this.args;

    return [
      'block w-full rounded-control border bg-background px-space-3 py-space-2 text-body-sm text-text-primary placeholder:text-text-muted focus-visible:ring-2 focus-visible:ring-focus disabled:cursor-not-allowed disabled:border-border disabled:bg-surface disabled:text-text-disabled',
      error
        ? 'border-status-danger focus-visible:ring-status-danger'
        : 'border-border-interactive',
      customClass ?? '',
    ]
      .filter(Boolean)
      .join(' ');
  }

  get inputType() {
    return this.args.type ?? 'text';
  }

  get errorId() {
    if (!this.args.id || !this.args.errorMessage) {
      return undefined;
    }

    return `${this.args.id}-error`;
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
        <label
          for={{@id}}
          class={{if
            @labelSrOnly
            "sr-only"
            "mb-space-1 block text-body-sm font-medium text-text-secondary"
          }}
        >
          {{@label}}
        </label>
      {{/if}}

      <input
        id={{@id}}
        type={{this.inputType}}
        class={{this.inputClasses}}
        value={{@value}}
        placeholder={{@placeholder}}
        disabled={{@disabled}}
        required={{@required}}
        aria-invalid={{if @error "true" "false"}}
        aria-describedby={{this.errorId}}
        {{on "input" this.handleInput}}
        {{on "change" this.handleChange}}
      />

      {{#if @errorMessage}}
        <p id="{{@id}}-error" class="mt-space-1 text-label text-status-danger">
          {{@errorMessage}}
        </p>
      {{/if}}
    </div>
  </template>
}
