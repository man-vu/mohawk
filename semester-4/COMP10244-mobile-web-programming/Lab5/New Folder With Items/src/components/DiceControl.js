import React from 'react'
import DiceList from './DiceList'

export default class DiceControl extends React.Component {
    constructor(props) {
        super(props)
        this.state = {
            dices: 1,
            sides: 6,
            result: [],
            sum: null
        }
    }

    roll = () => {
        const { dices, sides } = this.state
        let result = []
        let sum = 0

        for (let i = 0; i < dices; i++) {
            let rollResult = Math.floor(Math.random() * sides + 1)
            sum += rollResult
            result.push({id: i + 1, result: rollResult})
        }

        this.setState({result, sum})
    }

    render() {
        const { dices, sides, result, sum } = this.state

        return <div>
            <h1>Controls</h1>
            
            <div>
            <button className='button' onClick={() => {this.setState({dices: dices + 1})}}>Up</button>
            Dices: {dices}
            <button className='button' onClick={() => {this.setState({dices: dices - 1 < 1 ? 1 : dices - 1})}}>Down</button>
            </div>
            <div>
            <button className='button' onClick={() => {this.setState({sides: sides + 1})}}>Up</button>
            Sides: {sides}
            <button className='button' onClick={() => {this.setState({sides: sides - 1 < 2 ? 2 : sides - 1})}}>Down</button>
            </div>

            <button className='button' onClick={this.roll}>Roll</button>

            <h1>Roll Result</h1>
            <DiceList results={result}/>

            <h2>Sums of Dices: <span className='sum'>{sum}</span></h2>
        </div>
    }
}
