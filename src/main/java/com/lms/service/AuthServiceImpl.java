package com.lms.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.lms.dto.UserLoginRequestDto;
import com.lms.entity.Admin;
import com.lms.entity.EmployeeCredentials;
import com.lms.entity.EmployeePersonalDetails;
import com.lms.repository.AdminRepository;
import com.lms.repository.EmployeeCredentialsRepository;
import com.lms.repository.EmployeePersonalDetailsRepository;

import jakarta.transaction.Transactional;

@Service
@Transactional
public class AuthServiceImpl implements AuthService {
	
	@Autowired
	private EmployeePersonalDetailsRepository employeeRepository;
	@Autowired
	private AdminRepository adminRepository;
	@Autowired
	private EmployeeCredentialsRepository employeeLoginRepository;
	
	
	
	@Override
	public UserLoginRequestDto authenticateUser(String emailOrId, String password) {

		UserLoginRequestDto dto = new UserLoginRequestDto();
		
		List<Admin> listOfAdmins = adminRepository.findAll();
		
		for (Admin admin : listOfAdmins)
		{
			if (emailOrId.equals(admin.getUser()) || emailOrId.equals(admin.getEmail())) {
				
		
				if (admin.getPassword().equals(password) ) 
				{
					dto.setLoginId(admin.getUser());
					dto.setUserRole("Admin");
					dto.setLoginName(admin.getName());
					return dto;
				}
				
				return null;
			  }
		}

			EmployeePersonalDetails emp = employeeRepository.findByEmployeeIdOrPersonalEmail(emailOrId,emailOrId);
			if (emp != null) 
			{
				
				Optional<EmployeeCredentials> loginOptional = employeeLoginRepository.findById(emp.getEmployeeId());
				
				if(!loginOptional.isPresent())
					return null;
					
				
				EmployeeCredentials login = loginOptional.get();
				if(login.getPassword().equals(password))
				{   
					dto.setLoginId(emp.getEmployeeId());
					dto.setUserRole("EMP");
					dto.setLoginName(emp.getFullName());
					return dto;
				}
				
				return null;
				
				
			}

			return null;
		

	}

}
