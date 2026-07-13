package com.example.resultService.service;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import com.example.resultService.dao.resultdao;
import com.example.resultService.model.result;
import com.example.resultService.model.resultDto;

@Service
public class resultService {
	
	@Autowired
	private resultdao resultDao;

	public ResponseEntity<String> saveResult(resultDto dto) {
		result res = new result();
		res.setUsername(dto.getUsername());
		res.setQuizId(dto.getQuizId());
		res.setQuizTitle(dto.getQuizTitle());
		res.setScore(dto.getScore());
		res.setTotalQuestions(dto.getTotalQuestions());
		res.setSubmittedAt(LocalDateTime.now());
		
		resultDao.save(res);
		
		return new ResponseEntity<>("Result Saved Successfully" , HttpStatus.CREATED);
	}

	public ResponseEntity<List<result>> getResults(String username) {
		 return new ResponseEntity<>(resultDao.findByUsernameOrderBySubmittedAtDesc(username) , HttpStatus.OK); 
	}
	
	public ResponseEntity<result> getResultById(Integer id) {
		return resultDao.findById(id)
				.map(result -> new ResponseEntity<>(result , HttpStatus.OK))
				.orElse(new ResponseEntity<>(HttpStatus.NOT_FOUND));
	}
}
