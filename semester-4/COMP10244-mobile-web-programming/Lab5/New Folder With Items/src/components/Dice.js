import React from "react";

export class Dice extends React.PureComponent {
    render() {
        const { dice } = this.props
        return <div className='dice'><h3>{dice}</h3></div>
    }
}