<template>
  <div>
    <base-toggle-container>
      <template #toggleButton>
        <base-button
          id="isHonour"
          labelText="Honour"
          :defaultState="isHonour"
          @change="toggleHonourButton"
          color="brown"
        />
      </template>
    </base-toggle-container>

    <base-toggle-container>
      <template #toggleButton>
        <base-button
          labelText="Failed"
          id="isFailed"
          :defaultState="isFailed"
          @change="toggleFailedButton"
          color="red"
        />
      </template>
    </base-toggle-container>

    <courses-filter @filterUpdate="updateFilterKeyword"></courses-filter>
    <course-grade-grid
      :courses="filteredAndSortedCourses"
      :sortDirection="sortDirection"
      :sortBy="sortBy"
      @toggleSortByName="toggleSortByName"
      @toggleSortByGrade="toggleSortByGrade"
    ></course-grade-grid>

    <add-edit-course-form-modal
      v-if="addEditCourseFormModalVisibility"
      :editCourse="editCourse"
      @closeModal="closeAddEditCourseFormModal"
      @addCourse="saveCourse"
    ></add-edit-course-form-modal>

    <font-awesome-icon
      class="add-button"
      color="green"
      size="3x"
      :icon="icons.faPlusCircle"
      @click="openAddEditCourseFormModal"
    />
  </div>
</template>

<script>
import AddEditCourseFormModal from "./components/AddEditCourseFormModal.vue";
import CourseGradeGrid from "./components/CourseGradeGrid";
import CoursesFilter from "./components/CoursesFilter.vue";
import BaseButton from "./components/UI/BaseButton.vue";
import BaseToggleContainer from "./components/UI/BaseToggleContainer";
import { FontAwesomeIcon } from "@fortawesome/vue-fontawesome";
import { faPlusCircle } from "@fortawesome/free-solid-svg-icons";

export default {
  provide() {
    return {
      deleteCourse: this.deleteCourse,
      editCourse: this.setEditCourse,
      courses: this.courses,
    };
  },
  components: {
    CourseGradeGrid,
    AddEditCourseFormModal,
    CoursesFilter,
    BaseButton,
    BaseToggleContainer,
    FontAwesomeIcon,
  },
  computed: {
    filteredAndSortedCourses() {
      let result = this.courses;
      if (this.isHonour) {
        result = result.filter((course) => course.grade >= 80);
      } else if (this.isFailed) {
        result = result.filter((course) => course.grade < 50);
      }

      result =
        this.filterKeyword === null
          ? result
          : result.filter(
              (course) =>
                course.name
                  .toLowerCase()
                  .includes(this.filterKeyword.toLowerCase()) ||
                course.grade.toString().includes(this.filterKeyword)
            );

      const sortDirection = this.sortDirection;

      if (this.sortBy === "name") {
        return result.slice().sort((a, b) => {
          if (sortDirection == "ascending") {
            return a.name == b.name ? 0 : a.name > b.name ? 1 : -1;
          }

          if (sortDirection == "descending") {
            return a.name == b.name ? 0 : a.name < b.name ? 1 : -1;
          }
        });
      } else {
        return result.slice().sort((a, b) => {
          if (sortDirection == "ascending") {
            return parseInt(a.grade) < parseInt(b.grade) ? 1 : -1;
          }

          if (sortDirection == "descending") {
            return parseInt(a.grade) > parseInt(b.grade) ? 1 : -1;
          }
        });
      }
    },
  },
  data() {
    return {
      courses: [
        {
          id: "english67",
          name: "English",
          grade: 67,
        },
        {
          id: "math57",
          name: "math",
          grade: 57,
        },
        {
          id: "history95",
          name: "history",
          grade: 95,
        },
        {
          id: "Geography32",
          name: "Geography",
          grade: 32,
        },
        {
          id: "Art98",
          name: "Art",
          grade: 98,
        },
        {
          id: "Music12",
          name: "Music",
          grade: 12,
        },
        {
          id: "Science81",
          name: "Science",
          grade: 81,
        },
        {
          id: "Drama99",
          name: "Drama",
          grade: 99,
        },
      ],
      sortBy: "name",
      sortDirection: "ascending",
      addEditCourseFormModalVisibility: false,
      filterKeyword: null,
      isHonour: false,
      isFailed: false,
      editCourse: null,
      icons: { faPlusCircle },
    };
  },
  watch: {
    isHonour(val) {
      if (val) {
        this.isFailed = false;
      }
    },
    isFailed(val) {
      if (val) {
        this.isHonour = false;
      }
    },
  },
  methods: {
    saveCourse(data) {
      if (!this.editCourse) {
        const course = {
          id: data.name + data.grade,
          name: data.name,
          grade: data.grade,
        };

        this.courses.push(course);
      } else {
        const editedCourse = this.courses.find(
          (course) => course.id === this.editCourse.id
        );

        editedCourse.id = data.name + data.grade;
        editedCourse.name = data.name;
        editedCourse.grade = data.grade;
      }
    },
    setEditCourse(id) {
      this.editCourse = this.courses.find((course) => course.id === id);
      this.openAddEditCourseFormModal();
    },
    deleteCourse(courseId) {
      this.courses = this.courses.filter((course) => course.id !== courseId);
    },
    openAddEditCourseFormModal() {
      this.addEditCourseFormModalVisibility = true;
    },
    closeAddEditCourseFormModal() {
      this.addEditCourseFormModalVisibility = false;
      this.editCourse = null;
    },
    updateFilterKeyword(keyword) {
      this.filterKeyword = keyword;
    },
    toggleSortByName() {
      this.sortBy = "name";
      this.sortDirection =
        this.sortDirection === "ascending" ? "descending" : "ascending";
    },
    toggleSortByGrade() {
      this.sortBy = "grade";
      this.sortDirection =
        this.sortDirection === "ascending" ? "descending" : "ascending";
    },
    toggleHonourButton(value) {
      if (typeof value === "boolean") this.isHonour = value;
    },
    toggleFailedButton(value) {
      if (typeof value === "boolean") this.isFailed = value;
    },
  },
};
</script>

<style>
.add-button {
  cursor: pointer;
  position: fixed;
  bottom: 10px;
  right: 10px;
}
</style>