package com.lms.service;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;

import com.lms.dto.AttendanceDto;
import com.lms.dto.EmployeeAddressDto;
import com.lms.dto.EmployeeBankDetailsDto;
import com.lms.dto.EmployeeCredentialsDto;
import com.lms.dto.EmployeeEmergencyContactDto;
import com.lms.dto.EmployeeEmploymentDetailsDto;
import com.lms.dto.EmployeePersonalDetailsDto;
import com.lms.dto.LeaveRequestDto;
import com.lms.entity.AttendanceEntity;
import com.lms.entity.EmployeeAddress;
import com.lms.entity.EmployeeBankDetails;
import com.lms.entity.EmployeeCredentials;
import com.lms.entity.EmployeeEmergencyContact;
import com.lms.entity.EmployeeEmploymentDetails;
import com.lms.entity.EmployeePersonalDetails;
import com.lms.entity.LeaveRequest;
import com.lms.model.EmployeeDirectoryModel;
import com.lms.model.EmployeeRegistrationFormModel;
import com.lms.model.LeaveAdminLeaveModel;
import com.lms.repository.AttendanceRepository;
import com.lms.repository.EmployeeAddressRepository;
import com.lms.repository.EmployeeBankDetailsRepository;
import com.lms.repository.EmployeeCredentialsRepository;
import com.lms.repository.EmployeeEmergencyContactRepository;
import com.lms.repository.EmployeeEmploymentRepository;
import com.lms.repository.EmployeePersonalDetailsRepository;
import com.lms.repository.LeaveRequestRepository;

import jakarta.transaction.Transactional;
import jakarta.validation.Valid;

import org.springframework.data.domain.Pageable;

@Service
@Transactional
public class AdminServiceImpl implements AdminService {

	@Autowired
	private EmployeePersonalDetailsRepository employeePersonalDetailsRepository;
	@Autowired
	private EmployeeEmploymentRepository employeeEmploymentRepository;
	@Autowired
	private EmployeeAddressRepository employeeAddressRepository;
	@Autowired
	private EmployeeBankDetailsRepository employeeBankDetailsRepository;
	@Autowired
	private EmployeeEmergencyContactRepository employeeEmergencyContactRepository;
	@Autowired
	private EmployeeCredentialsRepository employeeCredentialsRepository;
	@Autowired
	private LeaveRequestRepository leaveRequestRepository;
	@Autowired
	private AttendanceRepository attendanceRepository;

	private String generateEmployeeId() {
		Pageable limitOne = PageRequest.of(0, 1);
		List<String> ids = employeePersonalDetailsRepository.findLastEmployeeId(limitOne);
		if (ids.isEmpty()) {
			return "EMP0001";
		}
		String lastId = ids.get(0); // EMP0042
		int number = Integer.parseInt(lastId.substring(3));
		number++;
		return String.format("EMP%04d", number);
	}
	
	private  String calculateDuration(LocalDateTime inTime,LocalDateTime outTime) {

		if (inTime == null || outTime == null) {
			return "00:00:00";
		}

		Duration duration = Duration.between(inTime, outTime);

		long seconds = duration.getSeconds();

		long hours = seconds / 3600;
		long minutes = (seconds % 3600) / 60;
		long secs = seconds % 60;

		return String.format("%dh:%dm:%ds", hours, minutes, secs);

}
	
//  ########## Public Methods Starts #############################
	

	@Override
	public List<EmployeePersonalDetails> listofAllEmployees() {
		List<EmployeePersonalDetails> list = employeePersonalDetailsRepository.findAll();
		return list;
	}

