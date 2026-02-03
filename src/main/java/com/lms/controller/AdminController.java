package com.lms.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.lms.dto.AttendanceDto;
import com.lms.dto.AttendanceExceptionsDto;
import com.lms.dto.DepartmentWiseHeadcount;
import com.lms.dto.EmployeeAddressDto;
import com.lms.dto.EmployeeBankDetailsDto;
import com.lms.dto.EmployeeCredentialsDto;
import com.lms.dto.EmployeeEmergencyContactDto;
import com.lms.dto.EmployeeEmploymentDetailsDto;
import com.lms.dto.EmployeePersonalDetailsDto;
import com.lms.dto.HrReportBarDto;
import com.lms.dto.LeaveRequestDto;
import com.lms.dto.LeaveWiseCount;
import com.lms.entity.AttendanceEntity;
import com.lms.entity.EmployeePersonalDetails;
import com.lms.entity.LeaveRequest;
import com.lms.model.EmployeeDirectoryModel;
import com.lms.model.EmployeeProfileModel;
import com.lms.model.EmployeeRegistrationFormModel;
import com.lms.model.LeaveAdminLeaveModel;
import com.lms.service.AdminService;
import com.lms.service.EmployeeService;
import com.lms.service.HrReportService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
@RequestMapping("/admin")
public class AdminController {

	@Autowired
	private AdminService adminService; 
	
	@Autowired
	private EmployeeService employeeService;
	
	@Autowired
	private HrReportService hrReportService;



	@GetMapping("/dashboard")
	public String adminDashboard(Model model,HttpSession session) {
		
		String employeeId = (String)session.getAttribute("employeeId");
		if(employeeId == null)
			return "redirect:/login";
		
		List<EmployeePersonalDetails> empList = adminService.listofAllEmployees();
		List<LeaveRequest> pendingLeaveList = adminService.getAllPendingLeaveByEmployee();
		List<LeaveRequest> employeeOnLeaveList = adminService.getAllLeavesMarkedByToday(LocalDate.now());
		List<LeaveRequestDto> approvalQueueList = adminService.findApprovalQueueList();
		
		model.addAttribute("listOfEmployees", empList.size());
		model.addAttribute("pendingLeaveList", pendingLeaveList.size());
		model.addAttribute("employeeOnLeaveList", employeeOnLeaveList.size());
		model.addAttribute("approvalQueueList", approvalQueueList);
		return "admin/admin-dashboard";
	}
	
	
	@GetMapping("/employee/new")
	public String showNewEmployeeForm(Model model,HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");
		if(loginId == null)
			return "redirect:/login";

		model.addAttribute("employeeForm", new EmployeeRegistrationFormModel());
		return "admin/employee-registration"; 
	}
	
	
	@PostMapping("/employee/save")
	public String saveEmployee( @Valid @ModelAttribute("employeeForm") EmployeeRegistrationFormModel regModel,
			  														BindingResult result,
			  														HttpSession session,
			  														Model model,
			  														RedirectAttributes redirectAttributes) {

		    if (result.hasErrors()) {
				return "admin/employee-registration";  
		    }

		    regModel.setCreatedBy((String) session.getAttribute("loggedInName"));
		    adminService.saveEmployee(regModel);
		    redirectAttributes.addFlashAttribute("successMessage", "Employee created successfully");

		    return "redirect:/admin/employee/new";
	}
	
	
	@GetMapping("/employee/update")
	public String updateEmployeeForm( Model model,@RequestParam(required = false, name="employeeId") String employeeId,
													RedirectAttributes redirectAttributes,
													HttpSession session) {
		
		
		String loginId = (String)session.getAttribute("employeeId");// session login id, not same @RequestParam("employeeId")
		if(loginId == null )
			return "redirect:/login";
		
		EmployeeRegistrationFormModel empDetails = adminService.editEmployeeProfile(employeeId);
		
		if (empDetails == null) {
			redirectAttributes.addFlashAttribute("errorMessage","No employee found with ID : " + employeeId);
	        return "redirect:/admin/dashboard";
	    }
		
		
		EmployeePersonalDetailsDto personal = new EmployeePersonalDetailsDto();
		EmployeeEmploymentDetailsDto employment = new EmployeeEmploymentDetailsDto();
		EmployeeAddressDto address = new EmployeeAddressDto();
		EmployeeBankDetailsDto bank = new EmployeeBankDetailsDto();
		EmployeeEmergencyContactDto emergency = new EmployeeEmergencyContactDto();
		EmployeeCredentialsDto employeeCredential = new EmployeeCredentialsDto();
		
		 BeanUtils.copyProperties(empDetails, personal); 
		 BeanUtils.copyProperties(empDetails, employment); 
		 BeanUtils.copyProperties(empDetails, address); 
		 BeanUtils.copyProperties(empDetails, bank); 
		 BeanUtils.copyProperties(empDetails, emergency); 
		 BeanUtils.copyProperties(empDetails, employeeCredential); 
		 
		 model.addAttribute("personal", personal);
		 model.addAttribute("employment", employment);
		 model.addAttribute("address", address);
		 model.addAttribute("bank", bank);
		 model.addAttribute("emergency", emergency);
		 model.addAttribute("employeeCredential",employeeCredential);
		
		 model.addAttribute("employeeId", employeeId); // REQUIRED: carry employeeId 
		 return "admin/employee-updation"; 
	}
	
	
	
