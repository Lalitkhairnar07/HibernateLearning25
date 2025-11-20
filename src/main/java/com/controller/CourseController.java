package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;

import com.entity.CourseEntity;
import com.repository.CourseRepository;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;



@Controller
public class CourseController {

	@Autowired
	CourseRepository courseRepository;
	
	@GetMapping("/course")
	public String course() {
		return "Course";
	}
	
	@PostMapping("/saveCourse")
	public String saveCourse(@Validated CourseEntity courseEntity, BindingResult result, Model model) {
		
		if (result.hasErrors()) {
			model.addAttribute("result", result);
			
			return "Course";
		}else {
			courseRepository.save(courseEntity);
			
			return "Login";
		}
//		${result.getFieldError("firstName").getDefaultMessage()}
		
	}
	
	
	
}
