package com.lms.service;


import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.lms.dto.AttendanceExceptionsDto;
import com.lms.dto.DepartmentWiseHeadcount;
import com.lms.dto.HrReportBarDto;
import com.lms.dto.LeaveWiseCount;
import com.lms.repository.AttendanceRepository;
import com.lms.repository.EmployeeEmploymentRepository;
import com.lms.repository.EmployeePersonalDetailsRepository;
import com.lms.repository.LeaveRequestRepository;
import jakarta.transaction.Transactional;

@Service
@Transactional
public class HrReportServiceImpl implements HrReportService{
	
	@Autowired
	private EmployeePersonalDetailsRepository employeePersonalDetailsRepository;
	@Autowired
	private EmployeeEmploymentRepository employeeEmploymentRepository;
	@Autowired
	private LeaveRequestRepository leaveRequestRepository;
	@Autowired
	private AttendanceRepository attendanceRepository;
	@Override
	
	
	
	public List<DepartmentWiseHeadcount> getDepartmentWiseHeadcountList() {
		
		List<DepartmentWiseHeadcount> list = employeeEmploymentRepository.getDepartmentWiseHeadcountList();
		return list;
	}
	
	
	@Override
	public List<LeaveWiseCount> getLeaveWiseCountList() {
		
		List<LeaveWiseCount> list = leaveRequestRepository.getLeaveWiseCountList();
		return list;
	}


	@Override
	public HrReportBarDto getHrReportBar() {
		
		HrReportBarDto dto = new HrReportBarDto();
		
		int totEmp = employeePersonalDetailsRepository.findAll().size();
		int actEmp = employeePersonalDetailsRepository.findAll().stream()
				.filter(l -> "ACTIVE".equalsIgnoreCase(l.getStatus())).collect(Collectors.toList()).size();
		int present = attendanceRepository.findAll().stream()
				.filter(l -> LocalDate.now().equals(l.getAttendanceDate())).collect(Collectors.toList()).size();
		
		dto.setTotalEmployees(totEmp);
		dto.setActiveEmployees(actEmp);
		dto.setOnLeaveToday(totEmp - present);
		return dto;
	}


	@Override
	public List<AttendanceExceptionsDto> getAttendanceException() {
				
		List<AttendanceExceptionsDto> list = new ArrayList<AttendanceExceptionsDto>();
		List<Object[]> obList = attendanceRepository.getAttendanceException();
		for(Object[] obj : obList)
		{
			AttendanceExceptionsDto dto = new AttendanceExceptionsDto();
			dto.setEmpId((String) obj[0]);
			dto.setEmpName((String) obj[1]);
			dto.setAttDate((Date) obj[2]);
			dto.setIssue((String) obj[3]);
			
			list.add(dto);
		}
		
		return list;
	}

}
