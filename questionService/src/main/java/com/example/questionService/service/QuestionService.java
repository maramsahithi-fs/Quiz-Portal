package com.example.questionService.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service; 
import com.example.questionService.Model.Question;
import com.example.questionService.Model.QuestionWrapper;
import com.example.questionService.Model.Response;
import com.example.questionService.dao.QuestionDao; 


@Service
public class QuestionService {

	@Autowired
	QuestionDao questionDao;
	
	public ResponseEntity<List<Question>> getAllQuestions() {
//		return questionDao.findAll();
		try {
			return new ResponseEntity<>(questionDao.findAll() , HttpStatus.OK);
		} 
		catch(Exception e) {
			e.printStackTrace();
		}
		return new ResponseEntity<>(questionDao.findAll() , HttpStatus.BAD_REQUEST);
	}

	public ResponseEntity<List<Question>> getQuestionByCategory(String category) {
//		 return questionDao.findAllByCategory(category);
		try {
			return new ResponseEntity<>(questionDao.findAllByCategory(category) , HttpStatus.OK);
		} 
		catch(Exception e) {
			e.printStackTrace();
		}
		return new ResponseEntity<>(questionDao.findAllByCategory(category), HttpStatus.BAD_REQUEST);
	}

	public ResponseEntity<String> addQuestion(Question question) {
		 questionDao.save(question);
//		 return "success";
		 try {
			 return new ResponseEntity<>("success" , HttpStatus.CREATED);
		 }
		 catch(Exception e) {
			 e.printStackTrace();
		 }
		 return new ResponseEntity<>("success" , HttpStatus.CONFLICT);
	}

	public ResponseEntity<List<Integer>> getQuestionForQuiz(String categoryName, int numQuestions) {
   
		List<Integer> questions = questionDao.findRandomQuestionsByCategory(categoryName , numQuestions);
	    return new ResponseEntity<>(questions , HttpStatus.OK);
	}

	public ResponseEntity<List<QuestionWrapper>> getQuestionFromId(List<Integer> questionIds) {
		 List<QuestionWrapper> wrappers = new ArrayList<>();
		 List<Question> questions = new ArrayList<>();
		 
		 for(Integer id : questionIds) {
			 questions.add(questionDao.findById(id).get());
		 }
		 
		 for(Question question : questions) {
			 QuestionWrapper wrapper = new QuestionWrapper();
			 wrapper.setId(question.getId());
			 wrapper.setQuestionTitle(question.getQuestionTitle());
			 wrapper.setOption1(question.getOption1());
			 wrapper.setOption2(question.getOption2());
			 wrapper.setOption3(question.getOption3());
			 wrapper.setOption4(question.getOption4());
			 wrappers.add(wrapper);
			 
		 }
		  
		 return new ResponseEntity<>(wrappers , HttpStatus.OK);
	}

	public ResponseEntity<Integer> getScore(List<Response> responses) {
		  
		 int right = 0;  
		 for(Response response : responses) {
			 Question question = questionDao.findById(response.getId()).get();
			 if(response.getResponse().equals((question.getRightAnswer()))) {
				 right++;
			 }
			  
		 }
		 return new ResponseEntity<>(right , HttpStatus.OK);
	} 
	
}
