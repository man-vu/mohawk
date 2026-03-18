import React from "react";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import {
  faCheck,
  faTimes,
  faStar,
  faTrashAlt,
} from "@fortawesome/free-solid-svg-icons";

const RestaurantListItem = (props) => {
  const { restaurant_name, address, rating, restaurant_id } = props.data;
  const favorite = props.data.favorite.data[0];

  const handleRatingClick = (selectedRating) => {
    props.updateRestaurant(restaurant_id, {
      ...props.data,
      rating: selectedRating,
    });
  };

  const handleFavoriteClick = () => {
    let fav = props.data.favorite;
    fav.data[0] ^= 1;

    props.updateRestaurant(restaurant_id, {
      ...props.data,
      favorite: fav,
    });
  };

  const handleDeleteClick = () => {
    props.deleteRestaurant(restaurant_id);
  };

  const renderRatingStar = (rating) => {
    let result = [];
    for (let i = 0; i < 5; i++) {
      let color = i < rating ? "#e0c300" : "#444444";

      result.push(
        <a href="#!" key={i + 1} onClick={() => handleRatingClick(i + 1)}>
          <FontAwesomeIcon icon={faStar} color={color} />
        </a>
      );
    }

    return result.map((star) => star);
  };

  const renderFavorite = (favorite) => {
    const icon = favorite === 1 ? faCheck : faTimes;
    const color = favorite === 1 ? "green" : "red";

    return (
      <a href="#!" onClick={(e) => handleFavoriteClick()}>
        <FontAwesomeIcon icon={icon} color={color} />
      </a>
    );
  };

  const renderedRating = renderRatingStar(rating);
  const renderedFavorite = renderFavorite(favorite);

  return (
    <tr>
      <td>{restaurant_name}</td>
      <td>{address}</td>
      <td>{renderedFavorite}</td>
      <td>{renderedRating}</td>
      <td>
        <button
          type="button"
          onClick={handleDeleteClick}
          className="btn btn-outline-danger"
        >
          <FontAwesomeIcon icon={faTrashAlt} color="red" /> Delete
        </button>
      </td>
    </tr>
  );
};

export default RestaurantListItem;
