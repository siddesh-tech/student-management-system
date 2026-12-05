package com.siddesh.student_management.repository;

import com.siddesh.student_management.entity.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * StudentRepository
 * Spring Data JPA repository for Student entity
 * Provides CRUD operations and custom queries for student database operations
 */
@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {
    
    // Find student by email
    Optional<Student> findByEmail(String email);
    
    // Check if student exists by email
    boolean existsByEmail(String email);
}
