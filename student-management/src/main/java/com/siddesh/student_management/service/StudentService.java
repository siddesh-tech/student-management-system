package com.siddesh.student_management.service;

import com.siddesh.student_management.entity.Student;
import com.siddesh.student_management.repository.StudentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

/**
 * StudentService
 * Service layer for student business logic
 * Handles CRUD operations and business rules
 */
@Service
public class StudentService {

    @Autowired
    private StudentRepository studentRepository;

    /**
     * Get all students
     * @return List of all students
     */
    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    /**
     * Get student by ID
     * @param id Student ID
     * @return Optional containing student if found
     */
    public Optional<Student> getStudentById(Long id) {
        return studentRepository.findById(id);
    }

    /**
     * Create a new student
     * @param student Student object to create
     * @return Created student with generated ID
     */
    public Student createStudent(Student student) {
        // Check if email already exists
        if (studentRepository.existsByEmail(student.getEmail())) {
            throw new IllegalArgumentException("Student with email '" + student.getEmail() + "' already exists");
        }
        return studentRepository.save(student);
    }

    /**
     * Update an existing student
     * @param id Student ID
     * @param studentDetails Updated student details
     * @return Updated student
     */
    public Student updateStudent(Long id, Student studentDetails) {
        Optional<Student> studentOptional = studentRepository.findById(id);
        
        if (studentOptional.isEmpty()) {
            throw new IllegalArgumentException("Student with ID " + id + " not found");
        }

        Student student = studentOptional.get();
        
        // Update fields if provided
        if (studentDetails.getName() != null && !studentDetails.getName().isBlank()) {
            student.setName(studentDetails.getName());
        }
        
        // Check if new email is unique (if email is being changed)
        if (studentDetails.getEmail() != null && 
            !studentDetails.getEmail().isBlank() &&
            !studentDetails.getEmail().equals(student.getEmail())) {
            if (studentRepository.existsByEmail(studentDetails.getEmail())) {
                throw new IllegalArgumentException("Student with email '" + studentDetails.getEmail() + "' already exists");
            }
            student.setEmail(studentDetails.getEmail());
        }
        
        if (studentDetails.getCourse() != null && !studentDetails.getCourse().isBlank()) {
            student.setCourse(studentDetails.getCourse());
        }
        
        if (studentDetails.getAge() != null) {
            student.setAge(studentDetails.getAge());
        }
        
        return studentRepository.save(student);
    }

    /**
     * Delete a student by ID
     * @param id Student ID
     */
    public void deleteStudent(Long id) {
        if (!studentRepository.existsById(id)) {
            throw new IllegalArgumentException("Student with ID " + id + " not found");
        }
        studentRepository.deleteById(id);
    }

    /**
     * Find student by email
     * @param email Student email
     * @return Optional containing student if found
     */
    public Optional<Student> getStudentByEmail(String email) {
        return studentRepository.findByEmail(email);
    }
}
