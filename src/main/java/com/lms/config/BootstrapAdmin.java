package com.lms.config;


import com.lms.entity.Admin;
import com.lms.repository.AdminRepository;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class BootstrapAdmin {

    @Bean
    public CommandLineRunner initAdmin(AdminRepository adminRepository,BootstrapAdminProperties adminProps) {

        return args -> {
        	
        	Admin admin = new Admin();
            admin.setName(adminProps.getName());
            admin.setUser(adminProps.getUser());
            admin.setEmail(adminProps.getEmail());
            admin.setPassword(adminProps.getPassword());
            adminRepository.save(admin);
        };
    }
    

}

