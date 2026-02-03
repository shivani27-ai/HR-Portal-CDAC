package com.lms.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import lombok.Data;

@Component
@Data
@ConfigurationProperties(prefix = "lms.bootstrap.admin")
public class BootstrapAdminProperties {

	private String name;
	private String user;
	private String email;
	private String password;

}

