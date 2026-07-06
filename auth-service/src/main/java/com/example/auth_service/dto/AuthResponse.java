package com.example.auth_service.dto;

public class AuthResponse {

	private String message;

	public AuthResponse() {
		 
	} 
	
	public AuthResponse(String message) {
		 
		this.message = message;
	} 
	public String getMessage() {
		return message;
	}

	public void setMessage(String message) {
		this.message = message;
	}
	
	
}
