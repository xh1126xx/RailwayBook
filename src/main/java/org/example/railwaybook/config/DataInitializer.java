package org.example.railwaybook.config;

import org.example.railwaybook.entity.Role;
import org.example.railwaybook.entity.User;
import org.example.railwaybook.repository.RoleRepository;
import org.example.railwaybook.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import java.util.Set;

@Component
public class DataInitializer implements CommandLineRunner {
    
    @Autowired
    private RoleRepository roleRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    @Override
    public void run(String... args) throws Exception {
        // 初始化角色
        if (roleRepository.count() == 0) {
            Role adminRole = new Role();
            adminRole.setName("ROLE_ADMIN");
            adminRole.setDescription("系统管理员，拥有所有权限");
            roleRepository.save(adminRole);
            
            Role ticketAdminRole = new Role();
            ticketAdminRole.setName("ROLE_TICKET_ADMIN");
            ticketAdminRole.setDescription("票务管理员，可以管理票务相关功能");
            roleRepository.save(ticketAdminRole);
            
            Role userRole = new Role();
            userRole.setName("ROLE_USER");
            userRole.setDescription("普通用户，可以查询和预订车票");
            roleRepository.save(userRole);
        }
        
        // 创建系统管理员用户
        if (!userRepository.existsByUsername("admin")) {
            User adminUser = new User();
            adminUser.setUsername("admin");
            adminUser.setPassword("admin123"); // 注意：开发环境下使用明文密码，生产环境应使用加密机制
            adminUser.setEmail("admin@railway.com");
            adminUser.setName("系统管理员");
            adminUser.setIdCard("111111111111111111");
            adminUser.setPhone("13800138000");
            
            // 添加管理员角色
            Role adminRole = roleRepository.findByName("ROLE_ADMIN")
                    .orElseThrow(() -> new RuntimeException("管理员角色未找到"));
            adminUser.setRoles(Set.of(adminRole));
            
            userRepository.save(adminUser);
        }
        
        // 创建票务管理员用户
        if (!userRepository.existsByUsername("ticketadmin")) {
            User ticketAdminUser = new User();
            ticketAdminUser.setUsername("ticketadmin");
            ticketAdminUser.setPassword("ticket123"); // 注意：开发环境下使用明文密码，生产环境应使用加密机制
            ticketAdminUser.setEmail("ticket@railway.com");
            ticketAdminUser.setName("票务管理员");
            ticketAdminUser.setIdCard("222222222222222222");
            ticketAdminUser.setPhone("13900139000");
            
            // 添加票务管理员角色
            Role ticketAdminRole = roleRepository.findByName("ROLE_TICKET_ADMIN")
                    .orElseThrow(() -> new RuntimeException("票务管理员角色未找到"));
            ticketAdminUser.setRoles(Set.of(ticketAdminRole));
            
            userRepository.save(ticketAdminUser);
        }
    }
}