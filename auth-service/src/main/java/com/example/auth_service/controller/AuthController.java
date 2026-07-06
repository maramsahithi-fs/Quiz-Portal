package com.example.auth_service.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.auth_service.Service.AuthService;
import com.example.auth_service.dto.LoginRequest;
import com.example.auth_service.dto.SignupRequest;

@RestController
@RequestMapping("/auth")
public class AuthController {

	@Autowired
	private AuthService authService;
	
	@PostMapping("/signup")
	public ResponseEntity<String> signup(@RequestBody SignupRequest request) {
		return authService.signup(request);
	}
	
	@PostMapping("login")
	public ResponseEntity<String> login(@RequestBody LoginRequest request) {
		return authService.login(request);
	}
	
}
