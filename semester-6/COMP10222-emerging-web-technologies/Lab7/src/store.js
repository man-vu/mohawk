// StAuth10065: I, Man Vu, 000801665 certify that this material is my original work. No other person's work has been used without due acknowledgement. I have not made my work available to anyone else.

import { createStore } from "vuex";

const store = createStore({
  modules: {},
  state() {
    return {
      messages: [],
      keyword: "",
      statusFilter: "all",
    };
  },
  mutations: {
    loadData(state, payload) {
      state.messages = payload.messages;
    },
    addMessage(state, payload) {
      state.messages.push(payload.message);
    },
    updateKeyword(state, payload) {
      state.keyword = payload.keyword;
    },
    updateStatusFilter(state, payload) {
      state.statusFilter = payload.statusFilter;
    },
  },
  actions: {
    loadData(context, payload) {
      context.commit("loadData", payload);
    },
    addMessage(context, payload) {
      context.commit("addMessage", payload);
    },
    updateKeyword(context, payload) {
      context.commit("updateKeyword", payload);
    },
    updateStatusFilter(context, payload) {
      context.commit("updateStatusFilter", payload);
    },
  },
  getters: {
    allMessages(state) {
      let messages = state.messages;

      // Filter all messages based off status filter 
      if (state.statusFilter !== "all") {
        messages = messages.filter(message => message.status === state.statusFilter)
      }

      // Filter all messages if keyword is not null
      if (state.keyword !== "" && state.keyword !== null) {
        messages = messages.filter(
          (message) => 
            message.message.includes(state.keyword) ||
            message.type.includes(state.keyword)
        );
      }

      // Sort all messages in chronologically descending order
      return messages.sort((a, b) => b.timestamp - a.timestamp);
    },
    boilingMessages(_, getters) {
      // Get all filtered and sorted messages before performing type filtering again
      let messages = getters.allMessages;

      return messages.filter((message) => message.type === "boiling");
    },
    mashingMessages(_, getters) {
      // Get all filtered and sorted messages before performing type filtering again
      let messages = getters.allMessages;

      return messages.filter((message) => message.type === "mashing");
    },
    fermentationMessages(_, getters) {
      // Get all filtered and sorted messages before performing type filtering again
      let messages = getters.allMessages;

      return messages.filter((message) => message.type === "fermentation");
    },
    keyword(state) {
      return state.keyword;
    },
    statusFilter(state) {
      return state.statusFilter;
    },
  },
});

export default store;
