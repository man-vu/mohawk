import React from "react";

export default class PetListEditItem extends React.Component {
  constructor(props) {
    super(props);
    this.state = {
      editMode: true,
    };
  }
  

  render() {
    return (
      <tr>
        <td>{this.props.data.id}</td>
        <td>{this.props.data.animal}</td>
        <td>{this.props.data.description}</td>
        <td>{this.props.data.age}</td>
        <td>{this.props.data.price}</td>

        <td>
          <button onClick={() => this.props.handleEditItem(this.props.data.id)}>
            Edit
          </button>
        </td>

        <td>
          <button
            onClick={() => this.props.handleDeleteItem(this.props.data.id)}
          >
            Delete
          </button>
        </td>
      </tr>
    );
  }
}
