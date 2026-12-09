import Component from '@glimmer/component';
import { service } from '@ember/service';
import { action } from '@ember/object';

export default class LanguageSwitcher extends Component {
  @service locale;

  @action
  async changeLanguage(event) {
    await this.locale.setLocale(event.target.value);
  }

  <template>
    <select
      value={{this.locale.currentLocale}}
      {{on "change" this.changeLanguage}}
      aria-label="Select language"
    >
      <option value="en-us">English</option>
      <option value="fa-ir">فارسی</option>
    </select>
  </template>
}
