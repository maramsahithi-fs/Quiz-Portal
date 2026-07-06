package com.example.auth_service.Service;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.example.auth_service.Model.User;
import com.example.auth_service.dto.LoginRequest;
import com.example.auth_service.dto.SignupRequest; 
import com.example.auth_service.jwt.JwtUtil;
import com.example.auth_service.repo.UserRepo;

@Service
public class AuthService {
	 
	@Autowired 
	JwtUtil jwtUtil;
	
	@Autowired
	private UserRepo repo;
	
	@Autowired
	private PasswordEncoder passwordEncoder;

	public ResponseEntity<String> signup(SignupRequest request) {
		 Optional<User> existingUser = repo.findByUsername(request.getUsername());
		 if(existingUser.isPresent()) {
			 return ResponseEntity.badRequest().body("Username already exists");
		 }
		 
		 if(repo.findByUsername(request.getUsername()).isPresent()) {
			    return ResponseEntity.badRequest().body("Username already exists");
			}

			if(repo.findByEmail(request.getEmail()).isPresent()) {
			    return ResponseEntity.badRequest().body("Email already exists");
			}
		 
		 User user = new User();
		 user.setUsername(request.getUsername());
		 user.setEmail(request.getEmail());
		 user.setPassword(passwordEncoder.encode(request.getPassword()));
		 user.setRole("USER");
		 repo.save(user);
		 
		 return ResponseEntity.ok("User Registered Successfully");
	}

	public ResponseEntity<String> login(LoginRequest request) {
		 Optional<User> user = repo.findByUsername(request.getUsernameOrEmail())
				 .or(() -> repo.findByEmail(request.getUsernameOrEmail())) ;
		 if(user.isEmpty()) {
			 return ResponseEntity.badRequest().body("User not found");
		 }
		 
		 boolean match = passwordEncoder.matches(request.getPassword(), user.get().getPassword());
		 
		 if(!match) {
			 return ResponseEntity.badRequest().body("Invalid Password");
		 }
		 
		 String token = jwtUtil.generateToken(user.get().getUsername());
		 
		 return ResponseEntity.ok(token);
	}

}
