package com.lms.service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Optional;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.lms.dto.EmployeeAddressDto;
import com.lms.dto.EmployeeEmergencyContactDto;
import com.lms.dto.EmployeeEmploymentDetailsDto;
import com.lms.dto.EmployeePersonalDetailsDto;
import com.lms.entity.AttendanceEntity;
import com.lms.entity.EmployeeAddress;
import com.lms.entity.EmployeeBankDetails;
import com.lms.entity.EmployeeEmergencyContact;
import com.lms.entity.EmployeeEmploymentDetails;
import com.lms.entity.EmployeePersonalDetails;
import com.lms.model.EmployeeProfileModel;
import com.lms.model.EmployeeRegistrationFormModel;
import com.lms.repository.AttendanceRepository;
import com.lms.repository.EmployeeAddressRepository;
import com.lms.repository.EmployeeBankDetailsRepository;
import com.lms.repository.EmployeeCredentialsRepository;
import com.lms.repository.EmployeeEmergencyContactRepository;
import com.lms.repository.EmployeeEmploymentRepository;
import com.lms.repository.EmployeePersonalDetailsRepository;
import jakarta.transaction.Transactional;
import jakarta.validation.Valid;


@Service
@Transactional
public class EmployeeServiceImpl implements EmployeeService {
	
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
	private AttendanceRepository attendanceRepository;
	
	
	
	@Override
	public Optional<EmployeePersonalDetails> findById(String employeeId) {
		return employeePersonalDetailsRepository.findById(employeeId);

	}



	@Override
	public EmployeeProfileModel getEmployeeProfile(String employeeId) {
		
		EmployeeProfileModel employeeProfileModel = new EmployeeProfileModel();
		
		Optional<EmployeePersonalDetails> optPD = employeePersonalDetailsRepository.findById(employeeId);
		if (optPD.isPresent()) 
		{
		    EmployeePersonalDetails empP = optPD.get();
		    BeanUtils.copyProperties(empP, employeeProfileModel);  
		} 
	
		
		Optional<EmployeeEmploymentDetails> optED = employeeEmploymentRepository.findById(employeeId);
		if (optED.isPresent()) 
		{
			EmployeeEmploymentDetails empEn = optED.get();
			BeanUtils.copyProperties(empEn, employeeProfileModel); 
		} 
		
		
		Optional<EmployeeAddress> optAdd = employeeAddressRepository.findById(employeeId);
		if (optAdd.isPresent()) 
		{
			EmployeeAddress empAd  = optAdd.get();
			BeanUtils.copyProperties(empAd, employeeProfileModel);
		} 
	

		Optional<EmployeeBankDetails> optbank = employeeBankDetailsRepository.findById(employeeId);
		if (optbank.isPresent()) 
		{
			EmployeeBankDetails empBnk = optbank.get();
			BeanUtils.copyProperties(empBnk, employeeProfileModel);
		} 
		
		
		return employeeProfileModel;
	}



	@Override
	public EmployeeRegistrationFormModel editEmployeeProfile(String employeeId) {
		
		EmployeeRegistrationFormModel empDetails = new EmployeeRegistrationFormModel();

		employeePersonalDetailsRepository.findById(employeeId).ifPresent(emp -> BeanUtils.copyProperties(emp, empDetails));
		employeeEmploymentRepository.findById(employeeId).ifPresent(e -> BeanUtils.copyProperties(e, empDetails));
		employeeAddressRepository.findById(employeeId).ifPresent(a -> BeanUtils.copyProperties(a, empDetails));
		employeeBankDetailsRepository.findById(employeeId).ifPresent(b -> BeanUtils.copyProperties(b, empDetails));
		employeeEmergencyContactRepository.findById(employeeId).ifPresent(e -> BeanUtils.copyProperties(e, empDetails));
		
		return empDetails;
	}



	@Override
	public void updatePersonalDetails(EmployeePersonalDetailsDto dto) {
		
		EmployeePersonalDetails entity = employeePersonalDetailsRepository.findById(dto.getEmployeeId())
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		entity.setBloodGroup(dto.getBloodGroup());
		entity.setMaritalStatus(dto.getMaritalStatus());
		employeePersonalDetailsRepository.save(entity);
		
	}



	@Override
	public void updateEmploymentDetails(EmployeeEmploymentDetailsDto dto) {
		
		EmployeePersonalDetails employee = employeePersonalDetailsRepository.findById(dto.getEmployeeId())
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		EmployeeEmploymentDetails entity = employeeEmploymentRepository.findById(employee.getEmployeeId())
				.orElse(new EmployeeEmploymentDetails());

		
		entity.setEmployee(employee); // IMPORTANT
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
	public void updateEmergencyDetails(EmployeeEmergencyContactDto dto) {
		
		EmployeePersonalDetails employee = employeePersonalDetailsRepository.findById(dto.getEmployeeId())
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		EmployeeEmergencyContact emergencyContact = employeeEmergencyContactRepository
				.findById(employee.getEmployeeId()).orElse(new EmployeeEmergencyContact());

		emergencyContact.setEmployee(employee); // IMPORTANT
		emergencyContact.setEmergencyName(dto.getEmergencyName());
		emergencyContact.setEmergencyRelation(dto.getEmergencyRelation());
		emergencyContact.setEmergencyMobile(dto.getEmergencyMobile());
		
	}



	@Override
	public int markInTime(String employeeId) {
		
		LocalDate today = LocalDate.now();
	    LocalDateTime now = LocalDateTime.now();
		
		Optional<AttendanceEntity> opt = attendanceRepository.findByEmployeeIdAndAttendanceDate(employeeId, today);
		 AttendanceEntity entity;

		    if (opt.isPresent())
		    {
		        return 1;
		    } 
		    
		    else 
		    {
		        // Create new attendance record for today
		        entity = new AttendanceEntity();
		        entity.setEmployeeId(employeeId);
		        entity.setAttendanceDate(today);
			    entity.setInTime(now);
			    entity.setOutTime(null);
		    }

		    attendanceRepository.save(entity);
		    
		    return 0;
		
	}



	@Override
	public int markOutTime(String employeeId) {
		
		LocalDate today = LocalDate.now();
	    LocalDateTime now = LocalDateTime.now();

	    AttendanceEntity entity = attendanceRepository.findByEmployeeIdAndAttendanceDate(employeeId, today)
	            .orElseThrow(() -> new IllegalStateException("IN time not marked yet"));

	    if (entity.getOutTime() != null) {
	        return 1;
	    }

	    entity.setOutTime(now);

	    attendanceRepository.save(entity);
	    return 0;
		
	}



	@Override
	public boolean checkInTime(String employeeId) {
		
		LocalDate today = LocalDate.now();

	    Optional<AttendanceEntity> opt = attendanceRepository.findByEmployeeIdAndAttendanceDate(employeeId, today);

		    if (opt.isPresent())
		    {
		    	AttendanceEntity  entity = opt.get();
		        if ( entity.getInTime()!=null && entity.getOutTime()==null )
		        {
		            return true;
		        }
		        else
		        {
		        	return false;
		        }
		    }
		    
		    return false;
	}
	
}
