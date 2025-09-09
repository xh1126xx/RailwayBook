package org.example.railwaybook.controller;

import org.example.railwaybook.entity.Ticket;
import org.example.railwaybook.entity.User;
import org.example.railwaybook.entity.Station;
import org.example.railwaybook.service.TicketService;
import org.example.railwaybook.service.UserService;
import org.example.railwaybook.service.StationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/tickets")
public class TicketController {
    
    @Autowired
    private TicketService ticketService;
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private StationService stationService;
    
    @GetMapping("/search")
    public String showSearchForm(Model model) {
        model.addAttribute("stations", stationService.findAllStations());
        return "ticket-search";
    }
    
    @PostMapping("/search-result")
    public String searchTrains(@RequestParam("departureStation") Long departureStationId,
                              @RequestParam("arrivalStation") Long arrivalStationId,
                              @RequestParam("departureDate") String departureDate,
                              Model model) {
        model.addAttribute("trains", ticketService.searchTrains(departureStationId, arrivalStationId, departureDate));
        
        // 获取出发站和到达站信息
        Station departureStation = stationService.findById(departureStationId)
                .orElseThrow(() -> new RuntimeException("出发站不存在"));
        Station arrivalStation = stationService.findById(arrivalStationId)
                .orElseThrow(() -> new RuntimeException("到达站不存在"));
        
        model.addAttribute("departureStation", departureStation);
        model.addAttribute("arrivalStation", arrivalStation);
        model.addAttribute("departureDate", departureDate);
        return "train-list";
    }
    
    @GetMapping("/book/{trainId}")
    public String showBookForm(@PathVariable("trainId") Long trainId,
                              @RequestParam("departureStationId") Long departureStationId,
                              @RequestParam("arrivalStationId") Long arrivalStationId,
                              @RequestParam("departureDate") String departureDate,
                              Model model) {
        model.addAttribute("trainId", trainId);
        model.addAttribute("departureStationId", departureStationId);
        model.addAttribute("arrivalStationId", arrivalStationId);
        
        // 获取出发站和到达站信息
        Station departureStation = stationService.findById(departureStationId)
                .orElseThrow(() -> new RuntimeException("出发站不存在"));
        Station arrivalStation = stationService.findById(arrivalStationId)
                .orElseThrow(() -> new RuntimeException("到达站不存在"));
        
        model.addAttribute("departureStation", departureStation);
        model.addAttribute("arrivalStation", arrivalStation);
        model.addAttribute("departureDate", departureDate);
        return "ticket-book";
    }
    
    @PostMapping("/book")
    public String bookTicket(@RequestParam("trainId") Long trainId,
                           @RequestParam("departureStationId") Long departureStationId,
                           @RequestParam("arrivalStationId") Long arrivalStationId,
                           @RequestParam("seatType") String seatType,
                           @RequestParam("passengerName") String passengerName,
                           @RequestParam("passengerIdCard") String passengerIdCard,
                           @RequestParam("departureDate") String departureDate,
                           Model model,
                           HttpSession session,
                           RedirectAttributes redirectAttributes) {
        try {
            // 从session中获取当前登录用户
            User user = (User) session.getAttribute("user");
            if (user == null) {
                // 未登录，重定向到登录页面
                return "redirect:/auth/login?error=需要先登录才能预订车票";
            }
            
            // 打印接收到的参数值
            System.out.println("Received departureDate: " + departureDate);
            
            // 检查日期参数是否为空
            if (departureDate == null || departureDate.trim().isEmpty()) {
                throw new RuntimeException("出发日期不能为空");
            }
            
            // 解析日期参数
            LocalDate parsedDepartureDate;
            try {
                parsedDepartureDate = LocalDate.parse(departureDate);
            } catch (Exception e) {
                throw new RuntimeException("日期格式不正确，请使用YYYY-MM-DD格式");
            }
            
            // 预订车票
            Ticket ticket = ticketService.bookTicket(user, trainId, departureStationId, 
                                                   arrivalStationId, seatType, passengerName, 
                                                   passengerIdCard, parsedDepartureDate);
            
            model.addAttribute("ticket", ticket);
            return "ticket-confirmation";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
            return "redirect:/tickets/search";
        }
    }
    
    @GetMapping("/my-tickets")
    public String showMyTickets(Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        try {
            // 从session中获取当前登录用户
            User user = (User) session.getAttribute("user");
            if (user == null) {
                // 未登录，重定向到登录页面
                return "redirect:/auth/login?error=需要先登录才能查看我的车票";
            }
            
            model.addAttribute("tickets", ticketService.findTicketsByUser(user));
            return "my-tickets";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
            return "redirect:/";
        }
    }
    
    @GetMapping("/request-refund/{ticketId}")
    public String requestRefund(@PathVariable("ticketId") Long ticketId, 
                               Principal principal,
                               RedirectAttributes redirectAttributes) {
        try {
            boolean success = ticketService.requestRefund(ticketId);
            if (success) {
                redirectAttributes.addFlashAttribute("successMessage", "退票申请已提交，请等待处理");
            } else {
                redirectAttributes.addFlashAttribute("errorMessage", "退票申请失败，当前车票状态不允许退票");
            }
            return "redirect:/tickets/my-tickets";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
            return "redirect:/tickets/my-tickets";
        }
    }
    
    @GetMapping("/request-change/{ticketId}")
    public String showChangeForm(@PathVariable("ticketId") Long ticketId, Model model) {
        model.addAttribute("ticketId", ticketId);
        model.addAttribute("stations", stationService.findAllStations());
        return "ticket-change";
    }
    
    @PostMapping("/request-change")
    public String requestChange(@RequestParam("newTrainId") String newTrainIdStr,
                               @RequestParam("newDepartureStationId") String newDepartureStationIdStr,
                               @RequestParam("newArrivalStationId") String newArrivalStationIdStr,
                               @RequestParam("newDepartureDate") String newDepartureDate,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        try {
            // 不验证日期格式，直接使用当前时间
            LocalDateTime dateTime = LocalDateTime.now();
            
            // 尝试转换参数
            Long newTrainId = null;
            Long newDepartureStationId = null;
            Long newArrivalStationId = null;
            try {
                newTrainId = Long.parseLong(newTrainIdStr);
                newDepartureStationId = Long.parseLong(newDepartureStationIdStr);
                newArrivalStationId = Long.parseLong(newArrivalStationIdStr);
            } catch (NumberFormatException e) {
                System.out.println("参数转换失败: " + e.getMessage());
                redirectAttributes.addFlashAttribute("errorMessage", "参数格式错误: " + e.getMessage());
                return "redirect:/tickets/search";
            }
            
            // 从session中获取用户信息
            User user = (User) session.getAttribute("user");
            if (user == null) {
                System.out.println("未找到用户信息");
                redirectAttributes.addFlashAttribute("errorMessage", "请先登录");
                return "redirect:/auth/login";
            }
            
            // 调用服务层方法
            Ticket ticket = ticketService.changeTicket(user, newTrainId, newDepartureStationId, 
                                                     newArrivalStationId, dateTime);
            
            redirectAttributes.addFlashAttribute("successMessage", "改签已成功提交");
            return "redirect:/tickets/my-tickets";
        } catch (Exception e) {
            System.out.println("改签失败: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", "改签失败: " + e.getMessage());
            return "redirect:/tickets/search";
        }
    }
}