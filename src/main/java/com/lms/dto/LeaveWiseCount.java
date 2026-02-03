package com.lms.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.ToString;

@Data
@ToString
@AllArgsConstructor
public class LeaveWiseCount {
	
	private String leaveType = "$";
    private Long totalCount= 0l;
    private Long pendingCount= 0l;
    private Long approvedCount= 0l;
    private Long rejectedCount= 0l;
	
}