	@Override
	@Transactional
	public void saveEmployee(EmployeeRegistrationFormModel model) {
		try {

			String employeeId = this.generateEmployeeId();

			EmployeePersonalDetails employee = new EmployeePersonalDetails();
			employee.setEmployeeId(employeeId);
			employee.setFullName(model.getFullName());
			employee.setGender(model.getGender());
			employee.setDateOfBirth(model.getDateOfBirth());
			employee.setPersonalEmail(model.getPersonalEmail());
			employee.setPersonalMobile(model.getPersonalMobile());
			employee.setBloodGroup(model.getBloodGroup());
			employee.setMaritalStatus(model.getMaritalStatus());
			employee.setStatus("Active");
			employee.setCreatedBy(model.getCreatedBy());
			employee.setCreatedDate(LocalDateTime.now());
			employeePersonalDetailsRepository.save(employee);

			EmployeePersonalDetails emp1 = employeePersonalDetailsRepository.findById(employeeId)
					.orElseThrow(() -> new RuntimeException("Employee not found"));

			EmployeeEmploymentDetails employeeEmploymentDetails = new EmployeeEmploymentDetails();
			employeeEmploymentDetails.setDepartment(model.getDepartment());
			employeeEmploymentDetails.setDesignation(model.getDesignation());
			employeeEmploymentDetails.setManagerId(model.getManagerId());
			employeeEmploymentDetails.setDateOfJoining(model.getDateOfJoining());
			employeeEmploymentDetails.setEmploymentType(model.getEmploymentType());
			employeeEmploymentDetails.setWorkLocation(model.getWorkLocation());
			employeeEmploymentDetails.setEmployee(emp1);
			employeeEmploymentRepository.save(employeeEmploymentDetails);

			EmployeeAddress employeeAddress = new EmployeeAddress();
			employeeAddress.setAddressLine1(model.getAddressLine1());
			employeeAddress.setAddressLine2(model.getAddressLine2());
			employeeAddress.setCity(model.getCity());
			employeeAddress.setState(model.getState());
			employeeAddress.setPincode(model.getPincode());
			employeeAddress.setEmployee(emp1);
			employeeAddressRepository.save(employeeAddress);

			EmployeeBankDetails employeeBankDetails = new EmployeeBankDetails();
			employeeBankDetails.setBankName(model.getBankName());
			employeeBankDetails.setAccountNumber(model.getAccountNumber());
			employeeBankDetails.setIfscCode(model.getIfscCode());
			employeeBankDetails.setEmployee(emp1);
			employeeBankDetailsRepository.save(employeeBankDetails);

			EmployeeEmergencyContact employeeEmergencyContact = new EmployeeEmergencyContact();
			employeeEmergencyContact.setEmergencyName(model.getEmergencyName());
			employeeEmergencyContact.setEmergencyRelation(model.getEmergencyRelation());
			employeeEmergencyContact.setEmergencyMobile(model.getEmergencyMobile());
			employeeEmergencyContact.setEmployee(emp1);
			employeeEmergencyContactRepository.save(employeeEmergencyContact);

			EmployeeCredentials employeeCredentials = new EmployeeCredentials();
			employeeCredentials.setPassword(model.getPassword());
			employeeCredentials.setEmployee(emp1);
			employeeCredentialsRepository.save(employeeCredentials);

		} catch (Exception e) {
			System.err.println("Error saving employee: " + e.getMessage());
		}
	}

	@Override
	public void updateEmploymentDetails(EmployeeEmploymentDetailsDto dto) {

		EmployeePersonalDetails employee = employeePersonalDetailsRepository.findById(dto.getEmployeeId())
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		EmployeeEmploymentDetails entity = employeeEmploymentRepository.findById(employee.getEmployeeId())
				.orElse(new EmployeeEmploymentDetails());

		entity.setEmployee(employee); // IMPORTANT
		entity.setDepartment(dto.getDepartment());
		entity.setDesignation(dto.getDesignation());
		entity.setManagerId(dto.getManagerId());
		entity.setDateOfJoining(dto.getDateOfJoining());
		entity.setEmploymentType(dto.getEmploymentType());
		entity.setWorkLocation(dto.getWorkLocation());
		employeeEmploymentRepository.save(entity);
	}

	@Override
	public void updateAddressDetails(EmployeeAddressDto dto) {

		EmployeePersonalDetails employee = employeePersonalDetailsRepository.findById(dto.getEmployeeId())
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		EmployeeAddress entity = employeeAddressRepository.findById(employee.getEmployeeId())
				.orElse(new EmployeeAddress());

		entity.setEmployee(employee); // IMPORTANT
		entity.setAddressLine1(dto.getAddressLine1());
		entity.setAddressLine2(dto.getAddressLine2());
		entity.setState(dto.getState());
		entity.setCity(dto.getCity());
		entity.setPincode(dto.getPincode());
		employeeAddressRepository.save(entity);
	}

