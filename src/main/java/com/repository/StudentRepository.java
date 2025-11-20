package com.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.entity.StudentEntity;

@Repository
public interface StudentRepository extends JpaRepository<StudentEntity, Integer> {
	
	List<StudentEntity> findByFirstName(String firstName);
	
	@Query(value = "SELECT * FROM students WHERE first_name LIKE :firstName", nativeQuery = true)
	List<StudentEntity> searchByFirstName(String firstName);
	
	List<StudentEntity> findByEmailAndPassword(String email, String Password);

}
