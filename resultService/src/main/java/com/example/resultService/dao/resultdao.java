package com.example.resultService.dao;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.resultService.model.result;

public interface resultdao extends JpaRepository<result, Integer> {

	List<result> findByUsernameOrderBySubmittedAtDesc(String username);
}
