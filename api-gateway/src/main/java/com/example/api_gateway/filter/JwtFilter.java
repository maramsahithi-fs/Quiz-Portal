package com.example.api_gateway.filter;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cloud.gateway.filter.GatewayFilterChain;
import org.springframework.cloud.gateway.filter.GlobalFilter;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.server.ServerWebExchange;

import com.example.api_gateway.jwt.JwtUtil;

import reactor.core.publisher.Mono;

@Component
public class JwtFilter implements GlobalFilter {

	@Autowired
	private JwtUtil jwtUtil;
	
	@Override
	public Mono<Void> filter(ServerWebExchange exchange , GatewayFilterChain chain) {
		
		if(exchange.getRequest().getMethod() == HttpMethod.OPTIONS) {
			return chain.filter(exchange);
		}
		
		String path = exchange.getRequest().getURI().getPath();
		
		
		if(path.startsWith("/auth/signup") || path.startsWith("/auth/login")) {
			 System.out.println("Skipping JWT Filter");
			return chain.filter(exchange);
		}
		
		System.out.println("Request Path = " + path);
		
		String authHeader = exchange.getRequest().getHeaders().getFirst(HttpHeaders.AUTHORIZATION);
		
		System.out.println("Authorization Header = " + authHeader);
		
		if(authHeader == null || !authHeader.startsWith("Bearer ")) {
			exchange.getResponse().setStatusCode(HttpStatus.UNAUTHORIZED);
			
			return exchange.getResponse().setComplete(); 
		}
		
		String token = authHeader.substring(7);
		
		System.out.println("Token = " + token);
		System.out.println("Username = " + jwtUtil.extractUsername(token));
		System.out.println("Valid = " + jwtUtil.validateToken(token));
		
		
		if(!jwtUtil.validateToken(token)) {
			exchange.getResponse().setStatusCode(HttpStatus.UNAUTHORIZED);
			
			return exchange.getResponse().setComplete();
		}
		
		String username = jwtUtil.extractUsername(token);
		
		System.out.println("Method = " + exchange.getRequest().getMethod());
		System.out.println("Path = " + exchange.getRequest().getURI().getPath());
		System.out.println("Username = " + jwtUtil.extractUsername(token));
		
		ServerWebExchange modifiedExchange = exchange.mutate()
				.request(
						exchange.getRequest().mutate()
						.header("username", username)
						.build())
				.build();
		
		return chain.filter(modifiedExchange);
	}
}