	@Override
	public void saveBankDetails(EmployeeBankDetailsDto bankDetailsDto) {

		EmployeePersonalDetails employee = employeePersonalDetailsRepository.findById(bankDetailsDto.getEmployeeId())
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		EmployeeBankDetails employeeBankDetails = employeeBankDetailsRepository.findById(employee.getEmployeeId())
				.orElse(new EmployeeBankDetails());

		employeeBankDetails.setEmployee(employee); // IMPORTANT
		employeeBankDetails.setBankName(bankDetailsDto.getBankName());
		employeeBankDetails.setAccountNumber(bankDetailsDto.getAccountNumber());
		employeeBankDetails.setIfscCode(bankDetailsDto.getIfscCode());
		employeeBankDetailsRepository.save(employeeBankDetails);
	}

	@Override
	public void updateEmergencyDetails(EmployeeEmergencyContactDto emergencyDto) {

		EmployeePersonalDetails employee = employeePersonalDetailsRepository.findById(emergencyDto.getEmployeeId())
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		EmployeeEmergencyContact emergencyContact = employeeEmergencyContactRepository
				.findById(employee.getEmployeeId()).orElse(new EmployeeEmergencyContact());

		emergencyContact.setEmployee(employee); // IMPORTANT
		emergencyContact.setEmergencyName(emergencyDto.getEmergencyName());
		emergencyContact.setEmergencyRelation(emergencyDto.getEmergencyRelation());
		emergencyContact.setEmergencyMobile(emergencyDto.getEmergencyMobile());
	}

	@Override
	@Transactional
	public void updateEmployeeCredentials(EmployeeCredentialsDto loginCredentialsDto) {

		EmployeePersonalDetails employee = employeePersonalDetailsRepository
				.findById(loginCredentialsDto.getEmployeeId())
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		EmployeeCredentials employeeLogin = employeeCredentialsRepository.findById(employee.getEmployeeId())
				.orElse(new EmployeeCredentials());

		employeeLogin.setEmployee(employee); // IMPORTANT
		employeeLogin.setPassword(loginCredentialsDto.getPassword());
		employeeCredentialsRepository.save(employeeLogin);
	}

	@Override
	public List<EmployeeDirectoryModel> getEmployeeDirectoryList() {

		List<EmployeeDirectoryModel> list = new ArrayList<EmployeeDirectoryModel>();

		List<EmployeePersonalDetails> empList = employeePersonalDetailsRepository.findAll();
		for (EmployeePersonalDetails e : empList) {
			EmployeeDirectoryModel mod = new EmployeeDirectoryModel();
			mod.setEmployeeId(e.getEmployeeId());
			mod.setFullName(e.getFullName());
			mod.setStatus(e.getStatus());

			Optional<EmployeeEmploymentDetails> opt = employeeEmploymentRepository.findById(e.getEmployeeId());
			if (opt.isPresent()) {
				EmployeeEmploymentDetails employement = opt.get();
				mod.setDepartment(employement.getDepartment());
				mod.setDesignation(employement.getDesignation());
			}
			list.add(mod);
		}

		return list;
	}

	@Override
	public List<LeaveRequest> getAllPendingLeaveByEmployee() {
		List<LeaveRequest> pendingLeaveList = leaveRequestRepository.findAll().stream()
				.filter(l -> "PENDING".equalsIgnoreCase(l.getStatus())).collect(Collectors.toList());
		return pendingLeaveList;
	}

	@Override
	public List<LeaveRequest> getAllLeavesMarkedByToday(LocalDate date) {

		List<LeaveRequest> employeeOnLeaveList = leaveRequestRepository.findLeavesByDate(date);
		return employeeOnLeaveList;
	}

	@Override
	public List<LeaveRequestDto> findApprovalQueueList() {

		List<LeaveRequest> entities = leaveRequestRepository.findAll().stream()
				.filter(l -> "PENDING".equalsIgnoreCase(l.getStatus())).collect(Collectors.toList());

		return entities.stream().map(this::toDto).collect(Collectors.toList());
	}

	private LeaveRequestDto toDto(LeaveRequest entity) {

		int totalDays = (int) ChronoUnit.DAYS.between(entity.getFromDate(), entity.getToDate()) + 1;

		LeaveRequestDto dto = new LeaveRequestDto();
		dto.setEmployeeId(entity.getEmployeeId());
		dto.setLeaveType(entity.getLeaveType());
		dto.setTotalDays(String.valueOf(totalDays));
		dto.setStatus(entity.getStatus());

		return dto;
	}