	@PostMapping("/employee/save-personal")
	public String updatePersonalDetails(
	        @Valid @ModelAttribute("personal") EmployeePersonalDetailsDto dto,
	        BindingResult result,
	        @RequestParam("employeeId") String employeeId,
	        HttpSession session,
	        Model model,
	        RedirectAttributes redirectAttributes) {

	    if (result.hasErrors()) {

	        // Re-populate other tabs
	        model.addAttribute("employment", new EmployeeEmploymentDetailsDto());
	        model.addAttribute("address", new EmployeeAddressDto());
	        model.addAttribute("bank", new EmployeeBankDetailsDto());
	        model.addAttribute("emergency", new EmployeeEmergencyContactDto());
	        model.addAttribute("employeeCredential", new EmployeeCredentialsDto());
	        model.addAttribute("employeeId", employeeId);
	        return "admin/employee-updation";
	    }


	    dto.setEmployeeId(employeeId);
	    dto.setCreatedBy((String) session.getAttribute("loggedInName"));
	    adminService.updatePersonalDetails(dto);

	    redirectAttributes.addFlashAttribute("successMessage", "Personal details updated successfully");
	    return "redirect:/admin/employee/update?employeeId=" + employeeId;
	}

	
	
	@PostMapping("/employee/save-employment")
	public String updateEmploymentDetails(@Valid @ModelAttribute("employment") EmployeeEmploymentDetailsDto dto,
														BindingResult result,
														@RequestParam("employeeId") String employeeId,
														HttpSession session,
														Model model,
														RedirectAttributes redirectAttributes) {
		
		if (result.hasErrors()) {
			
			model.addAttribute("personal", new EmployeePersonalDetailsDto());
			model.addAttribute("address", new EmployeeAddressDto());
			model.addAttribute("bank", new EmployeeBankDetailsDto());
			model.addAttribute("emergency", new EmployeeEmergencyContactDto());
			model.addAttribute("employeeCredential", new EmployeeCredentialsDto());
			model.addAttribute("employeeId", employeeId);
			return "admin/employee-updation"; 
	    }
		
		
		dto.setEmployeeId(employeeId);
		adminService.updateEmploymentDetails(dto);
		
		redirectAttributes.addFlashAttribute("successMessage", "Employment details saved successfully");
		 return "redirect:/admin/employee/update?employeeId=" + employeeId;
	}
	
	
	
