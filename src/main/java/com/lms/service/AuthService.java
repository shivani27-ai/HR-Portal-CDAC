package com.lms.service;

import com.lms.dto.UserLoginRequestDto;

public interface AuthService {
	
	public UserLoginRequestDto authenticateUser(String emailOrId, String password);

}
