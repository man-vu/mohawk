import React from 'react';
import { Dice } from './Dice';

export default class DiceList extends React.PureComponent {
    render() {
        const { results } = this.props 
        return results.map((dice) => <Dice key={dice.id} dice={dice.result}/>)
    }
}