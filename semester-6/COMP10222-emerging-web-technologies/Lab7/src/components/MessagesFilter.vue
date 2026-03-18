<template>
  <div>
    <div class="form-control">
      <input
        type="text"
        placeholder="Enter filter keyword"
        v-model="keyword"
        @keyup="updateKeyword"
      />
      <button
        type="button"
        @click="updateKeyword"
        class="btn btn--primary btn--inside uppercase"
      >
        Search
      </button>

      <div>
        <input
          id="status-all"
          name="status"
          type="radio"
          value="all"
          v-model="status"
        />
        <label for="status-all">All</label>

        <input
          id="status-valid"
          name="status"
          type="radio"
          value="valid"
          v-model="status"
        />
        <label for="status-valid">Valid</label>

        <input
          id="status-warning"
          name="status"
          type="radio"
          value="warning"
          v-model="status"
        />
        <label for="how-warning">Warning</label>

        <input
          id="status-error"
          name="status"
          type="radio"
          value="error"
          v-model="status"
        />
        <label for="status-error">Error</label>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      keyword: "",
      status: "all",
    };
  },
  watch: {
    status: function(selectedOption) {
      debugger
      this.$store.dispatch("updateStatusFilter", {statusFilter: selectedOption})
    },
  },
  methods: {
    updateKeyword() {
      this.$store.dispatch("updateKeyword", { keyword: this.keyword });
    },
  },
};
</script>

<style scoped>
.form-control {
  text-align: center;
}

label {
  color: white;
  padding-left: 5px;
  font-size: 1.1rem;
}

input[type="radio"] {
  margin-left: 40px;
  margin-bottom: 40px;
}

input[type="text"] {
  width: 850px;
  background: #fff;
  color: #a3a3a3;
  font: inherit;
  box-shadow: 0 6px 10px 0 rgba(0, 0, 0, 0.1);
  border: 0;
  outline: 0;
  padding: 22px 18px;
  margin-top: 40px;
  margin-bottom: 40px;
}

.btn {
  display: inline-block;
  background: transparent;
  color: inherit;
  font: inherit;
  border: 0;
  outline: 0;
  padding: 0;
  transition: all 200ms ease-in;
  cursor: pointer;
}
.btn--primary {
  background: #7f8ff4;
  color: #fff;
  box-shadow: 0 0 10px 2px rgba(0, 0, 0, 0.1);
  border-radius: 2px;
  padding: 12px 36px;
}
.btn--primary:hover {
  background: #6c7ff2;
}
.btn--primary:active {
  background: #7f8ff4;
  box-shadow: inset 0 0 10px 2px rgba(0, 0, 0, 0.2);
}
.btn--inside {
  margin-left: -96px;
}
</style>