	@PostMapping("/employee/save-address")
	public String updateAddressDetails(@Valid @ModelAttribute("address") EmployeeAddressDto dto,
																BindingResult result,
																@RequestParam("employeeId") String employeeId,
																HttpSession session,
																Model model,
																RedirectAttributes redirectAttributes) {
		
		if (result.hasErrors()) {
			
			model.addAttribute("personal", new EmployeePersonalDetailsDto());
			model.addAttribute("employment", new EmployeeEmploymentDetailsDto());
			model.addAttribute("bank", new EmployeeBankDetailsDto());
			model.addAttribute("emergency", new EmployeeEmergencyContactDto());
			model.addAttribute("employeeCredential", new EmployeeCredentialsDto());
			model.addAttribute("employeeId", employeeId);
			return "admin/employee-updation"; 
	    }
		
		dto.setEmployeeId(employeeId);
		adminService.updateAddressDetails(dto);
		
		redirectAttributes.addFlashAttribute("successMessage", "Address details saved successfully");
		return "redirect:/admin/employee/update?employeeId=" + employeeId;
	}
	
	
	@PostMapping("/employee/save-bank")
	public String saveBankDetails(@Valid @ModelAttribute("bank") EmployeeBankDetailsDto dto,
																			BindingResult result,
																			@RequestParam("employeeId") String employeeId,
																			HttpSession session,
																			Model model,
																			RedirectAttributes redirectAttributes) {
		
			if (result.hasErrors()) {
			
				model.addAttribute("personal", new EmployeePersonalDetailsDto());
				model.addAttribute("employment", new EmployeeEmploymentDetailsDto());
				model.addAttribute("address", new EmployeeAddressDto());
				model.addAttribute("emergency", new EmployeeEmergencyContactDto());
				model.addAttribute("employeeCredential", new EmployeeCredentialsDto());
				model.addAttribute("employeeId", employeeId);
				return "admin/employee-updation"; 
			}
		
		dto.setEmployeeId(employeeId);
		adminService.saveBankDetails(dto);
		
		redirectAttributes.addFlashAttribute("successMessage", "Bank details saved successfully");
		return "redirect:/admin/employee/update?employeeId=" + employeeId;
	}
	
	
	@PostMapping("/employee/save-emergency")
	public String updateEmergencyDetails(@Valid @ModelAttribute("emergency") EmployeeEmergencyContactDto dto,
																					BindingResult result,
																					@RequestParam("employeeId") String employeeId,
																					HttpSession session,
																					Model model,
																					RedirectAttributes redirectAttributes) {
		if (result.hasErrors()) {
			
			model.addAttribute("personal", new EmployeePersonalDetailsDto());
			model.addAttribute("employment", new EmployeeEmploymentDetailsDto());
			model.addAttribute("address", new EmployeeAddressDto());
			model.addAttribute("bank", new EmployeeBankDetailsDto());
			model.addAttribute("employeeCredential", new EmployeeCredentialsDto());
			model.addAttribute("employeeId", employeeId);
			return "admin/employee-updation"; 
		}
		dto.setEmployeeId(employeeId);
		adminService.updateEmergencyDetails(dto);
		
		redirectAttributes.addFlashAttribute("successMessage", "Emergency details saved successfully");
		return "redirect:/admin/employee/update?employeeId=" + employeeId;
	}
	
	
	@PostMapping("/employee/save-login")
	public String updateEmployeeCredentials(@Valid @ModelAttribute("employeeCredential") EmployeeCredentialsDto dto,
																						BindingResult result,
																						@RequestParam("employeeId") String employeeId,
																						HttpSession session,
																						Model model,
																						RedirectAttributes redirectAttributes) {
			if (result.hasErrors()) {
			
			model.addAttribute("personal", new EmployeePersonalDetailsDto());
			model.addAttribute("employment", new EmployeeEmploymentDetailsDto());
			model.addAttribute("address", new EmployeeAddressDto());
			model.addAttribute("bank", new EmployeeBankDetailsDto());
			model.addAttribute("emergency", new EmployeeEmergencyContactDto());
			model.addAttribute("employeeId", employeeId);
			return "admin/employee-updation"; 
		}
	
		dto.setEmployeeId(employeeId);
		adminService.updateEmployeeCredentials(dto);
		
		redirectAttributes.addFlashAttribute("successMessage", "Credential details saved successfully");
		return "redirect:/admin/employee/update?employeeId=" + employeeId;
	}
	
	
	
	@GetMapping("/employee/list")
	public String employeeDirectory(@RequestParam(required = false) String keyword,
									@RequestParam(required = false) String department,
									@RequestParam(required = false) String status , 
									Model model,
									HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";
		
		List<EmployeeDirectoryModel> list = adminService.searchEmployees(keyword, department, status);		
	    model.addAttribute("employeeList", list);
	    return "admin/employee-directory";
	}
	
	@GetMapping("/employee/delete/{employeeId}")
	public String deleteEmployeeFromDirectory(Model model,@PathVariable("employeeId") String employeeId,HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";
		
		adminService.deleteEmployeeFromDirectory(employeeId);
		List<EmployeeDirectoryModel> list = adminService.getEmployeeDirectoryList();
	    model.addAttribute("employeeList", list);
	    return "admin/employee-directory";
	}
	
	@GetMapping("/employee/view/{employeeId}")
	public String viewEmployeeProfile(Model model,@PathVariable("employeeId") String employeeId,HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";
		
		EmployeeProfileModel employeeProfileModel = employeeService.getEmployeeProfile((employeeId));
		model.addAttribute("employee",  employeeProfileModel);
		return "admin/employee-profile-view";
	}
	
	
	@GetMapping("/employee/edit/{employeeId}")
	public String editEmployeeProfile(Model model,@PathVariable("employeeId") String employeeId,HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";
		
		EmployeeRegistrationFormModel empDetails = adminService.editEmployeeProfile(employeeId);
		
		EmployeePersonalDetailsDto personal = new EmployeePersonalDetailsDto();
		EmployeeEmploymentDetailsDto employment = new EmployeeEmploymentDetailsDto();
		EmployeeAddressDto address = new EmployeeAddressDto();
		EmployeeBankDetailsDto bank = new EmployeeBankDetailsDto();
		EmployeeEmergencyContactDto emergency = new EmployeeEmergencyContactDto();
		EmployeeCredentialsDto employeeCredential = new EmployeeCredentialsDto();
		
		 BeanUtils.copyProperties(empDetails, personal); 
		 BeanUtils.copyProperties(empDetails, employment); 
		 BeanUtils.copyProperties(empDetails, address); 
		 BeanUtils.copyProperties(empDetails, bank); 
		 BeanUtils.copyProperties(empDetails, emergency); 
		 BeanUtils.copyProperties(empDetails, employeeCredential); 
	
		
		model.addAttribute("personal", personal);
		model.addAttribute("employment", employment);
		model.addAttribute("address", address);
		model.addAttribute("bank", bank);
		model.addAttribute("emergency", emergency);
		model.addAttribute("employeeCredential",employeeCredential);
		
		return "admin/employee-updation";
	}
	

