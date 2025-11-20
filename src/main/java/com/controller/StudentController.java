package com.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.entity.StudentEntity;
import com.repository.StudentRepository;

import jakarta.servlet.http.HttpSession;

import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

@Controller
public class StudentController {

	@Autowired
	StudentRepository studentRepository;

	@GetMapping("/studentSignup")
	public String studentSignup() {
		return "StudentSignup";
	}

	@PostMapping("/saveStudent")
	public String saveStudent(StudentEntity studentEntity) {

		studentRepository.save(studentEntity);

//		studentRepository.findAll()

		return "StudentLogin";
	}

	@GetMapping("/liststudent")
	public String listStudent(Model model) {

		List<StudentEntity> students = studentRepository.findAll();
		model.addAttribute("students", students);

		return "StudentList";
	}

	@GetMapping("/deletestudent")
	public String deletestudent(Integer studentId) {

		studentRepository.deleteById(studentId);

		return "redirect:/liststudent";
	}

	@GetMapping("/viewstudent")
	public String viewStudent(Integer studentId, Model model) {

		StudentEntity student = studentRepository.findById(studentId).get();
		model.addAttribute("student", student);

		return "ViewStudent";
	}

	@PostMapping("/searchstudent")
	public String postMethodName(String firstName, Model model) {

//		List<StudentEntity> students = studentRepository.findByFirstName(firstName);

		List<StudentEntity> students = studentRepository.searchByFirstName("%" + firstName + "%");
		System.out.println(firstName);
		System.out.println(students.size());

		model.addAttribute("students", students);

		return "SearchStudent";
	}

	@GetMapping("/editstudent")
	public String editStudent(Integer studentId, Model model) {

		Optional<StudentEntity> op = studentRepository.findById(studentId);

		if (op.isEmpty()) {
			return "";
		} else {
			StudentEntity student = op.get();
			model.addAttribute("student", student);
		}

		return "EditStudent";
	}

	@PostMapping("/updatestudent")
	public String updateStudent(StudentEntity studentEntity) {

		StudentEntity dbstudent = studentRepository.findById(studentEntity.getStudentId()).get();

		dbstudent.setFirstName(studentEntity.getFirstName());
		dbstudent.setLastName(studentEntity.getLastName());
		dbstudent.setEmail(studentEntity.getEmail());

		studentRepository.save(dbstudent);

		return "redirect:/liststudent";
	}
	
	@GetMapping("/login")
	public String login() {
		return "StudentLogin";
	}
	
	@PostMapping("/studentauthentication")
	public String studentAuthentication(@RequestParam String email, @RequestParam  String password) {
		
		List<StudentEntity> student = studentRepository.findByEmailAndPassword(email, password);
		
		if (student == null || student.isEmpty()) {
			return "StudentLogin";
		}else {
			return "redirect:/liststudent";
		}
		
	}
	
	
	

}
