package com.lms.controller;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.OffsetDateTime;
import java.time.ZoneId;
import java.util.List;
import java.util.stream.Collectors;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.lms.dto.EmployeeAddressDto;
import com.lms.dto.EmployeeBankDetailsDto;
import com.lms.dto.EmployeeCredentialsDto;
import com.lms.dto.EmployeeEmergencyContactDto;
import com.lms.dto.EmployeeEmploymentDetailsDto;
import com.lms.dto.EmployeePersonalDetailsDto;
import com.lms.dto.LeaveRequestDto;
import com.lms.entity.LeaveRequest;
import com.lms.model.EmployeeProfileModel;
import com.lms.model.EmployeeRegistrationFormModel;
import com.lms.service.EmployeeService;
import com.lms.service.LeaveService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;


@Controller
@RequestMapping("/employee")
public class EmployeeController {
	
	@Autowired
	private EmployeeService employeeService;
	
	@Autowired
	private LeaveService leaveService;

	
	@GetMapping("/dashboard")
	public String dashboard(Model model,HttpSession session) {
		
		String employeeId = (String)session.getAttribute("employeeId");
		if(employeeId == null)
			return "redirect:/login";
		
		List<LeaveRequest> list = leaveService.getAllLeaveByEmployee(employeeId);
		
		List<LeaveRequest> pendingLeavelist = list.stream()
		        .filter(l -> "PENDING".equalsIgnoreCase(l.getStatus()))
		        .collect(Collectors.toList());
		
		List<LeaveRequest> approvedLeavelist = list.stream()
		        .filter(l -> "APPROVED".equalsIgnoreCase(l.getStatus()))
		        .collect(Collectors.toList());
		
		List<LeaveRequest> rejectedLeaveslist =  list.stream()
		        .filter(l -> "REJECTED".equalsIgnoreCase(l.getStatus()))
		        .collect(Collectors.toList());
		
		model.addAttribute("totalLeaves",list.size());
		model.addAttribute("pendingLeaves",pendingLeavelist.size());
		model.addAttribute("approvedLeaves",approvedLeavelist.size());
		model.addAttribute("rejectedLeaves",rejectedLeaveslist.size());
		
		return "employee/employee-dashboard";
	}
	
	
	@GetMapping("/profile")
	public String viewProfile(Model model ,HttpSession session) {
		
		String employeeId = (String)session.getAttribute("employeeId");
		if(employeeId == null)
			return "redirect:/login";
		
		EmployeeProfileModel employeeProfileModel = employeeService.getEmployeeProfile(employeeId);
		model.addAttribute("employee",  employeeProfileModel);
		return "employee/employee-profile";
	}
	
	
	@GetMapping("/leave/apply")
	public String applyLeaveForm(Model model ,HttpSession session) {
		
		String employeeId = (String)session.getAttribute("employeeId");
		if(employeeId == null)
			return "redirect:/login";
		
	     LeaveRequestDto leaveRequest = new LeaveRequestDto();
	     leaveRequest.setEmployeeId(employeeId);
	     model.addAttribute("leaveRequest", leaveRequest);
	    return "employee/employee-leave";
	}
	
	
	@PostMapping("/leave/save")
	public String saveLeave(@ModelAttribute("leaveRequest") LeaveRequestDto leaveRequestDto,
															HttpSession session) {
		
		String employeeId = (String)session.getAttribute("employeeId");
		if(employeeId == null)
			return "redirect:/login";
		
		leaveRequestDto.setEmployeeId(employeeId);
	    boolean sts = leaveService.saveLeaveRequest(leaveRequestDto);
	    
	    if(!sts)
	    	return "employee/employee-leave";
	    
	    
	    return "redirect:/employee/leave/history";
	}
	
	
	@GetMapping("/leave/history")
	public String leaveHistory(Model model, HttpSession session) {
		
	   String employeeId = (String) session.getAttribute("employeeId");
	   if(employeeId == null)
			return "redirect:/login";
	   
	   List<LeaveRequestDto> leaveList = leaveService.findByEmployeeId(employeeId);
	   model.addAttribute("leaveList", leaveList);
	   return "employee/employee-leave-history";
	}
	
	
	@GetMapping("/profile/edit")
	public String updateEmployeeForm( Model model,RedirectAttributes redirectAttributes,HttpSession session) {
		
		String employeeId = (String)session.getAttribute("employeeId");
		if(employeeId == null)
			return "redirect:/login";
		
		EmployeeRegistrationFormModel emp = employeeService.editEmployeeProfile(employeeId);
		
		EmployeePersonalDetailsDto personal = new EmployeePersonalDetailsDto();
		EmployeeEmploymentDetailsDto employment = new EmployeeEmploymentDetailsDto();
		EmployeeAddressDto address = new EmployeeAddressDto();
		EmployeeBankDetailsDto bank = new EmployeeBankDetailsDto();
		EmployeeEmergencyContactDto emergency = new EmployeeEmergencyContactDto();
		
		 BeanUtils.copyProperties(emp, personal); 
		 BeanUtils.copyProperties(emp, employment); 
		 BeanUtils.copyProperties(emp, address); 
		 BeanUtils.copyProperties(emp, bank); 
		 BeanUtils.copyProperties(emp, emergency); 
		 
		 model.addAttribute("personal", personal);
		 model.addAttribute("employment", employment);
		 model.addAttribute("address", address);
		 model.addAttribute("bank", bank);
		 model.addAttribute("emergency", emergency);
		 
		 return "employee/employee-updation"; 
	}
	
	
	@PostMapping("/save-personal")
	public String updatePersonalDetails(
	        							@Valid @ModelAttribute("personal") EmployeePersonalDetailsDto dto,
	        							BindingResult result,
	        							HttpSession session,
	        							Model model,
	        							RedirectAttributes redirectAttributes) {
		
		String employeeId = (String)session.getAttribute("employeeId");
		if(employeeId == null)
			return "redirect:/login";

	    if (result.hasErrors()) {
	    	
	    	 EmployeeRegistrationFormModel emp = employeeService.editEmployeeProfile(employeeId);
			
			 EmployeeEmploymentDetailsDto employment = new EmployeeEmploymentDetailsDto();
			 EmployeeAddressDto address = new EmployeeAddressDto();
			 EmployeeBankDetailsDto bank = new EmployeeBankDetailsDto();
			 EmployeeEmergencyContactDto emergency = new EmployeeEmergencyContactDto();
			
			 BeanUtils.copyProperties(emp, employment); 
			 BeanUtils.copyProperties(emp, address); 
			 BeanUtils.copyProperties(emp, bank); 
			 BeanUtils.copyProperties(emp, emergency); 

	        model.addAttribute("employment", employment);
	        model.addAttribute("address", address);
	        model.addAttribute("bank", bank);
	        model.addAttribute("emergency", emergency);
	        return "employee/employee-updation";
	    }


	    dto.setEmployeeId(employeeId);
	    employeeService.updatePersonalDetails(dto);

	    redirectAttributes.addFlashAttribute("successMessage", "Personal details updated successfully");
	    return "redirect:/employee/profile/edit";
	}
	
	
	@PostMapping("/save-employment")
	public String updateEmploymentDetails(@Valid @ModelAttribute("employment") EmployeeEmploymentDetailsDto dto,
														BindingResult result,
														HttpSession session,
														Model model,
														RedirectAttributes redirectAttributes) {
		
		String employeeId = (String)session.getAttribute("employeeId");
		if(employeeId == null)
			return "redirect:/login";
		
		if (result.hasErrors()) {
			
			EmployeeRegistrationFormModel emp = employeeService.editEmployeeProfile(employeeId);
			
			EmployeePersonalDetailsDto personal = new EmployeePersonalDetailsDto();
			EmployeeAddressDto address = new EmployeeAddressDto();
			EmployeeBankDetailsDto bank = new EmployeeBankDetailsDto();
			EmployeeEmergencyContactDto emergency = new EmployeeEmergencyContactDto();
			
			 BeanUtils.copyProperties(emp, personal); 
			 BeanUtils.copyProperties(emp, address); 
			 BeanUtils.copyProperties(emp, bank); 
			 BeanUtils.copyProperties(emp, emergency); 
			
			model.addAttribute("personal", personal);
			model.addAttribute("address", address);
			model.addAttribute("bank", bank);
			model.addAttribute("emergency", emergency);
			
			return "employee/employee-updation"; 
	    }
		
		
		dto.setEmployeeId(employeeId);
		employeeService.updateEmploymentDetails(dto);
		
		redirectAttributes.addFlashAttribute("successMessage", "Employment details saved successfully");
		return "redirect:/employee/profile/edit";
	}
	
	
	@PostMapping("/save-address")
	public String updateAddressDetails(@Valid @ModelAttribute("address") EmployeeAddressDto dto,
																BindingResult result,
																HttpSession session,
																Model model,
																RedirectAttributes redirectAttributes) {
		
		String employeeId = (String)session.getAttribute("employeeId");
		
		if(employeeId == null)
			return "redirect:/login";
		
		if (result.hasErrors()) {
			
			EmployeeRegistrationFormModel emp = employeeService.editEmployeeProfile(employeeId);
			
			EmployeePersonalDetailsDto personal = new EmployeePersonalDetailsDto();
			EmployeeEmploymentDetailsDto employment = new EmployeeEmploymentDetailsDto();
			EmployeeBankDetailsDto bank = new EmployeeBankDetailsDto();
			EmployeeEmergencyContactDto emergency = new EmployeeEmergencyContactDto();
			
			 BeanUtils.copyProperties(emp, personal); 
			 BeanUtils.copyProperties(emp, employment);  
			 BeanUtils.copyProperties(emp, bank); 
			 BeanUtils.copyProperties(emp, emergency); 
			
			model.addAttribute("personal", personal);
			model.addAttribute("employment", employment);
			model.addAttribute("bank", bank);
			model.addAttribute("emergency", emergency);
			
			return "employee/employee-updation"; 
	    }
		
		dto.setEmployeeId(employeeId);
		employeeService.updateAddressDetails(dto);
		
		redirectAttributes.addFlashAttribute("successMessage", "Address details saved successfully");
		return "redirect:/employee/profile/edit";
	}
	
	
	@PostMapping("/save-emergency")
	public String updateEmergencyDetails(@Valid @ModelAttribute("emergency") EmployeeEmergencyContactDto dto,
																					BindingResult result,
																					HttpSession session,
																					Model model,
																					RedirectAttributes redirectAttributes) {
		     String employeeId = (String)session.getAttribute("employeeId");
			   if(employeeId == null)
					return "redirect:/login";
		     
		if (result.hasErrors()) {
			
			EmployeeRegistrationFormModel emp = employeeService.editEmployeeProfile(employeeId);
			
			EmployeePersonalDetailsDto personal = new EmployeePersonalDetailsDto();
			EmployeeEmploymentDetailsDto employment = new EmployeeEmploymentDetailsDto();
			EmployeeAddressDto address = new EmployeeAddressDto();
			EmployeeBankDetailsDto bank = new EmployeeBankDetailsDto();
			
			 BeanUtils.copyProperties(emp, personal); 
			 BeanUtils.copyProperties(emp, employment); 
			 BeanUtils.copyProperties(emp, address); 
			 BeanUtils.copyProperties(emp, bank); 
			
			model.addAttribute("personal", personal);
			model.addAttribute("employment", employment);
			model.addAttribute("address", address);
			model.addAttribute("bank", bank);
			
			return "employee/employee-updation"; 
		}
		
			dto.setEmployeeId(employeeId);
			employeeService.updateEmergencyDetails(dto);
		
		redirectAttributes.addFlashAttribute("successMessage", "Emergency details saved successfully");
		return "redirect:/employee/profile/edit";
	}
	
	
	 @GetMapping("/mark")
	 public String loadMarkAttendancePage(Model model, HttpSession session) {

		 String employeeId = (String)session.getAttribute("employeeId");
		   if(employeeId == null)
				return "redirect:/login";
		   
		   boolean sts = employeeService.checkInTime(employeeId);
		   
		   if(sts)
	    	 {
	    		 model.addAttribute("inMarked", true);
	    		 model.addAttribute("outMarked", false);
	    	 }

	     return "employee/mark-attendance"; 
	      
	  }
	 
	 
	 @PostMapping("/mark")
	 public String markAttendance(@RequestParam("action") String action,
			 						@RequestParam("attendanceDate") String attendanceDate,
			 						HttpSession session,Model model) {
		 
		    LocalDateTime serverDateTime = LocalDateTime.now(ZoneId.of("Asia/Kolkata"));

		    OffsetDateTime clientOffsetDT = OffsetDateTime.parse(attendanceDate);
		    LocalDateTime clientDateTime = clientOffsetDT.atZoneSameInstant(ZoneId.of("Asia/Kolkata")).toLocalDateTime();
		    long diffMinutes = Math.abs(Duration.between(serverDateTime, clientDateTime).toMinutes());		    
		    
		    if (diffMinutes > 5) {
		        model.addAttribute("message","System time mismatch detected. Please correct your system time.");
		        model.addAttribute("msgType", "danger");

		        return "employee/mark-attendance"; // show popup message
		    }
		    
		 String employeeId = (String)session.getAttribute("employeeId");
	     if ("IN".equals(action)) {
	    	 
	    	 int sts = employeeService.markInTime(employeeId);
	    	 
	    	 if(sts == 0)// First time attendance
	    	 {
	    		 
	    		 model.addAttribute("message", "Attendance marked successfully");
	    		 model.addAttribute("msgType", "success");
	    		 
	    		 model.addAttribute("inMarked", true);
	    		 model.addAttribute("outMarked", false);
	    	 }
	    	 else
	    	 {
	    		 model.addAttribute("message", "Todays attendance completed");
	    		 model.addAttribute("msgType", "success");
	    		 
	    		 model.addAttribute("inMarked", true);
	    		 model.addAttribute("outMarked", true);
	    	 }
	     }

	     if ("OUT".equals(action)) {
	    	 
	    	 int  sts  = employeeService.markOutTime(employeeId);
	    	 
	    	 if(sts == 0)//first time
	    	 {
	    		 model.addAttribute("message", "Out time marked successfully");
	    		 model.addAttribute("msgType", "success");
	    		 
	    		 model.addAttribute("inMarked", true);
	    		 model.addAttribute("outMarked", true);
	    	 }
	    	 else 
	    	 {
	    		 model.addAttribute("message","OUT time already marked for today.");
	    		 model.addAttribute("msgType", "danger");
	    		 
	    		 model.addAttribute("inMarked", true);
	    		 model.addAttribute("outMarked", true);
	    		 
	    	 }
	     }
		 
	     return "employee/mark-attendance";
	 }

	
}