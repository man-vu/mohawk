import React from "react";
import "../styles/components/table.css";

const CourseTable = (props) =>
  props.data.length === 0 ? (
    <div>No courses added yet</div>
  ) : (
    <table>
      <thead>
        <tr>
          <th>Course Name</th>
          <th>Grade</th>
          <th>Edit</th>
          <th>Delete</th>
        </tr>
      </thead>
      <tbody>
        {props.data.map(({ id, course_name, course_grade }) => (
          <tr key={id}>
            <th>{course_name}</th>
            <th>{course_grade}</th>
            <th>
              <a href="#" onClick={() => props.onCourseEdit(id)}>
                Edit
              </a>
            </th>
            <th>
              <a href="#" onClick={() => props.onCourseDelete(id)}>
                Delete
              </a>
            </th>
          </tr>
        ))}
      </tbody>
    </table>
  );

export default CourseTable;
