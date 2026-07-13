package com.example.resultService.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.resultService.model.result;
import com.example.resultService.model.resultDto;
import com.example.resultService.service.resultService;

@RestController
@RequestMapping("/result")
public class resultController {
	
	@Autowired
	private resultService service;
	
	@PostMapping("/save")
	public ResponseEntity<String> saveResult(@RequestBody resultDto dto) {
		return service.saveResult(dto);
	}
	
	@GetMapping("/user/{username}")
	public ResponseEntity<List<result>> getResult(@PathVariable String username) {
		return service.getResults(username);
	}
	
	@GetMapping("/{id}")
	public ResponseEntity<result> getResultById(@PathVariable Integer id) {
		return service.getResultById(id);
	}

}
