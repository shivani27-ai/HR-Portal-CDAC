package com.lms.dto;

import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class UserLoginRequestDto {
	
	private String loginName;
    private String loginId;
    private String userRole;
}