	@Override
	public List<LeaveAdminLeaveModel> getLeaveAdminLeaveList() {

		List<LeaveRequest> entities = leaveRequestRepository.findAll();
		List<LeaveAdminLeaveModel> list = entities.stream().map(this::leaveAdminLeaveModel).collect(Collectors.toList());
		return list;

	}

	private LeaveAdminLeaveModel leaveAdminLeaveModel(LeaveRequest entity) {

		int totalDays = (int) ChronoUnit.DAYS.between(entity.getFromDate(), entity.getToDate()) + 1;
		String employeeName = employeePersonalDetailsRepository.findById(entity.getEmployeeId()).get().getFullName();

		LeaveAdminLeaveModel model = new LeaveAdminLeaveModel();
		model.setLeaveId(entity.getLeaveId());
		model.setEmployeeId(entity.getEmployeeId());
		model.setEmployeeName(employeeName);
		model.setLeaveType(entity.getLeaveType());
		model.setFromDate(entity.getFromDate());
		model.setToDate(entity.getToDate());
		model.setTotalDays(String.valueOf(totalDays));
		model.setStatus(entity.getStatus());
		return model;
	}

	@Override
	public void approveleaveStatus(String leaveId) {
		LeaveRequest leave = leaveRequestRepository.findByLeaveId(leaveId);
		leave.setStatus("APPROVED");
		leaveRequestRepository.save(leave);
	}

	@Override
	public void rejectLeaveByAdmin(String leaveId) {

		LeaveRequest leave = leaveRequestRepository.findByLeaveId(leaveId);
		leave.setStatus("REJECTED");
		leaveRequestRepository.save(leave);

	}

	@Override
	public void deleteEmployeeFromDirectory(String employeeId) {

		Optional<EmployeeCredentials> optCred = employeeCredentialsRepository.findById(employeeId);
		if (optCred.isPresent())
			employeeCredentialsRepository.deleteById(employeeId);

		Optional<EmployeeEmergencyContact> optContact = employeeEmergencyContactRepository.findById(employeeId);
		if (optContact.isPresent())
			employeeEmergencyContactRepository.deleteById(employeeId);

		Optional<EmployeeBankDetails> optBank = employeeBankDetailsRepository.findById(employeeId);
		if (optBank.isPresent())
			employeeBankDetailsRepository.deleteById(employeeId);

		Optional<EmployeeAddress> optAdd = employeeAddressRepository.findById(employeeId);
		if (optAdd.isPresent())
			employeeAddressRepository.deleteById(employeeId);

		Optional<EmployeeEmploymentDetails> optEmpMnt = employeeEmploymentRepository.findById(employeeId);
		if (optEmpMnt.isPresent())
			employeeEmploymentRepository.deleteById(employeeId);

		employeePersonalDetailsRepository.deleteById(employeeId);
		
		// If Employee is deleted then associated leave must be deleted as well
		List<LeaveRequest> leaveRequests  = leaveRequestRepository.findByEmployeeIdOrderByAppliedDateDesc(employeeId);
		 if (leaveRequests != null && !leaveRequests.isEmpty()) 
	            leaveRequestRepository.deleteAll(leaveRequests);
		 
		// If Employee is deleted then associated attendance must be deleted as well
			List<AttendanceEntity> attendanceList  = attendanceRepository.findByEmployeeId(employeeId);
			 if (attendanceList != null && !attendanceList.isEmpty()) 
				 attendanceRepository.deleteAll(attendanceList);
	}

	@Override
	public void updatePersonalDetails(@Valid EmployeePersonalDetailsDto dto) {

		EmployeePersonalDetails entity = employeePersonalDetailsRepository.findById(dto.getEmployeeId())
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		entity.setFullName(dto.getFullName());
		entity.setGender(dto.getGender());
		entity.setDateOfBirth(dto.getDateOfBirth());
		entity.setPersonalEmail(dto.getPersonalEmail());
		entity.setPersonalMobile(dto.getPersonalMobile());
		entity.setBloodGroup(dto.getBloodGroup());
		entity.setMaritalStatus(dto.getMaritalStatus());
		entity.setCreatedBy(dto.getCreatedBy());
		entity.setCreatedDate(LocalDateTime.now());
		employeePersonalDetailsRepository.save(entity);

	}

