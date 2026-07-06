package com.example.quizService.service;

import java.util.ArrayList;
import java.util.List; 
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
 
import com.example.quizService.Model.QuestionWrapper;
import com.example.quizService.Model.Quiz;
import com.example.quizService.Model.Response;
import com.example.quizService.dao.QuizDao;
import com.example.quizService.feign.QuizInterface;

@Service
public class QuizService {

	@Autowired
	QuizDao quizDao; 
	
	@Autowired
	QuizInterface quizInterface;

	public ResponseEntity<String> createQuiz(String category, int numQ, String title) {
		 
		List<Integer> questions = quizInterface.getQuestionsForQuiz(category, numQ).getBody();
		Quiz quiz = new Quiz();
		quiz.setTitle(title);
		quiz.setQuestionIds(questions);
		quizDao.save(quiz);
		
		return new ResponseEntity<>("Success" , HttpStatus.CREATED);
	}

	public ResponseEntity<List<QuestionWrapper>> getQuizQuestions(int id) {
		 Quiz quiz = quizDao.findById(id).get();
		 List<Integer> questionIds = quiz.getQuestionIds();
		 ResponseEntity<List<QuestionWrapper>> questions = quizInterface.getQuestionFromId(questionIds);
		
		return questions;
	}

	public ResponseEntity<Integer> calculateResult(Integer id, List<Response> responses) {
		  
		ResponseEntity<Integer> score = quizInterface.getScore(responses);
		
		 return score;
	}

	public ResponseEntity<List<Quiz>> getAllQuizzes() {
		 return new ResponseEntity<>(quizDao.findAll() , HttpStatus.OK);
	}
	 
}
