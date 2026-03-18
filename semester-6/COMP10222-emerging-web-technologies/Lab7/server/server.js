// StAuth10065: I, Man Vu, 000801665 certify that this material is my original work. No other person's work has been used without due acknowledgement. I have not made my work available to anyone else.

const app = require("express")();
// const cors = require("cors")
var redis = require("redis");
var Bot = require("slackbots");
const dotenv = require("dotenv").config();
const Redis = require("./redis.js");
var uniqid = require("uniqid");

const http = require("http").Server(app);
var server = app.listen(process.env.SERVER_PORT, function() {
  console.log(`server listening on port ${process.env.SERVER_PORT}`);
});

const io = require("socket.io")(server, { origins: "*:*" });

io.on("connection", function(socket) {
  console.log("a new user connected");

  socket.emit("loading data", messages);
});

// Store all messages sent from all channels in memory
let messages = [];

client = redis.createClient({
  url: process.env.REDIS_ENDPOINT,
  password: process.env.REDIS_PASSWORD,
});

// When we successfully subcribe to a channel...
client.on("subscribe", function(channel, count) {});

// When we receive a message from a channel from generator.js file
client.on("message", function(chl, msg) {
  messageObj = JSON.parse(msg);

  const { id, channel, type, timestamp, message } = messageObj;

  addMessage(id, type, channel, message, timestamp);
});

// subscribe to channel1
client.subscribe("boiling");
client.subscribe("mashing");
client.subscribe("fermentation");

/// Handle messages from SMS FaaS
const events = require("events");
const emitter = new events.EventEmitter();

const redisEmitter = new Redis(emitter);

emitter.on("sms-message", async function(message) {
  addMessage(
    message.id,
    message.message,
    "boiling",
    message.status,
    message.timestamp
  );
});

/// Add messages
function addMessage(id, status, type, message, timestamp) {
  const msg = {
    id,
    status,
    type,
    message,
    timestamp,
  };

  messages.push(msg);

  io.emit("new data", msg);
  console.log(messages);
}

/// Handle messages from Slackbots
var settings = {
  token: process.env.SLACKBOT_TOKEN,
  name: "Slackbot",
};

var bot = new Bot(settings);
bot.on("start", function() {});

bot.on("message", function(data) {
  if (data.type === "message" && data.subtype !== "bot_message") {
    if (data.text.search("update") > -1) {
      var splits = data.text.split(" ");
      const status = splits[1];
      const message = data.text
        .substr(splits[0].length + splits[1].length + 1)
        .trim();

      // Message from Slackbot has not been assigned id, so it's a good idea to assign one using uniqid
      addMessage(uniqid(), status, "mashing", message, Date.now());
    }
  }
});
