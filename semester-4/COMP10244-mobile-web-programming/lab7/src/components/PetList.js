import React from "react";
import PetListFilters from "./PetListFilters";
import PetListItem from "./PetListItem";

export default class PetList extends React.Component {
  constructor(props) {
    super(props);
    this.state = {
      isFetching: false,
      pets: [],
    };
  }

  fetchPetsWithAPI() {
    this.setState({ ...this.state, isFetching: true });
    fetch("http://localhost:3001/api?act=getall")
      .then((res) => res.json())
      .then((result) => {
        this.setState({ pets: result, isFetching: false }, () => this.baseState = result);
        
        let searchValue = this.props.match.params.searchValue
        console.log(searchValue)
        if (searchValue) {
          this.handleSearchTextChange(searchValue)
        }
      })
      .catch((e) => {
        console.log(e);
        this.setState({ ...this.state, isFetching: false });
      });
  }

  componentDidMount() {
    this.fetchPetsWithAPI();
  }

  searchPetWithAPI = (keyword) => {
    const constructURL = `http://localhost:3001/api?act=search&term=${keyword}`;

    this.setState({ ...this.state, isFetching: true });
    fetch(constructURL)
      .then((res) => res.json())
      .then((pets) => {
        this.setState({
          pets,
          isFetching: false,
        });
      })
      .catch((e) => {
        console.log(e);
        this.setState({ ...this.state, isFetching: false });
      });
  }

  handleSearchTextChange = (filteredValue) => {
    this.searchPetWithAPI(filteredValue)
    // const filtered = this.baseState.filter(
    //   p => p.description.toLowerCase().includes(filteredValue.toLowerCase()) ||
    //       p.animal.toLowerCase().includes(filteredValue.toLowerCase()) ||
    //       p.price.toString().includes(filteredValue) ||
    //       p.age.toString().includes(filteredValue) )

    // this.setState({
    //   pets: filtered
    // })
  }

  render() {
    const { isFetching, pets } = this.state;
    if (this.props.match) {
      var searchValue = this.props.match.params.searchValue
    }

    return (
      <div>
        <PetListFilters searchValue={searchValue} handleSearchTextChange={this.handleSearchTextChange}/>
        {!isFetching && (
          <table>
            <thead>
              <tr>
                <th>Id</th>
                <th>Animal</th>
                <th>Description</th>
                <th>Age</th>
                <th>Price</th>
              </tr>
            </thead>
            <tbody>
            {pets.map(p => <PetListItem key={p.id} data={p} />)}
            </tbody>
          </table>
        )}
      </div>
    );
  }
}
