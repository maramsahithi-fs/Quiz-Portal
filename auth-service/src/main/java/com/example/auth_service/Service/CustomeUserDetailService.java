package com.example.auth_service.Service;
 
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.*; 
import org.springframework.stereotype.Service;

import com.example.auth_service.Model.User;
import com.example.auth_service.repo.UserRepo; 

@Service
public class CustomeUserDetailService implements UserDetailsService {

	@Autowired
	private UserRepo repo;
	
	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException{
		 User user = repo.findByUsername(username)
				.orElseThrow(() -> 
				new UsernameNotFoundException("User not found"));
		
		return org.springframework.security.core.userdetails.User
				.withUsername(user.getUsername())
				.password(user.getPassword())
				.roles(user.getRole())
				.build();
	}
}