	@Override
	public EmployeeRegistrationFormModel editEmployeeProfile(String employeeId) {
		
		if(employeeId == null)
			return null;

		Optional<EmployeePersonalDetails> perOpt = employeePersonalDetailsRepository.findById(employeeId);

		if (!perOpt.isPresent()) {
			return null; // signal "not found"
		}

		EmployeeRegistrationFormModel empDetails = new EmployeeRegistrationFormModel();

		BeanUtils.copyProperties(perOpt.get(), empDetails);
		employeeEmploymentRepository.findById(employeeId).ifPresent(e -> BeanUtils.copyProperties(e, empDetails));
		employeeAddressRepository.findById(employeeId).ifPresent(a -> BeanUtils.copyProperties(a, empDetails));
		employeeBankDetailsRepository.findById(employeeId).ifPresent(b -> BeanUtils.copyProperties(b, empDetails));
		employeeEmergencyContactRepository.findById(employeeId).ifPresent(e -> BeanUtils.copyProperties(e, empDetails));
		employeeCredentialsRepository.findById(employeeId).ifPresent(c -> BeanUtils.copyProperties(c, empDetails));
		
		return empDetails;

	}

	@Override
	public LeaveRequestDto getLeaveById(String leaveId) {
		
		Optional<LeaveRequest> optLev = leaveRequestRepository.findById(leaveId);
		
		if (!optLev.isPresent()) {
			return null; 
		}
		
		LeaveRequest leave = optLev.get();
		
		LeaveRequestDto dto = new LeaveRequestDto();
		int totalDays = (int) ChronoUnit.DAYS.between(leave.getFromDate(), leave.getToDate()) + 1;
		dto.setTotalDays(String.valueOf(totalDays));
		BeanUtils.copyProperties(optLev.get(), dto);
		
		return dto;
	}

	@Override
	public List<EmployeeDirectoryModel> searchEmployees(String keyword, String department, String status) {
		
		List<EmployeeDirectoryModel> list = new ArrayList<EmployeeDirectoryModel>();
		
		List<EmployeePersonalDetails> empList = employeePersonalDetailsRepository.search(keyword, department, status);
		for (EmployeePersonalDetails e : empList) {
			EmployeeDirectoryModel mod = new EmployeeDirectoryModel();
			mod.setEmployeeId(e.getEmployeeId());
			mod.setFullName(e.getFullName());
			mod.setStatus(e.getStatus());

			Optional<EmployeeEmploymentDetails> opt = employeeEmploymentRepository.findById(e.getEmployeeId());
			if (opt.isPresent()) {
				EmployeeEmploymentDetails employement = opt.get();
				mod.setDepartment(employement.getDepartment());
				mod.setDesignation(employement.getDesignation());
			}
			list.add(mod);
		}
		
		return list;
	}

	@Override
	public List<LeaveAdminLeaveModel> searchLeaves(String keyword, String leaveType, String status) {
		
		List<LeaveRequest> entities = leaveRequestRepository.search(keyword, leaveType, status);
		List<LeaveAdminLeaveModel> list = entities.stream().map(this::leaveAdminLeaveModel).collect(Collectors.toList());
		return list;
	}

	@Override
	public List<AttendanceDto> getAttendanceByEmployeeId(String employeeId) {
		
		List<AttendanceDto> list = new ArrayList<AttendanceDto>();
		List<AttendanceEntity> entitylist = attendanceRepository.findByEmployeeId(employeeId);
		for(AttendanceEntity entity : entitylist)
		{
			AttendanceDto dto = new AttendanceDto();
			dto.setEmployeeId(entity.getEmployeeId());
			dto.setAttendanceDate(entity.getAttendanceDate());
			dto.setInTime(entity.getInTime() != null? entity.getInTime().toLocalTime():LocalTime.MIDNIGHT);
			dto.setOutTime(entity.getOutTime() != null? entity.getOutTime().toLocalTime():LocalTime.MIDNIGHT);
			dto.setDuration(calculateDuration(entity.getInTime(),entity.getOutTime()));
			
			list.add(dto);
			
		}
		return list;
	}
	
	
	
	
}
