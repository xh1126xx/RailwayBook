package org.example.railwaybook.service.impl;

import org.example.railwaybook.entity.User;
import org.example.railwaybook.entity.Role;
import org.example.railwaybook.repository.UserRepository;
import org.example.railwaybook.repository.RoleRepository;
import org.example.railwaybook.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.Optional;
import org.hibernate.Hibernate;

@Service
public class UserServiceImpl implements UserService {
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private RoleRepository roleRepository;
    
    @Override
    @Transactional
    public User registerUser(User user) {
        // 检查用户名、邮箱和身份证是否已存在
        if (existsByUsername(user.getUsername())) {
            throw new RuntimeException("用户名已存在");
        }
        if (existsByEmail(user.getEmail())) {
            throw new RuntimeException("邮箱已存在");
        }
        if (existsByIdCard(user.getIdCard())) {
            throw new RuntimeException("身份证号已被使用");
        }
        
        // 注意：开发环境下使用明文密码，生产环境应使用加密机制
        user.setPassword(user.getPassword());
        
        // 注意：已移除Spring Security，角色功能暂时禁用
        // 如需使用角色功能，请实现自定义的权限管理机制
        
        return userRepository.save(user);
    }
    
    @Override
    public Optional<User> findByUsername(String username) {
        return userRepository.findByUsername(username);
    }
    
    @Override
    public Optional<User> findByEmail(String email) {
        return userRepository.findByEmail(email);
    }
    
    @Override
    public boolean existsByUsername(String username) {
        return userRepository.existsByUsername(username);
    }
    
    @Override
    public boolean existsByEmail(String email) {
        return userRepository.existsByEmail(email);
    }
    
    @Override
    public boolean existsByIdCard(String idCard) {
        return userRepository.existsByIdCard(idCard);
    }
    
    @Override
    public List<User> findAllUsers() {
        return userRepository.findAll();
    }
    
    @Override
    @Transactional
    public User updateUser(User user) {
        // 检查用户是否存在
        User existingUser = userRepository.findById(user.getId())
                .orElseThrow(() -> new RuntimeException("用户不存在"));
        
        // 更新用户信息，但不更新密码
        existingUser.setName(user.getName());
        existingUser.setEmail(user.getEmail());
        existingUser.setPhone(user.getPhone());
        existingUser.setAddress(user.getAddress());
        // 只有当idCard不为null且不为空字符串时才更新
        if (user.getIdCard() != null && !user.getIdCard().isEmpty()) {
            existingUser.setIdCard(user.getIdCard());
        }
        
        return userRepository.save(existingUser);
    }
    
    @Override
    @Transactional
    public void deleteUser(Long id) {
        userRepository.deleteById(id);
    }
    
    @Override
    public User findById(Long id) {
        return userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("用户不存在"));
    }

    @Override
    @Transactional
    public boolean isAdmin(String username) {
        System.out.println("Checking if user is admin: " + username);
        try {
            // 直接通过自定义查询检查用户是否具有管理员角色
            // 避免使用Hibernate.initialize加载关联集合
            boolean isAdmin = userRepository.existsByUsernameAndRoles_Name(username, "ROLE_ADMIN");
            System.out.println("Admin check result via repository: " + isAdmin);
            return isAdmin;
        } catch (Exception e) {
            System.err.println("Exception in isAdmin method: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}