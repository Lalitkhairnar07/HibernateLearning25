package com.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.StudentDetailEntityﾠ;

@Repository
public interface StudentDetailRepo extends JpaRepository<StudentDetailEntityﾠ, Integer> {

	
}
