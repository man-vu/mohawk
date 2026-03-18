<template>
  <tr>
    <td>{{ name }}</td>
    <td>{{ grade }}</td>
    <td>
      <font-awesome-icon class="button-icon" @click="editCourse(id)" :icon="icons.faEdit" color="brown" />
      <font-awesome-icon class="button-icon" @click="deleteCourse(id)" :icon="icons.faTrashAlt" color="red" />
    </td>
  </tr>
</template>

<script>
import { FontAwesomeIcon } from "@fortawesome/vue-fontawesome";
import { faEdit, faTrashAlt } from "@fortawesome/free-solid-svg-icons";

export default {
  components: { FontAwesomeIcon },
  inject: ["deleteCourse", "editCourse"],
  props: ["name", "grade", "id"],
  methods: {},
  data() {
    return {
      icons: { faEdit, faTrashAlt },
    };
  },
};
</script>

<style scoped>
.table-styling td {
  padding: 12px 15px;
}

.button-icon {
cursor: pointer;
margin-left: 20px;
}
</style>