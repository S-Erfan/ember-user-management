import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import { on } from '@ember/modifier';
import { fn } from '@ember/helper';

export default class CounterComponent extends Component {
  @tracked count = 0;

  increment = () => {
    this.count = this.count + 1;
  };

  decrement = () => {
    this.count = this.count - 1;
  };

  change = (amount) => {
    this.count = this.count + amount;
  };

  <template>
    <p>{{this.count}}</p>

    <button type="button" {{on "click" this.increment}}>+1</button>
    <button type="button" {{on "click" (fn this.change 5)}}>+5</button>
    <button type="button" {{on "click" this.decrement}}>-1</button>
    <button type="button" {{on "click" (fn this.change -5)}}>-5</button>
  </template>
}
