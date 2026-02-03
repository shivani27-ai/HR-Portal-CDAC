package com.lms.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@ToString
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "tab_admin",schema="test")
public class Admin {
	
	@Id
	@Column(name = "admin_user")
	private String user;

	@Column(name = "admin_email",nullable = false,unique = true)
	private String email;
	
	@Column(name = "admin_name",nullable = false)
	private String name;
	
	@Column(name = "admin_password",nullable = false)
	private String password;
	
}
