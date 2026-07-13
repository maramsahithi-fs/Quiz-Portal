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
import com.example.quizService.Model.ResultDto;
import com.example.quizService.dao.QuizDao;
import com.example.quizService.feign.QuizInterface;
import com.example.quizService.feign.ResultInterface;

@Service
public class QuizService {

	@Autowired
	QuizDao quizDao; 
	
	@Autowired
	QuizInterface quizInterface;
	
	@Autowired
	private ResultInterface resultInterface;

	public ResponseEntity<String> createQuiz(String category, int numQ, String title , String username) {
		 
		List<Integer> questions = quizInterface.getQuestionsForQuiz(category, numQ).getBody();
		Quiz quiz = new Quiz();
		quiz.setTitle(title);
		quiz.setQuestionIds(questions);
		quiz.setCreatedBy(username);
		quizDao.save(quiz);
		
		return new ResponseEntity<>("Success" , HttpStatus.CREATED);
	}

	public ResponseEntity<List<QuestionWrapper>> getQuizQuestions(int id) {
		 Quiz quiz = quizDao.findById(id).get();
		 List<Integer> questionIds = quiz.getQuestionIds();
		 ResponseEntity<List<QuestionWrapper>> questions = quizInterface.getQuestionFromId(questionIds);
		 
		return questions;
	}

	public ResponseEntity<Integer> calculateResult(Integer id, List<Response> responses , String username) {
		  
		 Integer score = quizInterface.getScore(responses).getBody();
		 Quiz quiz = quizDao.findById(id).orElseThrow();
		 
		 ResultDto dto = new ResultDto();
		 dto.setUsername(username);
		 dto.setQuizId(quiz.getId());
		 dto.setQuizTitle(quiz.getTitle());
		 dto.setScore(score);
		 dto.setTotalQuestions(quiz.getQuestionIds().size());
		 
		 resultInterface.saveResult(dto);
		 
		 return new ResponseEntity<>(score , HttpStatus.OK);
	}

	public ResponseEntity<List<Quiz>> getAllQuizzes() {
		 return new ResponseEntity<>(quizDao.findAll() , HttpStatus.OK);
	}

	public ResponseEntity<List<Quiz>> getUserQuizzes(String username) {
		 return new ResponseEntity<>(quizDao.findByCreatedBy(username) , HttpStatus.OK);
	}
	 
}
