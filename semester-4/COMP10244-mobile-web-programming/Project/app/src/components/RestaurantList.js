import React from "react";
import RestaurantListItem from "./RestaurantListItem";
import RestaurantListFilters from "./RestaurantListFilters";

export default class RestaurantList extends React.Component {
  constructor(props) {
    super(props);
    this.state = {
      isFetching: false,
      coordinates: null,
      restaurants: [],
    };

    let baseState;
  }

  updateRestaurantWithAPI = (id, data) => {
    const { restaurant_name, address, rating, favorite } = data;
    const requestEndpoint = `http://localhost:8080/api?act=update&restaurant_name=${restaurant_name}&address=${address}&rating=${rating}&favorite=${favorite.data[0]}&restaurant_id=${id}`;

    this.setState({ ...this.state, isFetching: true });
    fetch(requestEndpoint)
      .then((res) => res.json())
      .then((response) => {
        if (response.statusCode === 200) {
          let restaurants = this.state.restaurants;
          const index = restaurants.findIndex((r) => r.restaurant_id === id);
          restaurants[index] = data;

          this.setState({
            isFetching: false,
            restaurants,
          });
        }
      })
      .catch((e) => {
        console.log(e);
        this.setState({ ...this.state, isFetching: false });
      });
  };

  // insertRestaurantWithAPI = (data) => {
  //   const { restaurant_name, address, rating, favorite } = data;
  //   const { restaurants } = this.state;
  //   // const index = pets.length + 1;

  //   const requestEndpoint = `http://localhost:8080/api?act=add&restaurant_name=${restaurant_name}&address=${address}&rating=${rating}&favorite=${favorite}`;

  //   this.setState({ ...this.state, isFetching: true });
  //   fetch(requestEndpoint)
  //     .then((res) => res.json())
  //     .then((response) => {
  //       this.setState({
  //         restaurants: [
  //           ...restaurants,
  //           { restaurant_name, address, rating, favorite },
  //         ],
  //         isFetching: false,
  //       });
  //     })
  //     .catch((e) => {
  //       console.log(e);
  //       this.setState({ ...this.state, isFetching: false });
  //     });
  // };

  // insertRestaurantWithAPI = (data) => {
  //   const { restaurant_name, address, rating, favorite } = data;
  //   const { restaurants } = this.state;
  //   // const index = pets.length + 1;

  //   const requestEndpoint = `http://localhost:8080/api?act=add&restaurant_name=${restaurant_name}&address=${address}&rating=${rating}&favorite=${favorite}`;

  //   this.setState({ ...this.state, isFetching: true });
  //   fetch(requestEndpoint)
  //     .then((res) => res.json())
  //     .then((response) => {
  //       this.setState({
  //         restaurants: [
  //           ...restaurants,
  //           { restaurant_name, address, rating, favorite },
  //         ],
  //         isFetching: false,
  //       });
  //     })
  //     .catch((e) => {
  //       console.log(e);
  //       this.setState({ ...this.state, isFetching: false });
  //     });
  // };

  deleteRestaurantWithAPI = (id) => {
    this.setState({ ...this.state, isFetching: true });
    fetch(`http://localhost:8080/api?act=delete&id=${id}`)
      .then((res) => res.json())
      .then((response) => {
        if (response.statusCode === 200) {
          this.setState({
            restaurants: this.state.restaurants.filter(
              (p) => p.restaurant_id !== id
            ),
            isFetching: false,
          });
        }
      })
      .catch((e) => {
        console.log(e);
        this.setState({ ...this.state, isFetching: false });
      });
  };

  populatePushpins = (restaurants) => {
    if (window.isLoaded === true) {
      window.clearAllPushpins();
      window.setCurrentPosition();
    }
    var interval = setInterval(populatePushpins, 100);
    function populatePushpins() {
      if (window.isLoaded === true) {
        restaurants.forEach((r) => {
          window.geocodeQuery(r.address, r.restaurant_name);
        });
        clearInterval(interval);
      }
    }
  };

  fetchRestaurantsWithAPI() {
    this.setState({ ...this.state, isFetching: true });
    fetch("http://localhost:8080/api?act=index")
      .then((response) => response.json())
      .then((response) => {
        this.populatePushpins(response);

        this.setState({
          isFetching: false,
          restaurants: response,
        });

        this.baseState = response;
      })
      .catch((e) => {
        console.log(e);
        this.setState({ ...this.state, isFetching: false });
      });
  }

  componentDidMount() {
    this.fetchRestaurantsWithAPI();
  }

  filterRestaurant = (filteredValue) => {
    const filtered = this.baseState.filter(
      (r) =>
        r.restaurant_name.toLowerCase().includes(filteredValue.toLowerCase()) ||
        r.address.toLowerCase().includes(filteredValue.toLowerCase()) ||
        r.rating.toString().includes(filteredValue)
    );

    this.setState({
      restaurants: filtered,
    });

    this.populatePushpins(filtered);
  };

  render() {
    const { isFetching, restaurants } = this.state;

    return (
      <div>
        <RestaurantListFilters filterRestaurant={this.filterRestaurant} />
        <div className="table-wrapper">
          {!isFetching && (
            <table className="table-styling">
              <thead>
                <tr>
                  <th>Restaurant Name</th>
                  <th>Address</th>
                  <th>Favorite</th>
                  <th>Rating</th>
                  <th></th>
                </tr>
              </thead>
              <tbody>
                {restaurants.map((r) => (
                  <RestaurantListItem
                    updateRestaurant={this.updateRestaurantWithAPI}
                    deleteRestaurant={this.deleteRestaurantWithAPI}
                    key={r.restaurant_id}
                    data={r}
                  />
                ))}
              </tbody>
            </table>
          )}
        </div>
      </div>
    );
  }
}
