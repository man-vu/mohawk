import React from "react";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faSearch } from "@fortawesome/free-solid-svg-icons";

export default class RestaurantListFilters extends React.Component {
  constructor(props) {
    super(props);

    this.state = {
      keyword: "",
    };
  }

  handleKeywordChange = (e) => {
    this.setState({
      keyword: e.target.value,
    });
  };

  handleOnSubmit = (e) => {
    e.preventDefault();
    this.props.filterRestaurant(this.state.keyword)
  };

  render() {
    return (
      <form
        onSubmit={this.handleOnSubmit}
        className="container input-group mt-3 mb-3"
      >
        <input
          type="text"
          className="form-control"
          placeholder="Restaurant's name or address (e.g. Cobro Restaurant)"
          aria-label="Restaurant's name or address (e.g. Cobro Restaurant)"
          aria-describedby="basic-addon2"
          value={this.state.keyword}
          onChange={this.handleKeywordChange}
        />
        <div className="input-group-append">
          <button className="btn btn-outline-secondary" type="submit">
            <FontAwesomeIcon icon={faSearch} color="grey"/> Search
          </button>
        </div>
      </form>
    );
  }
}
