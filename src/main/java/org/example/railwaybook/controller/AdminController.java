package org.example.railwaybook.controller;

import org.example.railwaybook.entity.Ticket;
import org.example.railwaybook.entity.User;
import org.example.railwaybook.entity.Train;
import org.example.railwaybook.service.TicketService;
import org.example.railwaybook.service.UserService;
import org.example.railwaybook.service.TrainService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import jakarta.servlet.http.HttpSession;


@Controller
@RequestMapping("/admin")
public class AdminController {
    
    @Autowired
    private TicketService ticketService;
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private TrainService trainService;
    
    // 检查用户是否已登录且具有管理员角色
    private boolean isAdmin(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return false;
        }
        // 使用UserService检查管理员角色
        return userService.isAdmin(user.getUsername());
    }

    @GetMapping("/dashboard")
    public String showAdminDashboard(Model model, HttpSession session) {
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            return "redirect:/auth/login";
        }
        model.addAttribute("pendingRefundRequests", 
                          ticketService.findTicketsByStatus("REFUND_REQUESTED"));
        model.addAttribute("pendingChangeRequests", 
                          ticketService.findTicketsByStatus("CHANGE_REQUESTED"));
        model.addAttribute("totalUsers", userService.findAllUsers().size());
        model.addAttribute("totalTickets", ticketService.findAllTickets().size());
        return "admin-dashboard";
    }
    
    @GetMapping("/tickets")
    public String showAllTickets(Model model, HttpSession session) {
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            return "redirect:/auth/login";
        }
        model.addAttribute("tickets", ticketService.findAllTickets());
        return "admin-tickets";
    }
    
    @GetMapping("/tickets/pending-refund")
    public String showPendingRefundRequests(Model model, HttpSession session) {
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            return "redirect:/auth/login";
        }
        model.addAttribute("tickets", ticketService.findTicketsByStatus("REFUND_REQUESTED"));
        return "admin-pending-refunds";
    }
    
    @GetMapping("/tickets/pending-change")
    public String showPendingChangeRequests(Model model, HttpSession session) {
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            return "redirect:/auth/login";
        }
        model.addAttribute("tickets", ticketService.findTicketsByStatus("CHANGE_REQUESTED"));
        return "admin-pending-changes";
    }
    
    @GetMapping("/tickets/process-refund/{ticketId}")
    public String processRefundRequest(@PathVariable("ticketId") Long ticketId,
                                     @RequestParam("approve") boolean approve,
                                     HttpSession session,
                                     RedirectAttributes redirectAttributes) {
        System.out.println("===== Starting processRefundRequest ====");
        System.out.println("Admin processing refund request for ticketId: " + ticketId + ", approve: " + approve);
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            System.out.println("Unauthorized access attempt to process refund");
            return "redirect:/auth/login";
        }
        try {
            System.out.println("Calling ticketService.processRefundRequest");
            ticketService.processRefundRequest(ticketId, approve);
            if (approve) {
                System.out.println("Successfully approved refund for ticketId: " + ticketId);
                redirectAttributes.addFlashAttribute("successMessage", "成功同意退票请求");
            } else {
                System.out.println("Successfully rejected refund for ticketId: " + ticketId);
                redirectAttributes.addFlashAttribute("successMessage", "成功拒绝退票请求");
            }
        } catch (Exception e) {
            System.err.println("Error processing refund request: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", "处理退票请求失败: " + e.getMessage());
        }
        System.out.println("Redirecting to /admin/tickets/pending-refund");
        return "redirect:/admin/tickets/pending-refund";
    }
    
    @PostMapping("/tickets/process-change/{ticketId}")
    public String processChangeRequest(@PathVariable("ticketId") Long ticketId,
                                     @RequestParam("approve") boolean approve,
                                     HttpSession session,
                                     RedirectAttributes redirectAttributes) {
        System.out.println("===== Starting processChangeRequest ====");
        System.out.println("Admin processing change request for ticketId: " + ticketId + ", approve: " + approve);
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            System.out.println("Unauthorized access attempt to process change");
            return "redirect:/auth/login";
        }
        
        try {
            System.out.println("Calling ticketService.processChangeRequest");
            // 调用服务层处理改签请求
            ticketService.processChangeRequest(ticketId, approve);
            
            // 显示成功消息
            if (approve) {
                System.out.println("Change request processed for ticketId: " + ticketId + " (approved)");
                redirectAttributes.addFlashAttribute("successMessage", "成功同意改签请求");
            } else {
                System.out.println("Change request processed for ticketId: " + ticketId + " (rejected)");
                redirectAttributes.addFlashAttribute("successMessage", "成功拒绝改签请求");
            }
        } catch (Exception e) {
            System.err.println("Error processing change request: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", "处理改签请求失败: " + e.getMessage());
        }
        
        System.out.println("Redirecting to /admin/tickets/pending-change");
        return "redirect:/admin/tickets/pending-change";
    }
    
    @GetMapping("/users")
    public String showAllUsers(Model model, HttpSession session) {
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            return "redirect:/auth/login";
        }
        model.addAttribute("users", userService.findAllUsers());
        return "admin-users";
    }
    
    @GetMapping("/users/edit/{id}")
    public String showEditUserForm(@PathVariable("id") Long id, Model model, HttpSession session) {
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            return "redirect:/auth/login";
        }
        model.addAttribute("user", userService.findById(id));
        return "admin-edit-user";
    }
    
    @PostMapping("/users/update")
    public String updateUser(@ModelAttribute("user") User user, HttpSession session) {
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            return "redirect:/auth/login";
        }
        userService.updateUser(user);
        return "redirect:/admin/users";
    }
    
    @GetMapping("/users/delete/{id}")
    public String deleteUser(@PathVariable("id") Long id, HttpSession session) {
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            return "redirect:/auth/login";
        }
        userService.deleteUser(id);
        return "redirect:/admin/users";
    }
    
    @GetMapping("/trains")
    public String showAllTrains(Model model, HttpSession session) {
        // 检查是否已登录且具有管理员角色
        if (!isAdmin(session)) {
            return "redirect:/auth/login";
        }
        model.addAttribute("trains", trainService.findAllTrains());
        return "admin-trains";
    }
    
    @GetMapping("/trains/edit/{id}")
    public String showEditTrainForm(@PathVariable("id") Long id, Model model) {
        model.addAttribute("train", trainService.findById(id));
        return "admin-edit-train";
    }
    
    @PostMapping("/trains/update")
    public String updateTrain(@ModelAttribute("train") Train train) {
        trainService.updateTrain(train);
        return "redirect:/admin/trains";
    }
}