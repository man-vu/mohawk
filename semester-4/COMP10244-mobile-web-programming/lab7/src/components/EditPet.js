import React from "react";
import PetListEditForm from "./PetListEditForm";
import PetListEditItem from "./PetListEditItem";

export default class EditPet extends React.Component {
  constructor(props) {
    super(props);
    this.state = {
      isFetching: false,
      pets: [],
      editId: null,
      editPet: null,
    };
  }

  fetchPetsWithAPI() {
    this.setState({ ...this.state, isFetching: true });
    fetch("http://localhost:3001/api?act=getall")
      .then((res) => res.json())
      .then((result) => {
        this.setState(
          { pets: result, isFetching: false },
          () => (this.baseState = result)
        );
      })
      .catch((e) => {
        console.log(e);
        this.setState({ ...this.state, isFetching: false });
      });
  }

  deletePetWithAPI(id) {
    this.setState({ ...this.state, isFetching: true });
    fetch(`http://localhost:3001/api?act=delete&id=${id}`)
      .then((res) => res.json())
      .then((result) => {
        this.setState({
          pets: this.state.pets.filter((p) => p.id !== id),
          isFetching: false,
        });
      })
      .catch((e) => {
        console.log(e);
        this.setState({ ...this.state, isFetching: false });
      });
  }

  updatePetWithAPI(id, data) {
    const { animal, description, age, price } = data;
    const { pets } = this.state;

    const constructURL = `http://localhost:3001/api?act=update&id=${id}&animal=${animal}&description=${description}&age=${age}&price=${price}`;

    const index = pets.findIndex((p) => p.id === id);
    pets[index] = { id, animal, description, age, price };

    this.setState({ ...this.state, isFetching: true });
    fetch(constructURL)
      .then((res) => res.json())
      .then((result) => {
        this.setState(
          {
            pets,
            isFetching: false,
            editId: null,
            editPet: null,
            editMode: false,
          },
          this.forceUpdate()
        );
      })
      .catch((e) => {
        console.log(e);
        this.setState({ ...this.state, isFetching: false });
      });
  }

  insertPetWithAPI = (id, data) => {
    const { animal, description, age, price } = data;
    const { pets } = this.state;
    const index = pets.length + 1;

    const constructURL = `http://localhost:3001/api?act=add&animal=${animal}&description=${description}&age=${age}&price=${price}`;

    this.setState({ ...this.state, isFetching: true });
    fetch(constructURL)
      .then((res) => res.json())
      .then((result) => {
        this.setState({
          pets: [...pets, { id: index, animal, description, age, price }],
          isFetching: false,
        });
      })
      .catch((e) => {
        console.log(e);
        this.setState({ ...this.state, isFetching: false });
      });
  };

  componentDidMount() {
    this.fetchPetsWithAPI();
  }

  handleEditItem = (id) => {
    console.log(id);

    let pet = this.state.pets.find((c) => c.id === id);

    if (pet !== undefined) {
      this.setState({
        editMode: true,
        editPet: pet,
        editId: id,
      });
    }
  };

  handleDeleteItem = (id) => {
    this.deletePetWithAPI(id);
  };

  handleFormSubmission = (data) => {
    const { editId, editMode } = this.state;

    if (editMode) {
      this.updatePetWithAPI(editId, data);
    } else {
      this.insertPetWithAPI(editId, data);
    }
  };

  render() {
    const { isFetching, pets, editPet, editMode } = this.state;
    return (
      <div>
        {!isFetching && (
          <table>
            <thead>
              <tr>
                <th>Id</th>
                <th>Animal</th>
                <th>Description</th>
                <th>Age</th>
                <th>Price</th>
                <th colSpan="2">Action</th>
              </tr>
            </thead>
            <tbody>
              {pets.map((p) => (
                <PetListEditItem
                  handleEditItem={this.handleEditItem}
                  handleDeleteItem={this.handleDeleteItem}
                  key={p.id}
                  data={p}
                />
              ))}
            </tbody>
          </table>
        )}
        <PetListEditForm
          editPet={editPet}
          editMode={editMode}
          onFormSubmit={this.handleFormSubmission}
        />
      </div>
    );
  }
}
