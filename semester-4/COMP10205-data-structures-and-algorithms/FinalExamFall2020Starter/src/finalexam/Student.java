package finalexam;

// Complete this for Question # 3

import java.util.Objects;

public class Student {
    private Integer id;
    private String firstName;
    private String lastName;

    /**
     * Constructor with parameters for adding student to the arraylist and binary tree
     * @param id
     * @param firstName
     * @param lastName
     */
    public Student(Integer id, String firstName, String lastName) {
        this.id = id;
        this.firstName = firstName;
        this.lastName = lastName;
    }

    /**
     * Paramaterless constructor for initializing instances of lookups
     * @param id
     */
    public Student(Integer id) {
        this.id = id;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Student student = (Student) o;
        return id.equals(student.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id);
    }

    @Override
    public String toString() {
        return "Student{" +
                "id=" + id +
                ", firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                '}';
    }

    public Integer getId() {
        return id;
    }
}