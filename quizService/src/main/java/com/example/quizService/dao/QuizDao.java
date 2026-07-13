package com.example.quizService.dao;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.quizService.Model.Quiz;
 

public interface QuizDao extends JpaRepository<Quiz, Integer>{

	List<Quiz> findByCreatedBy(String username);
}