	@GetMapping("/leave/list")
	public String leaveAdministration(@RequestParam(required = false) String keyword,
	        						  @RequestParam(required = false) String leaveType,
	        						  @RequestParam(required = false) String status,
	        						  Model model,
	        						  HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";
		
		List<LeaveAdminLeaveModel> list = adminService.searchLeaves(keyword, leaveType, status);
		model.addAttribute("leaveList", list);
	    return "admin/leave-administration";
	}
	
	@GetMapping("/leave/approve/{leaveId}")
	public String approveLeaveByAdmin(Model model, @PathVariable("leaveId") String leaveId,HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";
		
		adminService.approveleaveStatus(leaveId);
		
		List<LeaveAdminLeaveModel> leaveAdminLeaveList = adminService.getLeaveAdminLeaveList();
		model.addAttribute("leaveList", leaveAdminLeaveList);
	    return "admin/leave-administration";
	}
	
	@GetMapping("/leave/reject/{leaveId}")
	public String rejectLeaveByAdmin(Model model, @PathVariable("leaveId") String leaveId,HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";
		
		adminService.rejectLeaveByAdmin(leaveId);
		
		List<LeaveAdminLeaveModel> leaveAdminLeaveList = adminService.getLeaveAdminLeaveList();
		model.addAttribute("leaveList", leaveAdminLeaveList);
	    return "admin/leave-administration";
	}
	
	
	@GetMapping("/leave/view/{leaveId}")
	public String viewLeaveDetails(@PathVariable String leaveId, Model model,
	                               RedirectAttributes redirectAttributes,HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";

	    LeaveRequestDto leave = adminService.getLeaveById(leaveId);

	    if (leave == null) {
	        redirectAttributes.addFlashAttribute("errorMessage", "Leave record not found : " + leaveId);
	        return "redirect:/admin/leave/list";
	    }

	    model.addAttribute("leave", leave);
	    return "admin/admin-leave-view";
	}
	
	
	@GetMapping("/attendance/history")
    public String attendanceHistory(
            @RequestParam(value = "employeeId", required = false) String employeeId,
            Model model,HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";

        List<AttendanceDto> attendanceList = new ArrayList<>();
        if (employeeId == null) {
            model.addAttribute("message", "Please enter Employee ID to view attendance.");
            model.addAttribute("msgType", "warning");

        } 
        
        else {

             attendanceList = adminService.getAttendanceByEmployeeId(employeeId);
            
            if (attendanceList.isEmpty()) 
            {
                model.addAttribute("message",
                        "No attendance records found for Employee ID: " + employeeId);
                model.addAttribute("msgType", "warning");
            }
            
            else {
                model.addAttribute("message",
                        "Attendance history loaded for Employee ID: " + employeeId);
                model.addAttribute("msgType", "success");
            }
        }

        model.addAttribute("attendanceList", attendanceList);
        return "admin/attendance-history";
  
    }
	
	//################### Hr-Report #############################################
	
	@GetMapping("/reports")
	public String hrReportsPage(Model model, HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";
		
		HrReportBarDto dto = hrReportService.getHrReportBar();
		List<DepartmentWiseHeadcount> list = hrReportService.getDepartmentWiseHeadcountList();
		List<LeaveWiseCount> list1 = hrReportService.getLeaveWiseCountList();
		List<AttendanceExceptionsDto> list2 = hrReportService.getAttendanceException();
		
		model.addAttribute("totalEmployees", dto.getTotalEmployees());
		model.addAttribute("activeEmployees", dto.getActiveEmployees());
		model.addAttribute("onLeaveToday", dto.getOnLeaveToday());
		
		model.addAttribute("deptReportList", list);
		model.addAttribute("leaveReportList", list1);
		model.addAttribute("attendanceExceptionList", list2);
		
	    return "admin/hr-reports";
	}
	
	//################### System-Config #############################################
	
	@GetMapping("/config")
	public String systemConfigurationPage(HttpSession session) {
		
		String loginId = (String)session.getAttribute("employeeId");// session login id
		if(loginId == null )
			return "redirect:/login";
	
	    return "admin/system-config";
	}
	
	
}
