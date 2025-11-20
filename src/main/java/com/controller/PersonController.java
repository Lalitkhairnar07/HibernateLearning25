package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.PersonEntity;
import com.entity.StudentEntity;
import com.repository.PersonRepository;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;


@Controller
public class PersonController {

	@Autowired
	PersonRepository personRepository;
	
	
	
	@GetMapping("/addemployee")
	public String addEmployee() {
		return "AddEmployee";   
	}
	
	@PostMapping("/saveEmployee")
	public String saveEmployee(PersonEntity personEntity) {
		
//		System.out.println(personEntity.getContactNum());
		personRepository.save(personEntity);
		
		return "Login";
	}
	
	
	//person list of students
	
	@GetMapping("/studentlist")
	public String studentList(Model model) {
		
		List<PersonEntity> students = personRepository.findByRole("students");


		model.addAttribute("students", students);
		
		return "PersonList";
	}
	
	// all details of student
	
	@GetMapping("/viewperson")
	public String viewPerson(Integer personId, Model model) {
		
		PersonEntity person = personRepository.findById(personId).orElse(null);
		
//		PersonEntity person = personRepository.findPersonWithDetails(personId);
		
//		model.addAttribute("detail", person.getStudentDetail());
		model.addAttribute("person", person);
	
		return "ViewPerson";
		
	}
	
	
}
