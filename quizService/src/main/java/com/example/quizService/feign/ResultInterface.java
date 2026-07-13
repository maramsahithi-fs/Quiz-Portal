package com.example.quizService.feign;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import com.example.quizService.Model.ResultDto; 

@FeignClient("RESULTSERVICE")
public interface ResultInterface {

	@PostMapping("/result/save")
	ResponseEntity<String> saveResult(@RequestBody ResultDto result);
	
}
