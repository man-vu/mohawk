import React from "react";
import CourseTable from "./components/CourseTable"
import Form from "./components/Form"
import './App.css'
import AnalyticsTable from "./components/AnalyticsTable";

export default class App extends React.Component {
  constructor(props) {
    super(props)

    this.state = {
      courses: [
        {
          id: 1,
          course_name: "Data Structures and Algorithms",
          course_grade: 99
        },
        {
          id: 2,
          course_name: "Java",
          course_grade: 92
        }
      ],
      edit_mode: false,
      edit_course: null,
      max_grade: 0,
      min_grade: 0,
      average_grade: 0
    }
  }

  componentDidMount() {
    this.handleAnalytics()
  }

  handleAnalytics = () => {
    const { courses } = this.state

    if (courses.length === 0 ) {
      this.setState({
        max_grade: 0,
        min_grade: 0,
        average_grade: 0
      })
    }
    else {
      let max = -1
      let min = 101
      let sum = 0

      courses.forEach(c => {
        let grade = parseInt(c.course_grade)
        if (max < grade) {
          max = grade
        }
        if (min > grade) {
          min = grade
        }
        sum += grade
      })

      

      this.setState({
        max_grade: max,
        min_grade: min,
        average_grade: sum / courses.length
      })
    }
  }
  
  handleFormSubmission = (course) => {
    debugger
    if (!this.state.edit_mode) {
      let key = 1;
      const {courses} = this.state

      if (courses.length > 0) {
        key = courses[courses.length - 1].id + 1
      }

      this.setState({
        courses: [...this.state.courses, 
          {
            id: key, 
            course_name: course.course_name, 
            course_grade: course.course_grade
          }
        ]
      }, () => this.handleAnalytics())
    } else {
      if (course != null) {
        let courses = this.state.courses;
        courses.forEach((c,i) => {
          if (c.id === this.state.edit_course.id) {
            courses[i] = {            id: c.id, 
              course_name: course.course_name, 
              course_grade: course.course_grade}
          }
        })

        this.setState({
          courses,
          edit_mode: false,
          edit_course: null
        }, () => this.handleAnalytics())
      }
    }
  }

  handleDeleteCourse = (id) => {
    if (id != null && id >= 1) {
      if (this.state.edit_mode && this.state.edit_course.id === id) {
        this.setState({
          courses: this.state.courses.filter((course) => course.id !== id),
          edit_mode: false,
          edit_course: null
        }, () => this.handleAnalytics()) 
      } else {
        this.setState({
          courses: this.state.courses.filter((course) => course.id !== id),
        }, () => this.handleAnalytics()) 
      }
    }
  }

  handleEditCourse = (id) => {
    let course = this.state.courses.find(c => c.id === id);
    
    if (course !== undefined) {
      this.setState({
        edit_mode: true,
        edit_course: course
      }, () => this.handleAnalytics())
    }
  }

  render() {
    const { courses, edit_course, edit_mode, max_grade, min_grade, average_grade} = this.state

    return <div className='App-header'>
    <CourseTable data={courses} onCourseDelete={this.handleDeleteCourse} onCourseEdit={this.handleEditCourse}/>
    <AnalyticsTable max_grade={max_grade} min_grade={min_grade} average_grade={average_grade} />
    <Form edit_course={edit_course} edit_mode={edit_mode} onFormSubmit={this.handleFormSubmission}/>  
  </div>
  }
}
