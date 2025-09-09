package org.example.railwaybook.controller;

import org.example.railwaybook.entity.User;
import org.example.railwaybook.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import jakarta.validation.Valid;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/users")
public class UserController {
    
    @Autowired
    private UserService userService;
    
    @GetMapping("/register")
    public String showRegistrationForm(Model model) {
        model.addAttribute("user", new User());
        return "register";
    }
    
    @PostMapping("/register")
    public String registerUser(@Valid @ModelAttribute("user") User user, 
                              BindingResult bindingResult, Model model) {
        if (bindingResult.hasErrors()) {
            return "register";
        }
        
        try {
            userService.registerUser(user);
            model.addAttribute("successMessage", "注册成功");
            return "redirect:/"; // 注册成功后重定向到首页
        } catch (RuntimeException e) {
            model.addAttribute("errorMessage", e.getMessage());
            return "register";
        }
    }
    
    @GetMapping("/profile")
    public String showUserProfile(Model model, HttpSession session) {
        // 从session中获取当前登录用户
        User user = (User) session.getAttribute("user");
        if (user == null) {
            // 未登录，重定向到登录页面
            return "redirect:/auth/login";
        }
        model.addAttribute("user", user);
        return "profile";
    }
    
    @GetMapping("/edit")
    public String showEditProfileForm(Model model, HttpSession session) {
        // 从session中获取当前登录用户
        User user = (User) session.getAttribute("user");
        if (user == null) {
            // 未登录，重定向到登录页面
            return "redirect:/auth/login";
        }
        model.addAttribute("user", user);
        return "edit-profile";
    }
    
    @PostMapping("/update")
    public String updateUserProfile(@Valid @ModelAttribute("user") User user, 
                                  BindingResult bindingResult, Model model) {
        if (bindingResult.hasErrors()) {
            return "edit-profile";
        }
        
        try {
            userService.updateUser(user);
            model.addAttribute("successMessage", "个人信息更新成功");
            return "redirect:/users/profile";
        } catch (RuntimeException e) {
            model.addAttribute("errorMessage", e.getMessage());
            return "edit-profile";
        }
    }
}