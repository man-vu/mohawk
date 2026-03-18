exports.handler = function (context, event, callback) {
  var redis = require("redis");
  var uniqid = require("uniqid");
  const axios = require('axios'); 
  var twiml = new Twilio.twiml.MessagingResponse();

  var redis_client = redis.createClient({
    url: context.REDIS_ENDPOINT,
    password: context.REDIS_PASSWORD,
  });

  var incoming_message = event.Body.split(" ");
  var command = incoming_message[0].toLowerCase();
  var action = incoming_message[1];
  var details = incoming_message.splice(2).join(" ");

  switch (command) {
    case "update":
      let data = JSON.stringify({
        message: action,
        status: details,
        timestamp: new Date().getTime(),
      });

      let key = uniqid();

      redis_client.hset("messages", key, data, (error, success) => {
        twiml.message("Message inserted with key = " + key);
        callback(null, twiml);
      });

      break;

    case "weather":
      const location = uri(event.Body.substring(command.length + 1));

      axios
        .get(`https://www.metaweather.com/api/location/search/${location}`)
        .then((response) => {
          const locations = response.data

          if (locations.length === 0) {
            twiml.message(`There are no location matching with your request.`);
            return callback(null, twiml);
          } else {
            const woeid = locations[0].woeid;
            axios
              .get(`https://www.metaweather.com/api/location/${woeid}`)
              .then((response) => {
                const weatherInformation = response.data;

                twiml.message(`This is the information. ${weatherInformation.consolidated_weather[0]}`)
                return callback(null, twiml);
              })
              .catch((error) => {
                console.log(error);
                return callback(error);
              })
          }
        })
        .catch((error) => {
          console.log(error);
          return callback(error);
        });

      break;

    case "helpme":
      twiml.message("Check weather temperatures at a location by texting 'weather <location>' - replace <location> with your desired location (e.g. weather toronto)");

      callback(null, twiml);
      break;
  }
};
