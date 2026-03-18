<template>
  <the-navigation></the-navigation>
  <main>
    <messages-filter></messages-filter>
    <router-view></router-view>
  </main>
  <footer>
    <router-view name="footer"></router-view>
  </footer>
</template>

<script>
import MessagesFilter from './components/MessagesFilter.vue';
import TheNavigation from "./components/nav/TheNavigation.vue";

// Tried to put this port number in .env file for recommended security tweaks
const port = process.env.VUE_APP_SERVER_ENDPOINT;
var endpoint = `http://localhost:${port}`;
console.log(endpoint);

var socket = io(endpoint);

export default {
  components: {
    TheNavigation,
    MessagesFilter
  },
  created: function () {
    socket.on("connect", function () {
      console.log("Connected to server");
    });

    socket.on("loading data", this.handleLoadData);
    socket.on("new data", this.handleNewMessage);
  },
  methods: {
    handleNewMessage(data) {
      this.$store.dispatch("addMessage", { message: data });
    },
    handleLoadData(data) {
      this.$store.dispatch("loadData", { messages: data });
    },
  },
};
</script>

<style>
* {
  box-sizing: border-box;
}

html {
  font-family: sans-serif;
}

body {
  margin: 0;
  background-color: rgba(46, 44, 44, 0.83);
}
</style>