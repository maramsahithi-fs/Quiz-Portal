package com.example.quizService.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.example.quizService.Model.QuestionWrapper;
import com.example.quizService.Model.Quiz;
import com.example.quizService.Model.QuizDto;
import com.example.quizService.Model.Response;
import com.example.quizService.service.QuizService; 

@RestController
@RequestMapping("/quiz")
public class QuizController {

	@Autowired
	QuizService quizService;
	
	@PostMapping("/create")
	public ResponseEntity<String> createQuiz(@RequestBody QuizDto quizDto , @RequestHeader("username") String username) {
		 return quizService.createQuiz(quizDto.getCategoryName() , quizDto.getNumQuestions(),quizDto.getTitle(),username);
	}
	
	@GetMapping("get/{id}")
	public ResponseEntity<List<QuestionWrapper>> getQuizQuestions(@PathVariable int id) {
		return quizService.getQuizQuestions(id);
	}
	
	@PostMapping("/submit/{id}")
	public ResponseEntity<Integer> submitQuiz(@PathVariable int id,@RequestBody List<Response> responses,@RequestHeader("username") String username) {
		return quizService.calculateResult(id, responses,username);
	}
	
	@GetMapping("/all")
	public ResponseEntity<List<Quiz>> getAllQuizzes() {
		return quizService.getAllQuizzes();
	}
	
	@GetMapping("/user")
	public ResponseEntity<List<Quiz>> getUserQuizzes(@RequestHeader("username") String username) {
		return quizService.getUserQuizzes(username);
	}

}
