const mysql = require("mysql");
const express = require("express");
const app = express();
const bodyParser = require("body-parser");
const cors = require("cors");

var corsOptions = {
  origin: "http://localhost:3000",
};

app.use(cors(corsOptions));

// parse requests of content-type - application/json
app.use(bodyParser.json());

// parse requests of content-type - application/x-www-form-urlencoded
app.use(bodyParser.urlencoded({ extended: true }));

const pool = mysql.createPool({
  connectionLimit: 30, //important
  host: "localhost",
  user: "root",
  port: "3306",
  password: "",
  database: "restaurant_management",
  debug: false,
});

// simple route
app.get("/", (req, res) => {
  res.json({ message: "Welcome to bezkoder application." });
});

app.get("/api", function (req, res) {
  //   // log to console that an api request has been received
  console.log("API REQUEST RECEIVED");

  //   // return all of the animals in the inventory as a JSON array
  if (req.query.act == "index") {
    let query = "SELECT * FROM restaurant";
    pool.query(query, (err, response) => {
      if (err) {
        console.error(err);
        return;
      }
      debugger;
      // rows updated
      console.log(response);
      res.json(response);
    });
  } else if (req.query.act == "add") {
    let updateQuery =
      "INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES (?,?,?,b?)";
    let query = mysql.format(updateQuery, [
      req.query.restaurant_name,
      req.query.address,
      req.query.rating,
      req.query.favorite,
    ]);

    console.log(query);

    pool.query(query, (err, response) => {
      if (err) {
        console.error(err);
        return;
      }
      // rows updated
      console.log(response.affectedRows);
      if (response.affectedRows === 1)
        res.json({
          status: "Restaurant has been successfully added",
          statusCode: 200,
        });
      else
        res.json({ status: `Can't find restaurant with id=${req.query.id}` });
    });
  } else if (req.query.act == "delete") {
    let deleteQuery = "DELETE FROM restaurant WHERE restaurant_id=?";
    let query = mysql.format(deleteQuery, [req.query.id]);
    // query = UPDATE `todo` SET `notes`='Hello' WHERE `name`='shahid'
    pool.query(query, (err, response) => {
      if (err) {
        console.error(err);
        return;
      }
      // rows updated
      console.log(query);
      console.log(response.affectedRows);

      if (response.affectedRows === 1)
        res.json({
          status: "Restaurant has been successfully deleted",
          statusCode: 200,
        });
      else
        res.json({ status: `Can't find restaurant with id=${req.query.id}` });
    });
  } else if (req.query.act == "update") {
    let updateQuery =
      "UPDATE restaurant SET restaurant_name=(?), address=(?), " +
      "rating=(?), favorite=(b?) WHERE restaurant_id=?";
    let query = mysql.format(updateQuery, [
      req.query.restaurant_name,
      req.query.address,
      req.query.rating,
      req.query.favorite,
      req.query.restaurant_id,
    ]);
    // query = UPDATE `todo` SET `notes`='Hello' WHERE `name`='shahid'
    pool.query(query, (err, response) => {
      if (err) {
        console.error(err);
        return;
      }
      // rows updated
      console.log(query);
      console.log(response.affectedRows);

      if (response.affectedRows === 1)
        res.json({
          status: "Restaurant has been successfully updated",
          statusCode: 200,
        });
      else
        res.json({ status: `Can't find restaurant with id=${req.query.id}` });
    });
  }

  // if no act is found
  else {
    res.json({ error: "act not found" });
  }
});

// set port, listen for requests
const PORT = process.env.PORT || 8080;
app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}.`);
});
