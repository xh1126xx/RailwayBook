package org.example.railwaybook.controller;

import org.example.railwaybook.entity.User;
import org.example.railwaybook.entity.Role;
import org.example.railwaybook.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import jakarta.servlet.http.HttpSession;
import java.util.Optional;
import java.util.ArrayList;
import java.util.List;
import org.hibernate.Hibernate;

@Controller
@RequestMapping("/auth")
public class AuthController {

    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public String showLoginForm(Model model, @RequestParam(value = "error", required = false) String error) {
        if (error != null) {
            model.addAttribute("errorMessage", "登录失败，请检查用户名和密码");
        }
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam("username") String username,
                       @RequestParam("password") String password,
                       Model model,
                       HttpSession session,
                       RedirectAttributes redirectAttributes) {
        try {
            System.out.println("Login attempt for username: " + username);

            // 检查用户名是否存在
            Optional<User> userOptional = userService.findByUsername(username);
            if (userOptional.isEmpty()) {
                System.out.println("User not found: " + username);
                model.addAttribute("errorMessage", "用户名不存在");
                return "login";
            }

            User user = userOptional.get();
            System.out.println("User found: " + user.getUsername());

            
            if (!user.getPassword().equals(password)) {
                System.out.println("Password mismatch for user: " + username);
                model.addAttribute("errorMessage", "密码错误");
                return "login";
            }

            System.out.println("Password matched for user: " + username);

            // 登录成功，将用户信息存储到session中
            session.setAttribute("user", user);
            session.setAttribute("username", user.getUsername());
            session.setAttribute("loggedIn", true);
            System.out.println("User stored in session: " + user.getUsername());

            redirectAttributes.addFlashAttribute("successMessage", "登录成功");

            // 检查用户是否为管理员
            boolean isAdmin = false;
            
            try {
                // 直接通过用户名查询用户角色信息
                isAdmin = userService.isAdmin(username);
                System.out.println("Admin check result for user " + username + ": " + isAdmin);
            } catch (Exception e) {
                System.err.println("Error checking admin role: " + e.getMessage());
            }

            
            if (username.equals("admin")) {
                System.out.println("Forcing redirect to admin dashboard for user: " + username);
                return "redirect:/admin/dashboard";
            }

            if (isAdmin) {
                System.out.println("Redirecting to admin dashboard");
                return "redirect:/admin/dashboard";
            } else {
                System.out.println("Redirecting to home page");
                return "redirect:/index";
            }
        } catch (Exception e) {
            System.err.println("Login error: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("errorMessage", "登录过程中发生错误，请稍后再试");
            return "login";
        }
    }

    @GetMapping("/forgot-password")
    public String showForgotPasswordForm() {
        return "forgot-password";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        // 清除会话信息
        session.invalidate();
        System.out.println("User logged out, session invalidated");
        return "redirect:/auth/login?logout=true";
    }
}