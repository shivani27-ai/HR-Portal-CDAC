package com.lms.model;


import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PastOrPresent;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class EmployeeRegistrationFormModel {
	
	
	
	@NotBlank(message = "Full name is mandatory")
	@Size(min = 2, max = 50, message = "Full name must be between 2 and 50 characters")
	@Pattern(regexp = "^[A-Za-z]+(\\s[A-Za-z]+)*$",message = "Full name must contain only letters and single spaces")
	private String fullName;
	
	
	@NotBlank(message = "Gender is mandatory")
    private String gender;
	
	@NotNull(message = "Date of birth is mandatory")
	@PastOrPresent(message = "Date of birth cannot be a future date")
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate dateOfBirth;
	
	@NotBlank(message = "Personal email is mandatory")
	@Email(message = "Invalid email format")
    private String personalEmail;
	
	@NotBlank(message = "Personal mobile is mandatory")
	@Size(min = 10, max = 10, message = "Mobile number must be exactly 10 digits")
	@Pattern(regexp = "^[6-9]\\d{9}$",message = "Enter a valid 10-digit Indian mobile number")
    private String personalMobile;
	
    private String bloodGroup;
	
	@NotBlank(message = "Marital status is mandatory")
    private String maritalStatus;
	
	private String createdBy; // admin name from session
	
	
	//----------------------------------------------------
  
	@NotBlank(message = "Department is mandatory")
	@Size(min = 2, max = 50, message = "Department must be between 2 and 20 characters")
	@Pattern(regexp = "^[A-Za-z]+(\\s[A-Za-z]+)*$",message = "Department must contain only letters and single spaces")
    private String department;
	
	@NotBlank(message = "Designation is mandatory")
	@Size(min = 2, max = 50, message = "Designation must be between 2 and 20 characters")
	@Pattern(regexp = "^[A-Za-z]+(\\s[A-Za-z]+)*$",message = "Designation must contain only letters and single spaces")
    private String designation;
	
	@NotBlank(message = "Manager Id is mandatory")
	@Pattern(regexp = "^EMP\\d{3,6}$",message = "Manager ID must be in format EMP001, EMP0001, etc.")
    private String managerId;
	
	@NotNull(message = "Date Of Joining is mandatory")
	@DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate dateOfJoining;
	
    private String employmentType;
    
    @Pattern(regexp = "^$|^[A-Za-z]+([\\s\\-][A-Za-z]+)*$",message = "Work location must contain only letters, spaces, or hyphens")
    private String workLocation;
    
  //----------------------------------------------------
    
    private String addressLine1;
	private String addressLine2;
	
	@Pattern(regexp = "^$|^[A-Za-z]+([\\s\\-][A-Za-z]+)*$",message = "City must contain only letters, spaces, or hyphens")
	private String city;
	
	@Pattern(regexp = "^$|^[A-Za-z]+([\\s\\-][A-Za-z]+)*$",message = "City must contain only letters, spaces, or hyphens")
	private String state;
	
	@Pattern( regexp = "^$|^[1-9][0-9]{5}$",message = "Enter a valid 6-digit pincode")
	private String pincode;
	
	//----------------------------------------------------
	
	@Pattern(regexp = "^$|^[A-Za-z]+([\\s\\-][A-Za-z]+)*$",message = "Bank name must contain only letters, spaces, or hyphens")
	private String bankName;
	
	@Pattern(regexp = "^$|^[0-9]{9,18}$",message = "Account number must be 9 to 18 digits")
	private String accountNumber;
	
	@Pattern(regexp = "^$|^[A-Z]{4}0[A-Z0-9]{6}$",message = "Enter a valid IFSC code, like SBIN0005900,HDFC0001234 etc")
	private String ifscCode;
	
	//----------------------------------------------------
	
	@Pattern(regexp = "^$|^[A-Za-z]+([\\s\\-][A-Za-z]+)*$",message = "Name must contain only letters and single spaces")
	private String emergencyName;
	
	@Pattern(regexp = "^$|^[A-Za-z]+([\\s\\-][A-Za-z]+)*$",message = "Relationmust contain only letters and single spaces")
	private String emergencyRelation;
	
	@Pattern(regexp = "^$|^[6-9]\\d{9}$",message = "Enter a valid 10-digit Indian mobile number")
	private String emergencyMobile; 
	
	//----------------------------------------------------
	
	@NotBlank(message = "Password is mandatory")
	@Pattern(regexp = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]{8,}$",message = "Password must be at least 8 characters and include uppercase, lowercase, number, and special character")
	private String password;
	

}
