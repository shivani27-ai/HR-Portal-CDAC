package com.lms.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.ToString;

@Data
@ToString
@AllArgsConstructor
public class DepartmentWiseHeadcount {
	
	private String departmentName = "#";
    private Long totalCount =  0l;
    private Long activeCount = 0l;
    private Long inactiveCount = 0l;
 
    
}
