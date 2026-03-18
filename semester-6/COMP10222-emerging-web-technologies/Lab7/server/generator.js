// StAuth10065: I, Man Vu, 000801665 certify that this material is my original work. No other person's work has been used without due acknowledgement. I have not made my work available to anyone else.

var redis = require("redis");
const dotenv = require("dotenv").config();
var uniqid = require("uniqid");
const loremIpsum = require("lorem-ipsum").loremIpsum;

client = redis.createClient({
  url: process.env.REDIS_ENDPOINT,
  password: process.env.REDIS_PASSWORD,
});

function getRndInteger(min, max) {
  return Math.floor(Math.random() * (max - min)) + min;
}

function generateMessage() {
  channels = ["boiling", "mashing", "fermentation"];
  types = ["valid", "warning", "error"];

  channelId = getRndInteger(0, 3);
  typeId = getRndInteger(0, 3);
  time = Date.now();

  message = {
    id: uniqid(),
    channel: channels[channelId],
    type: types[typeId],
    timestamp: time,
    message: loremIpsum()
  };

  return message;
}

(function timeout() {
  setTimeout(function() {
    // publish to appropriate channel
    var message = generateMessage();
    var jsonString = JSON.stringify(message);

    client.publish(message.channel, jsonString);
    timeout();
  }, 1000);
})();
