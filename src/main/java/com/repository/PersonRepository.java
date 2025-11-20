package com.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.entity.PersonEntity;

@Repository
public interface PersonRepository extends JpaRepository<PersonEntity, Integer> {

	List<PersonEntity> findByRole(String role);

//	@Query(value = "SELECT * FROM persons WHERE role = 'students'", nativeQuery = true)
//	List<PersonEntity> findByStudent();

	
}
