package com.example.api_gateway.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.web.server.ServerHttpSecurity;
import org.springframework.security.web.server.SecurityWebFilterChain;

@Configuration
public class SecurityConfig {

    @Bean
    public SecurityWebFilterChain springSecurityFilterChain(ServerHttpSecurity http) {

//        return http
//        		.cors(cors -> {})
//                .csrf(ServerHttpSecurity.CsrfSpec::disable)
//                .authorizeExchange(exchange -> exchange
//                		.pathMatchers(HttpMethod.OPTIONS,"/**").permitAll()
//                		.pathMatchers("/auth-service/auth/signup" , "/auth-service/auth/login").permitAll()
//                        .anyExchange().authenticated())
//                .build();
    	
    	 return http
    	            .csrf(ServerHttpSecurity.CsrfSpec::disable)
    	            .cors(cors -> {})
    	            .authorizeExchange(exchanges ->
    	                    exchanges.anyExchange().permitAll()
    	            )
    	            .build();
    }
}