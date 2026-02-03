package com.lms.service;

import java.util.List;

import com.lms.dto.AttendanceExceptionsDto;
import com.lms.dto.DepartmentWiseHeadcount;
import com.lms.dto.HrReportBarDto;
import com.lms.dto.LeaveWiseCount;


public interface HrReportService {

	public List<DepartmentWiseHeadcount> getDepartmentWiseHeadcountList();
	public List<LeaveWiseCount> getLeaveWiseCountList();
	public HrReportBarDto getHrReportBar();
	public List<AttendanceExceptionsDto> getAttendanceException();


}
