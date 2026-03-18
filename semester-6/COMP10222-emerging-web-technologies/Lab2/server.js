// StAuth10065: I, Man Vu, 000801665 certify that this material is my original work. No other person's work has been used without due acknowledgement. I have not made my work available to anyone else.

// sqlite3 package used to create an sqlite database
var sqlite3 = require("sqlite3").verbose();

// create an sqlite database in-memory
var db = new sqlite3.Database(":memory:");

// express package used to create a server
var express = require("express");

// create an express instance to define our server
var app = express();

// include cors to allow for requests from our ReactJS app running on a different port
var cors = require("cors");

// accept requests from any origin
app.use(cors({ origin: "*" }));

var bodyParser = require("body-parser");
app.use(bodyParser.urlencoded({ extended: false }));
app.use(bodyParser.json());

// startup a collection of data to manage
db.serialize(function () {
  // create a fresh version of the table
  db.run("DROP TABLE IF EXISTS messages");
  db.run(
    "CREATE TABLE messages (msgid INTEGER PRIMARY KEY AUTOINCREMENT, status TEXT, message TEXT, timestamp INTEGER)"
  );

  // insert initial records into the table
  var stmt = db.prepare("INSERT INTO messages VALUES (?, ?,?,?)");
  stmt.run(
    "1",
    "Love you",
    "You're the most beautiful woman in the world",
    "1608088802"
  );
  stmt.finalize();
});

// Make the backend available at localhost:3001/api
app.get("/api", function (req, res) {
  // log to console that an api request has been received
  console.log("GET API REQUEST RECEIVED");

  db.all(
    "SELECT msgid, status, message, timestamp FROM messages",
    function (err, results) {
      if (err) {
        // console log error, return JSON error message
        console.log(err);
        res.json({ error: "Could not get messages" });
      } else {
        // send debug info to console
        console.log(JSON.stringify(results));

        // send back table data as JSON data
        res.json(results);
      }
    }
  );
});

app.put("/api", function (req, res) {
  debugger;
  console.log("PUT API REQUEST RECEIVED");
  console.log(req.body);

  db.all("DELETE FROM messages", function (err, results) {
    if (err) {
      // console log error, return JSON error message
      console.log(err);
      res.json({ error: "Could not get messages" });
    } else {
      console.log("DELETE COLLECTION SUCCESSFUL");
    }
  });

  var str = "";
  req.on("data", function (chunk) {
    str += chunk;
  });
  req.on("end", function () {
    console.log(str);

    var data = JSON.parse(str);
    console.log(data);

    var stmt = db.prepare("INSERT INTO messages VALUES (?,?,?,?)");
    for (let i = 0; i < data.length; i++) {
      stmt.run(`${i + 1}`, data[i].status, data[i].message, data[i].timestamp);
    }
    stmt.finalize();

    console.log("REPLACE COLLECTION SUCCESSFUL");

    res.json("REPLACE COLLECTION SUCCESSFUL");
  });
});

app.post("/api", function (req, res) {
  console.log("POST API REQUEST RECEIVED");

  var str = "";
  req.on("data", function (chunk) {
    str += chunk;
  });
  req.on("end", function () {
    console.log(str);

    var data = JSON.parse(str);
    console.log(data);

    var stmt = db.prepare(
      "INSERT INTO messages (status, message, timestamp) VALUES (?,?,?)"
    );
    stmt.run(data.status, data.message, data.timestamp);
    stmt.finalize();

    res.json("CREATE ENTRY SUCCESSFUL");
  });
});

app.delete("/api", function (req, res) {
  console.log("DELETE API REQUEST RECEIVED");

  db.all("DELETE FROM messages", function (err, results) {
    if (err) {
      // console log error, return JSON error message
      console.log(err);
      res.json({ error: "Could not get messages" });
    } else {
      console.log("DELETE COLLECTION SUCCESSFUL");
      // send back table data as JSON data
      res.json("DELETE COLLECTION SUCCESSFUL");
    }
  });
});

app.get("/api/:id", function (req, res) {
  const id = req.params.id;

  db.all(`SELECT * FROM messages WHERE msgid = ${id}`, function (err, results) {
    if (err) {
      // console log error, return JSON error message
      console.log(err);
      res.json({ error: "Could not get messages" });
    } else {
      console.log(results);
      res.json(results);
    }
  });
});

app.put("/api/:id", function (req, res) {
  const id = req.params.id;

  console.log("PUT API REQUEST RECEIVED");

  var str = "";
  req.on("data", function (chunk) {
    str += chunk;
  });
  req.on("end", function () {
    console.log(str);

    var data = JSON.parse(str);
    console.log(data);

    var stmt = db.prepare(
      "UPDATE messages SET status = ?, message = ?, timestamp = ? WHERE msgid = ?"
    );

    stmt.run(data.status, data.message, data.timestamp, id);
    stmt.finalize();

    res.json("UPDATE ITEM SUCCESSFUL");
  });
});

app.delete("/api/:id", function (req, res) {
  const id = req.params.id;

  var stmt = db.prepare("DELETE FROM messages WHERE msgid = ?");

  stmt.run(id);
  stmt.finalize();

  res.json("DELETE ITEM SUCCESSFUL");
});

// catch all case if no route found
app.get("*", function (req, res) {
  res.json({ error: "route not found" });
});

// run the server
const port = 3001;
var server = app.listen(port, function () {
  console.log(`listening on port ${port}!`);
});
