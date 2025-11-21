package com.springboot.controller;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.springboot.binding.Student;
import com.springboot.entity.StudentEntity;
import com.springboot.repository.StudentRepository;


@Controller
public class StudentController {

	@Autowired
	private StudentRepository studentRepo;
	// Method to load student forms
	
	@GetMapping("/")
	public String loadForm(Model model)
	{
		// Model is used to send the data to UI
		
		loadFormData(model);
		
		return "index";
	}

	private void loadFormData(Model model) {
		List<String> courseList = new ArrayList<>();
		courseList.add("Java");
		courseList.add("AWS");
		courseList.add("Oracle");
		courseList.add("C++");
		courseList.add("Python");
		
		
		List<String> timingList = new ArrayList<>();
		timingList.add("Morning");
		timingList.add("Afternoon");
		timingList.add("Evening");
		
		model.addAttribute("courses",courseList);
		model.addAttribute("timings", timingList);
		
		Student student = new Student();
		model.addAttribute("student", student);
	}
	
	// Method to save the form data
	@PostMapping("/save")
	public String handleSbumit(Student stu, Model model)
	{
		//System.out.println(stu);
		
		StudentEntity entity = new StudentEntity();
		
		
		//copy data from binding obj to entity obj
		BeanUtils.copyProperties(stu, entity);
		entity.setTimings(Arrays.toString(stu.getTimings()));
		studentRepo.save(entity);
		
		
		model.addAttribute("msg", "Student Save");
		loadForm(model);
		return "index";
	}
	
	// Method to display student data
	@GetMapping("/viewStudents")
	public String getStudents(Model model)
	{
		List<StudentEntity> list = studentRepo.findAll();
		
		model.addAttribute("studentData", list);
		return "data";
	}
}
