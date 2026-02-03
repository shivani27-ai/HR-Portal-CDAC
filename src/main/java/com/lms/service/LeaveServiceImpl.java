package com.lms.service;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import com.lms.dto.LeaveRequestDto;
import com.lms.entity.LeaveRequest;
import com.lms.repository.LeaveRequestRepository;

import jakarta.transaction.Transactional;

@Service
@Transactional
public class LeaveServiceImpl implements LeaveService {

	@Autowired
	private LeaveRequestRepository leaveRequestRepository;
	
	private LeaveRequestDto toDto(LeaveRequest entity) {

	    if (entity.getToDate().isBefore(entity.getFromDate())) {
	        throw new IllegalArgumentException(
	            "Invalid leave data: toDate is before fromDate"
	        );
	    }

	    LeaveRequestDto dto = new LeaveRequestDto();

	    dto.setLeaveType(entity.getLeaveType());
	    dto.setFromDate(entity.getFromDate());
	    dto.setToDate(entity.getToDate());
	    dto.setReason(entity.getReason());
	    dto.setAppliedDate(entity.getAppliedDate());
	    dto.setStatus(entity.getStatus());

	    // ===== Derived field =====
	    int totalDays = (int) ChronoUnit.DAYS.between(
	            entity.getFromDate(),
	            entity.getToDate()
	    ) + 1;

	    dto.setTotalDays(String.valueOf(totalDays));

	    return dto;
	}
	
	

	
	
	
	@Override
	public boolean saveLeaveRequest(LeaveRequestDto leaveRequestDto) {
		
		if (leaveRequestDto.getToDate().isBefore(leaveRequestDto.getFromDate())) {
		
	         System.out.println("Invalid leave data: toDate is before fromDate");
	         return false;
	    }

		LeaveRequest leaveRequest = new LeaveRequest();
		leaveRequest.setLeaveId(this.generateLeaveId());		
		leaveRequest.setEmployeeId(leaveRequestDto.getEmployeeId());		
		leaveRequest.setLeaveType(leaveRequestDto.getLeaveType());
		leaveRequest.setFromDate(leaveRequestDto.getFromDate());
		leaveRequest.setToDate(leaveRequestDto.getToDate());
		leaveRequest.setReason(leaveRequestDto.getReason());
		leaveRequest.setStatus("PENDING");
		leaveRequest.setAppliedDate(LocalDate.now());
		leaveRequestRepository.save(leaveRequest);
		
		return true;
	}

	@Override
	public List<LeaveRequestDto> findByEmployeeId(String employeeId) {

		List<LeaveRequest> entities = leaveRequestRepository.findByEmployeeIdOrderByAppliedDateDesc(employeeId);

		return entities.stream().map(this::toDto).collect(Collectors.toList());
	}
	


	@Override
	public List<LeaveRequest> getAllLeaveByEmployee(String employeeId) {
		
		List<LeaveRequest> list = leaveRequestRepository.findByEmployeeIdOrderByAppliedDateDesc(employeeId);
		return list;
		
	}
	
	private String generateLeaveId() {
	    Pageable limitOne = PageRequest.of(0, 1);
	    List<String> ids = leaveRequestRepository.findLastLeaveId(limitOne);
	    if (ids.isEmpty()) {
	        return "LEV0001";
	    }
	    String lastId = ids.get(0); // EMP0042
	    int number = Integer.parseInt(lastId.substring(3));
	    number++;
	    return String.format("LEV%04d", number);
	}

}
