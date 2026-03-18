import React from "react";

export default class Form extends React.Component {
  constructor(props) {
    super(props);
    this.state = {
      edit_mode: false,
      course_name: "",
      course_grade: "",
      error: "",
    };
  }

  static getDerivedStateFromProps(props, state) {
    if (!state.edit_mode && props.edit_mode) {
      state.course_grade = props.edit_course.course_grade;
      state.course_name = props.edit_course.course_name;
      state.edit_mode = true;
    } else if (
      !props.edit_mode &&
      props.edit_course === null &&
      state.edit_mode
    ) {
      state.course_grade = "";
      state.course_name = "";
      state.edit_mode = false;
    }

    return state;
  }

  validate = (data) => {
    let error = "";

    if (data.course_name === null || data.course_name === "") {
      error = "Course Name cannot be blank";
    }

    if (
      data.course_grade === null ||
      data.course_grade < 0 ||
      data.course_grade > 100
    ) {
      error += "\nGrade must be an integer between 0-100";
    }

    this.setState({ error });

    return error === "" ? true : false;
  };

  onCourseNameChange = (e) => {
    this.setState({ course_name: e.target.value });
  };

  onCourseGradeChange = (e) => {
    this.setState({ course_grade: e.target.value });
  };

  onSubmit = (e) => {
    e.preventDefault();
    const { course_name, course_grade } = this.state;

    let data = { course_name, course_grade };

    let validated = this.validate(data);

    console.log(validated);

    if (validated) {
      this.props.onFormSubmit(data);

      this.setState({
        course_grade: "",
        course_name: "",
        edit_mode: false,
      });
    }
  };

  render() {
    return (
      <form onSubmit={this.onSubmit}>
        <label htmlFor="course-name">Course Name: </label>
        <input
          name="course-name"
          type="text"
          placeholder="Enter course name"
          value={this.state.course_name}
          onChange={this.onCourseNameChange}
        />
        <br />

        <label htmlFor="course-grade">Grade: </label>
        <input
          name="course-grade"
          type="number"
          placeholder="Enter course name"
          onChange={this.onCourseGradeChange}
          value={this.state.course_grade}
          max="100"
          min="0"
        />

        {this.props.edit_mode ? (
          <input type="submit" value="Save" />
        ) : (
          <input type="submit" value="Submit" />
        )}

        <br />

        {this.state.error ?? <div>{this.state.error}</div>}
      </form>
    );
  }
}
