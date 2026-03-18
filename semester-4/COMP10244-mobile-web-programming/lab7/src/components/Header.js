import React from "react";
import { Link } from "react-router-dom";
import "../App.css";

const Header = () => (
  <header className="topnav">
      <Link to="/">Home</Link>
      <Link to="/edit">Edit</Link>
      <Link to="/about">About</Link>
  </header>
);

export default Header;
