<template>
  <div class="table-wrapper">
    <table className="table-styling">
      <thead>
        <tr>
          <th>
            Course
            <a href="/#">
              <font-awesome-icon
                v-if="sortDirection === 'ascending'"
                @click="$emit('toggleSortByName')"
                :icon="icons.faAngleUp"
              />
              <font-awesome-icon
                v-else-if="sortDirection === 'descending'"
                @click="$emit('toggleSortByName')"
                :icon="icons.faAngleDown"
              />
            </a>
          </th>
          <th>
            Grade
            <a href="/#">
              <font-awesome-icon
                v-if="sortDirection === 'ascending'"
                @click="$emit('toggleSortByGrade')"
                :icon="icons.faAngleUp"
              />
              <font-awesome-icon
                v-else-if="sortDirection === 'descending'"
                @click="$emit('toggleSortByGrade')"
                :icon="icons.faAngleDown"
              />
            </a>
          </th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <transition-group name="list">
        <course-game-grid-item
          v-for="course in courses"
          :key="course.id"
          :id="course.id"
          :name="course.name"
          :grade="course.grade"
          class="list-item"
        ></course-game-grid-item>
        </transition-group>
      </tbody>
      <tfoot>
        <tr>
          <td>
            <strong>Maximum: {{ maximum }} / 100</strong>
          </td>
          <td>
            <strong>Minimum: {{ minimum }} / 100</strong>
          </td>
          <td>
            <strong>Average: {{ average }} / 100</strong>
          </td>
        </tr>
      </tfoot>
    </table>
  </div>
</template>

<script>
import CourseGameGridItem from "./CourseGameGridItem.vue";
import { FontAwesomeIcon } from "@fortawesome/vue-fontawesome";
import { faAngleUp } from "@fortawesome/free-solid-svg-icons";
import { faAngleDown } from "@fortawesome/free-solid-svg-icons";

export default {
  components: { CourseGameGridItem, FontAwesomeIcon },
  computed: {
    renderedIcon() {
      debugger;
      if (this.sortDirection === "ascending") {
        return this.icons.faAngleUp;
      } else {
        return this.icons.faAngleDown;
      }
    },
    minimum() {
      return this.courses.length === 0 ? 0 : Math.min.apply(
        null,
        this.courses.map((course) => course.grade)
      );
    },
    maximum() {
      return this.courses.length === 0 ? 0 : Math.max.apply(
        null,
        this.courses.map((course) => course.grade)
      );
    },
    average() {
      return this.courses.length === 0 ? 0 : (
        this.courses.reduce(
          (accumulator, current) => accumulator + current.grade,
          0
        ) / this.courses.length
      ).toPrecision(3);
    },
  },
  props: ["courses", "sortDirection", "sortBy"],
  data() {
    return {
      icons: { faAngleUp, faAngleDown },
    };
  },
  methods: {},
};
</script>

<style scoped>
.table-styling {
  border-collapse: collapse;
  /* margin: 25px 0; */
  margin-left: 50%;
  margin-right: 50%;
  font-size: 0.9em;
  font-family: sans-serif;
  min-width: 475px;
  box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
  margin-bottom: 70px;
}

.table-styling thead tr,
.table-styling tfoot tr {
  background-color: #009879;
  color: #ffffff;
  text-align: left;
}

.table-styling th,
.table-styling td {
  padding: 12px 15px;
}

.table-styling tbody tr {
  border-bottom: 1px solid #dddddd;
}

.table-styling tbody tr:nth-of-type(even) {
  background-color: #f3f3f3;
}

.table-styling tbody tr:last-of-type {
  border-bottom: 2px solid #009879;
}

.table-wrapper {
  display: flex;
  justify-content: center;
  margin-bottom: 30px;
}

.list-enter-active, .list-leave-active {
  transition: all 0.5s;
}
.list-enter, .list-leave-to /* .list-leave-active below version 2.1.8 */ {
  opacity: 0;
  transform: translateX(30px);
}
</style>