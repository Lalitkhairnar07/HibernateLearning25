package com.controller;

import java.util.List;
import com.repository.StudentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.PersonEntity;
import com.entity.StudentDetailEntityﾠ;
import com.repository.PersonRepository;
import com.repository.StudentDetailRepo;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

@Controller
public class StudentDetailController {

	private final StudentRepository studentRepository;

	private final PersonController personController;

	@Autowired
	StudentDetailRepo detailRepo;

	@Autowired
	PersonRepository personRepository;

	StudentDetailController(PersonController personController, StudentRepository studentRepository) {
		this.personController = personController;
		this.studentRepository = studentRepository;
	}

	@GetMapping("/studentDetail")
	public String studentDetail(Model model) {

		List<PersonEntity> persons = personRepository.findByRole("students");

		System.out.println("======>" + persons.size());
		model.addAttribute("persons", persons);

		return "StudentDetail";
	}

	@PostMapping("/saveStudentDetails")
	public String saveStudentDetails(StudentDetailEntityﾠ studentDetailEntityﾠ) {

		System.out.println(studentDetailEntityﾠ);
		detailRepo.save(studentDetailEntityﾠ);

		return "Home";
	}

	@GetMapping("/studentform")
	public String studentForm() {
		return "StudentForm";
	}

	// two form merch by studentForm -> studentSignup / studentDetails (personal)

	@PostMapping("/saveStudents")
	public String saveStudent(PersonEntity personEntity, StudentDetailEntityﾠ studentDetailEntityﾠ) {

		personRepository.save(personEntity);

		studentDetailEntityﾠ.setPersonEntity(personEntity);

//		studentRepository.save(studentDetailEntityﾠ);
		detailRepo.save(studentDetailEntityﾠ);

		return "home";
	}

	
	
	
}
