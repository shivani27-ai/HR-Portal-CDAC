package com.lms.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.lms.dto.UserLoginRequestDto;
import com.lms.service.AuthService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/")
public class AuthController {

	@Autowired
	private AuthService authService;

	
	@GetMapping
	public String showIndexPage() {
		return "index";
	}
	
	
	@GetMapping("/login")
	public String showLoginPage() {
		return "common/login";
	}

	
	@PostMapping("/perform-login")
	public String performLogin(@RequestParam("emailOrId") String emailOrId, @RequestParam("pass") String password,
			HttpSession session, RedirectAttributes redirectAttributes) {

		UserLoginRequestDto user = authService.authenticateUser(emailOrId, password);

		if (user == null) {
			redirectAttributes.addFlashAttribute("loginFailed", true);
			return "redirect:/login";
		}

		session.setAttribute("employeeId", user.getLoginId()); // Admin or Emp
		session.setAttribute("loggedInName", user.getLoginName());
		String role = user.getUserRole();

		if ("Admin".equals(role)) 
			return "redirect:/admin/dashboard";
		
		else 
			return "redirect:/employee/dashboard";
		
	}
	
	
	@GetMapping("/logout")
	public String logout(HttpSession session) {
	    session.invalidate();
	    return "redirect:/login";
	}

}
