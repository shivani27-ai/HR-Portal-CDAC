package com.lms.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@ToString
@NoArgsConstructor
@AllArgsConstructor
public class EmployeeDirectoryModel {
	
	private String employeeId = "##"; 
	private String fullName = "##";
	private String department= "##";
    private String designation= "##";
    private String status = "##";
    
    
    
    

}
