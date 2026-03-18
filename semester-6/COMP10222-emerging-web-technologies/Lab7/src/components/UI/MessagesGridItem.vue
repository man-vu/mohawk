<template>
  <tr :class="classObject">
    <td>{{ status }}</td>
    <td>{{ type }}</td>
    <td>{{ message }}</td>
    <td>{{ timeFormatted }}</td>
  </tr>
</template>

<script>
export default {
  props: ["id", "status", "type", "message", "timestamp"],
  computed: {
    timeFormatted() {
      const dateObject = new Date(this.timestamp);

      return dateObject.toLocaleString("en-US"); 
    },
    classObject() {
      const classObj = {};
      if (this.status === "valid") {
        classObj.tr__valid = true;
      } else if (this.status === "warning") {
        classObj.tr__warning = true;
      } else {
        classObj.tr__error = true;
      }

      return classObj;
    },
  },
};
</script>

<style scoped>
.table-styling td {
  padding: 12px 15px;
}

.tr__valid {
  background-color: green;
  color: white;
}

.tr__warning {
  background-color: yellow;
}

.tr__error {
  background-color: red;
  color: white;
}

.button-icon {
  cursor: pointer;
  margin-left: 20px;
}
</style>