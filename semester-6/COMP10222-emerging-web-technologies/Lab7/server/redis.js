// StAuth10065: I, Man Vu, 000801665 certify that this material is my original work. No other person's work has been used without due acknowledgement. I have not made my work available to anyone else.

const redis = require("redis");
const dotenv = require("dotenv").config();
const uniqid = require("uniqid");

class Redis {
  constructor(emitter) {
    this.emitter = emitter;
    this.client = redis.createClient({
      url: process.env.REDIS_ENDPOINT,
      password: process.env.REDIS_PASSWORD,
    });

    this.client.monitor(function(err, res) {
      console.log("Entering monitoring mode.");
    });

    this.client.on("monitor", function(time, args) {
      // A new message from SMS!

      if (args[1] == "messages") {
        let id = args[2];
        let message = JSON.parse(args[3]);

        const msg = {
          id: message.id,
          message: message.message,
          status: message.status,
          timestamp: message.timestamp,
        };

        emitter.emit("sms-message", msg);
      }
    });
  }
}

module.exports = Redis;
