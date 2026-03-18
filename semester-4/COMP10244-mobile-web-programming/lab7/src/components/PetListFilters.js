import React from "react";

export default class PetListFilters extends React.Component {
  constructor(props) {
    super(props);
    this.state = {
      search: "",
    };
  }

  componentDidMount() {
    if (this.props.searchValue) {
      this.setState({ search: this.props.searchValue });
    }
  }

  onSearchChange = (e) => {
    e.preventDefault();

    this.setState({ search: e.target.value }, () =>
      this.props.handleSearchTextChange(this.state.search)
    );
  };

  render() {
    const { search } = this.state;

    return (
      <form>
        <input
          value={search}
          placeholder="Enter some term to search"
          onChange={this.onSearchChange}
        />
      </form>
    );
  }
}
