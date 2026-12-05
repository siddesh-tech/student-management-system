package com.siddesh.student_management.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;

/**
 * Student Entity
 * Represents a student record in the system with basic information
 */
@Entity
@Table(name = "students")
public class Student {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Student name cannot be empty")
    @Size(min = 2, max = 100, message = "Student name must be between 2 and 100 characters")
    @Column(nullable = false)
    private String name;

    @NotBlank(message = "Email cannot be empty")
    @Email(message = "Email should be valid")
    @Column(nullable = false, unique = true)
    private String email;

    @NotBlank(message = "Course cannot be empty")
    @Size(min = 2, max = 50, message = "Course must be between 2 and 50 characters")
    @Column(nullable = false)
    private String course;

    @NotNull(message = "Age cannot be null")
    @Min(value = 15, message = "Age must be at least 15")
    @Max(value = 60, message = "Age must not exceed 60")
    @Column(nullable = false)
    private Integer age;

    // Constructor - no args
    public Student() {
    }

    // Constructor - with all fields
    public Student(String name, String email, String course, Integer age) {
        this.name = name;
        this.email = email;
        this.course = course;
        this.age = age;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public Integer getAge() {
        return age;
    }

    public void setAge(Integer age) {
        this.age = age;
    }

    @Override
    public String toString() {
        return "Student{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", course='" + course + '\'' +
                ", age=" + age +
                '}';
    }
}
