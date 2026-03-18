import React from "react";

export default class PetListEditForm extends React.Component {
  constructor(props) {
    super(props);
    this.state = {
      editMode: false,
      animal: "",
      description: "",
      age: "",
      price: "",
      error: "",
    };
  }

  static getDerivedStateFromProps(props, state) {
    // if (state.editMode && props.editMode) {
    //   state.animal = props.editPet.animal;
    //   state.description = props.editPet.description;
    //   state.age = props.editPet.age;
    //   state.price = props.editPet.price;
    //   state.editMode = true;
    // }
    if (!state.editMode && props.editMode) {
      state.animal = props.editPet.animal;
      state.description = props.editPet.description;
      state.age = props.editPet.age;
      state.price = props.editPet.price;
      state.editMode = true;
    } else if (
      !props.editMode &&
      props.editPet === null &&
      state.editMode
    ) {
      state.animal = ""
      state.description = ""
      state.age = ""
      state.price = ""
    }

    return state;
  }

  validate = (data) => {
    let error = "";

    if (data.animal === null || data.animal === "") {
      error = "Animal cannot be blank";
    }

    if (data.age === null || data.age === "") {
      error = "Age must be filled in";
    }

    if (data.price === null || data.price === "") {
      error = "Price must be filled in";
    }

    if (data.age === null || data.age < 0 || data.age > 100) {
      error += "Age must be a positive integer";
    }

    this.setState({ error });

    return error === "" ? true : false;
  };

  onAnimalChange = (e) => {
    this.setState({ animal: e.target.value });
  };
  onDescriptionChange = (e) => {
    this.setState({ description: e.target.value });
  };
  onAgeChange = (e) => {
    this.setState({ age: e.target.value });
  };
  onPriceChange = (e) => {
    this.setState({ price: e.target.value });
  };

  handleFormSubmit = (e) => {
    e.preventDefault();

    const { editMode, animal, description, age, price } = this.state;

    const data = { editMode, animal, description, age, price };

    let validated = this.validate(data);

    if (validated) {
      this.props.onFormSubmit(data);

      this.setState({
        editMode: false,
        animal: "",
        description: "",
        age: "",
        price: "",
        error: "",
      });
    }
  };

  render() {
    return (
      <form onSubmit={this.handleFormSubmit}>
        <label htmlFor="animal">Animal: </label>
        <input
          name="animal"
          type="text"
          placeholder="Enter animal"
          value={this.state.animal}
          onChange={this.onAnimalChange}
        />
        <br />

        <label htmlFor="description">Description: </label>
        <input
          name="description"
          type="text"
          placeholder="Enter description"
          value={this.state.description}
          onChange={this.onDescriptionChange}
        />
        <br />

        <label htmlFor="age">Age: </label>
        <input
          name="age"
          type="number"
          placeholder="Enter Age"
          value={this.state.age}
          onChange={this.onAgeChange}
        />
        <br />

        <label htmlFor="price">Price: </label>
        <input
          name="price"
          type="number"
          placeholder="Enter Price"
          value={this.state.price}
          onChange={this.onPriceChange}
        />
        <br />

        {this.props.editMode ? (
          <input type="submit" value="Save" />
        ) : (
          <input type="submit" value="Submit" />
        )}
        {this.state.error ?? <div>{this.state.error}</div>}
      </form>
    );
  }
}
