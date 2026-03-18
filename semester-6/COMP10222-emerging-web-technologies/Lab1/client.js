var http = require("http");

callback = function (response) {
  console.log("callback...");
  var str = "";
  response.on("data", function (chunk) {
    str += chunk;
  });
  response.on("end", function () {
    console.log(str);
  });
};
// // Test 1
// //1_1: Execute three POST requests to insert three items into the collection.
// var options = { host: "localhost", path: "/api", port: "3001", method: "POST" };

// var data = {
//   status: "Warning",
//   message: "Overheating machine",
//   timestamp: "2019-09-03T15:36:56.200",
// };

// var req = http.request(options, callback);
// req.write(JSON.stringify(data));
// req.end();

// var data = {
//   status: "Error",
//   message: "Coolant leak",
//   timestamp: "2019-09-04T03:45:23.600",
// };

// var req = http.request(options, callback);
// req.write(JSON.stringify(data));
// req.end();

// var data = {
//   status: "Critical",
//   message: "Explosion imminent",
//   timestamp: "2019-09-05T06:25:23.600",
// };

// var req = http.request(options, callback);
// req.write(JSON.stringify(data));
// req.end();

// // 1_2 Execute a single item PUT request to modify a single item in the collection.
// var id = 2;
// var options = {
//   host: "localhost",
//   path: `/api/${id}`,
//   port: "3001",
//   method: "PUT",
// };

// var data = {
//   status: "Modified",
//   message: "Modified",
//   timestamp: "2019-09-05T06:25:23.300",
// };
// var req = http.request(options, callback);
// req.write(JSON.stringify(data));
// req.end();

// // 1_3 Execute three separate item GET requests to check if each item is correct.
// for (let i = 1; i <= 3; i++) {
//   var id = i;
//   var options = {
//     host: "localhost",
//     path: `/api/${id}`,
//     port: "3001",
//     method: "GET",
//   };

//   var req = http.request(options, callback);
//   req.end();
// }

// // Test 2
// // 2_3: Execute a single item DELETE request to delete a single item from the collection.
// callback2_2 = function (response) {
//   console.log("callback...");
//   var str = "";
//   response.on("data", function (chunk) {
//     str += chunk;
//   });
//   response.on("end", function () {
//     console.log(str);

//     var id = 2;
//     var options = {
//       host: "localhost",
//       path: `/api/${id}`,
//       port: "3001",
//       method: "DELETE",
//     };

//     var req = http.request(options, (response) => {
//       var options = {
//         host: "localhost",
//         path: "/api",
//         port: "3001",
//         method: "GET",
//       };

//       var req = http.request(options, callback);
//       req.end();
//     });
//     req.end();
//   });
// };

// // 2_1 Execute a single collection PUT request that replaces the collection with 4 new items.
// callback2_1 = function (response) {
//   console.log("callback...");
//   var str = "";
//   response.on("data", function (chunk) {
//     str += chunk;
//   });
//   response.on("end", function () {
//     console.log(str);

//     // 2_2 Execute a single collection GET request to check if all the items are correct.
//     var options = {
//       host: "localhost",
//       path: "/api",
//       port: "3001",
//       method: "GET",
//     };

//     var req = http.request(options, callback2_2);
//     req.end();
//   });
// };

// var options = {
//   host: "localhost",
//   path: `/api`,
//   port: "3001",
//   method: "PUT",
// };

// data = [
//   {
//     msgid: 1,
//     status: "Love you",
//     message: "You're the most beautiful woman in the world",
//     timestamp: 1608088802,
//   },
//   {
//     msgid: 2,
//     status: "Modified",
//     message: "Modified",
//     timestamp: "2019-09-05T06:25:23.300",
//   },
//   {
//     msgid: 3,
//     status: "Error",
//     message: "Coolant leak",
//     timestamp: "2019-09-04T03:45:23.600",
//   },
//   {
//     msgid: 4,
//     status: "Critical",
//     message: "Explosion imminent",
//     timestamp: "2019-09-05T06:25:23.600",
//   },
// ];

// var req = http.request(options, callback2_1);
// req.write(JSON.stringify(data));
// req.end();

// Test 3
callback3_7 = function (response) {
  console.log("callback...");
  var str = "";
  response.on("data", function (chunk) {
    str += chunk;
  });
  response.on("end", function () {
    console.log(str);

    var options = {
      host: "localhost",
      path: `/api`,
      port: "3001",
      method: "GET",
    };

    var req = http.request(options, callback);
    req.end();
  });
};

callback3_6 = function (response) {
  console.log("callback...");
  var str = "";
  response.on("data", function (chunk) {
    str += chunk;
  });
  response.on("end", function () {
    console.log(str);

    var id = 2;
    var options = {
      host: "localhost",
      path: `/api/${id}`,
      port: "3001",
      method: "DELETE",
    };

    var req = http.request(options, callback3_7);
    req.end();
  });
};

callback3_5 = function (response) {
  console.log("callback...");
  var str = "";
  response.on("data", function (chunk) {
    str += chunk;
  });
  response.on("end", function () {
    console.log(str);

    var id = 3;
    var options = {
      host: "localhost",
      path: `/api/${id}`,
      port: "3001",
      method: "PUT",
    };

    var data = {
      status: "Modified Test_3.5",
      message: "Modified",
      timestamp: "2019-09-05T06:25:23.300",
    };
    var req = http.request(options, callback3_6);
    req.write(JSON.stringify(data));
    req.end();
  });
};

callback3_4 = function (response) {
  console.log("callback...");
  var str = "";
  response.on("data", function (chunk) {
    str += chunk;
  });
  response.on("end", function () {
    console.log(str);

    var options = {
      host: "localhost",
      path: "/api",
      port: "3001",
      method: "POST",
    };

    var data = {
      status: "Warning",
      message: "Overheating machine",
      timestamp: "2019-09-03T15:36:56.200",
    };

    var req = http.request(options, callback);
    req.write(JSON.stringify(data));
    req.end();

    var data = {
      status: "Error",
      message: "Coolant leak",
      timestamp: "2019-09-04T03:45:23.600",
    };

    var req = http.request(options, callback3_5);
    req.write(JSON.stringify(data));
    req.end();
  });
};

callback3_3 = function (response) {
  console.log("callback...");
  var str = "";
  response.on("data", function (chunk) {
    str += chunk;
  });
  response.on("end", function () {
    console.log(str);

    var options = {
      host: "localhost",
      path: `/api`,
      port: "3001",
      method: "PUT",
    };

    data = [
      {
        msgid: 1,
        status: "Love you",
        message: "You're the most beautiful woman in the world",
        timestamp: 1608088802,
      },
      {
        msgid: 2,
        status: "Modified",
        message: "Modified",
        timestamp: "2019-09-05T06:25:23.300",
      },
      {
        msgid: 3,
        status: "Error",
        message: "Coolant leak",
        timestamp: "2019-09-04T03:45:23.600",
      },
    ];

    var req = http.request(options, callback3_4);
    req.write(JSON.stringify(data));
    req.end();
  });
};

callback3_2 = function (response) {
  console.log("callback...");
  var str = "";
  response.on("data", function (chunk) {
    str += chunk;
  });
  response.on("end", function () {
    console.log(str);

    var options = {
      host: "localhost",
      path: `/api`,
      port: "3001",
      method: "GET",
    };

    var req = http.request(options, callback3_3);
    req.end();
  });
};

// 3_1 Execute a single collection DELETE request to delete the entire collection.
var options = {
  host: "localhost",
  path: `/api`,
  port: "3001",
  method: "DELETE",
};

var req = http.request(options, callback3_2);
req.end();
