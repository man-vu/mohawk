<template>
  <transition name="modal">
    <div class="modal-mask">
      <div class="modal-wrapper">
        <div class="modal-container">
          <header class="modal-header">
            <h2 v-if="!editCourse">Add Course</h2>
            <h2 v-else>Edit Course</h2>
          </header>
          <form @submit.prevent="addCourse">
            <div class="form-control" :class="nameValidityClass">
              <label for="course-name">Course</label>
              <input
                id="course-name"
                name="course-name"
                type="text"
                v-model.trim="enteredName"
                @blur="validateInput"
              />
              <p v-if="nameValidity === 'invalid'">
                {{ nameErrorMessage }}
              </p>
            </div>
            <div class="form-control" :class="gradeValidityClass">
              <label for="course-grade">Grade</label>
              <input
                id="course-grade"
                name="course-grade"
                type="number"
                v-model.number="enteredGrade"
                min="0"
                max="100"
                @blur="validateInput"
              />
              <p v-if="gradeValidity === 'invalid'">
                {{ gradeErrorMessage }}
              </p>
            </div>
            <div>
              <button>Save</button>
              <button type="button" @click="reset">Reset</button>
              <button type="button" @click="$emit('closeModal')">Cancel</button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </transition>
</template>

<script>
export default {
  props: ['editCourse'],
  inject: ["courses"],
  computed: {
    nameValidityClass() {
      return {
        invalid: this.nameValidity === "invalid",
      };
    },
    gradeValidityClass() {
      return {
        invalid: this.gradeValidity === "invalid",
      };
    },
  },
  data() {
    return {
      enteredName: this.editCourse ? this.editCourse.name : "",
      enteredGrade: this.editCourse ? this.editCourse.grade : null,
      nameValidity: "pending",
      gradeValidity: "pending",
      nameErrorMessage: "",
      gradeErrorMessage: "",
    };
  },
  methods: {
    reset() {
      this.enteredName = "";
      this.enteredGrade = null;
      this.nameValidity = "pending";
      this.gradeValidity = "pending";
      this.nameErrorMessage = "";
      this.gradeErrorMessage = "";
    },
    addCourse() {
      const valid = this.validateInput();

      if (valid) {
        console.log(this.enteredName);
        console.log(this.enteredGrade);

        this.$emit("addCourse", {
          name: this.enteredName,
          grade: this.enteredGrade,
        });
        this.$emit("closeModal");
      }
    },
    validateInput() {
      // Check course name if it is empty or there has been an existing course with the same
      if (this.enteredName === "") {
        this.nameValidity = "invalid";
        this.nameErrorMessage = "Course name needs to be filled in!";
        return false;
      } else if (!this.editCourse &&
        this.courses.some((course) => course.name === this.enteredName)
      ) {
        this.nameValidity = "invalid";
        this.nameErrorMessage =
          "A course with the same name has existed!";
        return false;
      } else {
        this.nameValidity = "valid";
      }

      // Check if the entered grade is valid or empty
      if (this.enteredGrade === null || this.enteredGrade === "") {
        this.gradeValidity = "invalid";
        this.gradeErrorMessage = "Grade needs to be filled in!";
        return false;
      } else if (this.enteredGrade < 0 || this.enteredGrade > 100) {
        this.gradeValidity = "invalid";
        this.gradeErrorMessage = "Grade needs to be between 0 and 100!";
        return false;
      } else {
        this.gradeValidity = "valid";
      }

      return true;
    },
  },
};
</script>

<style scoped>
.modal-mask {
  position: fixed;
  z-index: 9998;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0, 0, 0, 0.5);
  display: table;
  transition: opacity 0.3s ease;
}

.modal-wrapper {
  display: table-cell;
  vertical-align: middle;
}

.modal-container {
  width: 300px;
  margin: 0px auto;
  padding: 20px 30px;
  background-color: #fff;
  border-radius: 2px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.33);
  transition: all 0.3s ease;
  font-family: Helvetica, Arial, sans-serif;
}

.modal-header h3 {
  margin-top: 0;
  color: #42b983;
}

.modal-body {
  margin: 20px 0;
}

.modal-default-button {
  float: right;
}

/*
 * The following styles are auto-applied to elements with
 * transition="modal" when their visibility is toggled
 * by Vue.js.
 *
 * You can easily play with the modal transition by editing
 * these styles.
 */

.modal-enter {
  opacity: 0;
}

.modal-leave-active {
  opacity: 0;
}

.modal-enter .modal-container,
.modal-leave-active .modal-container {
  -webkit-transform: scale(1.1);
  transform: scale(1.1);
}

.form-control.invalid label {
  color: red;
}

.form-control.invalid input {
  border-color: red;
}
</style>