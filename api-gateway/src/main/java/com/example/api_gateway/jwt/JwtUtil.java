package com.example.api_gateway.jwt;

import java.security.Key;

import org.springframework.stereotype.Component;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;

@Component
public class JwtUtil {

	private final String SECRET = "mysecretkeymysecretkeymysecretkeymysecretkey";
	private Key getKey() {
		return Keys.hmacShaKeyFor(SECRET.getBytes());
	}
	
	public String extractUsername(String token) {
		Claims claims = Jwts.parser()
				.verifyWith((javax.crypto.SecretKey) getKey()) 
				.build()
				.parseSignedClaims(token)
				.getPayload();
		return claims.getSubject();
	}
	
	public boolean validateToken(String token) {
		
		try {
		Jwts.parser()
		.verifyWith((javax.crypto.SecretKey) getKey())
		.build()
		.parseSignedClaims(token);
		return true;
		} catch(Exception e) {
			 System.out.println(e.getMessage());
			return false;
		}
	}
	
}
