package org.example.railwaybook.controller;

import org.example.railwaybook.entity.Ticket;
import org.example.railwaybook.entity.User;
import org.example.railwaybook.entity.Station;
import org.example.railwaybook.entity.Train;
import org.example.railwaybook.service.TicketService;
import org.example.railwaybook.service.StationService;
import org.example.railwaybook.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Controller
@RequestMapping("/")
public class RailwayController {

    @Autowired
    private TicketService ticketService;

    @Autowired
    private StationService stationService;

    @Autowired
    private UserService userService;

    // 首页
    @GetMapping
    public String home() {
        return "index";
    }

    // 显示车票查询表单
    @GetMapping("search")
    public String showSearchForm(Model model) {
        model.addAttribute("stations", stationService.findAllStations());
        return "ticket-search";
    }

    // 处理车票查询请求 (新路径，避免冲突)
    @PostMapping("/api/search-trains")
    public String searchTrainsNew(
            @RequestParam("departureStation") Long departureStationId,
            @RequestParam("arrivalStation") Long arrivalStationId,
            @RequestParam("departureDate") String departureDate,
            Model model) {

        System.out.println("新路径查询参数: 出发站ID=" + departureStationId + ", 到达站ID=" + arrivalStationId + ", 日期=" + departureDate);

        try {
            // 验证日期格式
            try {
                LocalDate.parse(departureDate);
                System.out.println("日期格式验证通过");
            } catch (Exception e) {
                throw new RuntimeException("日期格式不正确，请使用YYYY-MM-DD格式");
            }

            // 验证站点是否存在
            Station departureStation = stationService.findById(departureStationId)
                .orElseThrow(() -> new RuntimeException("出发站不存在"));
            Station arrivalStation = stationService.findById(arrivalStationId)
                .orElseThrow(() -> new RuntimeException("到达站不存在"));
            System.out.println("站点验证通过: " + departureStation.getStationName() + " -> " + arrivalStation.getStationName());

            // 查询列车
            List<Train> trains = ticketService.searchTrains(departureStationId, arrivalStationId, departureDate);
            System.out.println("查询到 " + trains.size() + " 列列车");
            model.addAttribute("trains", trains);
            model.addAttribute("departureStation", departureStation);
            model.addAttribute("arrivalStation", arrivalStation);
            model.addAttribute("departureDate", departureDate);
            return "train-list";
        } catch (Exception e) {
            System.err.println("查询出错: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("errorMessage", "查询列车信息失败: " + e.getMessage());
            return "ticket-search";
        }
    }

    // 显示车票预订表单
    @GetMapping("book/{trainId}")
    public String showBookForm(
            @PathVariable("trainId") Long trainId,
            @RequestParam("departureStationId") Long departureStationId,
            @RequestParam("arrivalStationId") Long arrivalStationId,
            @RequestParam("departureDate") String departureDate,
            Model model) {

        model.addAttribute("trainId", trainId);
        model.addAttribute("departureStationId", departureStationId);
        model.addAttribute("arrivalStationId", arrivalStationId);
        model.addAttribute("departureStation", stationService.findById(departureStationId));
        model.addAttribute("arrivalStation", stationService.findById(arrivalStationId));
        model.addAttribute("departureDate", departureDate);

        // 尝试获取 train 对象，如果失败则添加错误信息
        try {
            // 这里可以添加获取列车信息的逻辑
        } catch (Exception e) {
            model.addAttribute("errorMessage", "获取列车信息失败");
        }

        return "ticket-book";
    }

    // 处理车票预订请求
    @PostMapping("book")
    public String bookTicket(
            @RequestParam("trainId") Long trainId,
            @RequestParam("departureStationId") Long departureStationId,
            @RequestParam("arrivalStationId") Long arrivalStationId,
            @RequestParam("seatType") String seatType,
            @RequestParam("passengerName") String passengerName,
            @RequestParam("passengerIdCard") String passengerIdCard,
            @RequestParam("departureDate") String departureDate,
            Model model) {

        try {
            // 临时使用ID为1的用户
            User user = userService.findById(1L);

            // 预订车票
            Ticket ticket = ticketService.bookTicket(
                    user, trainId, departureStationId, arrivalStationId,
                    seatType, passengerName, passengerIdCard, LocalDate.parse(departureDate));

            model.addAttribute("ticket", ticket);
            return "ticket-confirmation";
        } catch (Exception e) {
            System.err.println("预订出错: " + e.getMessage());
            model.addAttribute("errorMessage", "预订车票失败: " + e.getMessage());
            return "redirect:/search";
        }
    }

    // 显示我的车票
    @GetMapping("my-tickets")
    public String showMyTickets(Model model) {
        try {
            // 临时使用ID为1的用户
            User user = userService.findById(1L);
            model.addAttribute("tickets", ticketService.findTicketsByUser(user));
            return "my-tickets";
        } catch (Exception e) {
            model.addAttribute("errorMessage", "获取车票信息失败");
            return "index";
        }
    }

    // 铁路系统错误页面
    @GetMapping("railway-error")
    public String railwayError() {
        return "error";
    }
}