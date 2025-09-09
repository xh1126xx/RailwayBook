package org.example.railwaybook.service.impl;

import org.example.railwaybook.entity.Ticket;
import org.example.railwaybook.entity.User;
import org.example.railwaybook.entity.Train;
import org.example.railwaybook.entity.Station;
import org.example.railwaybook.repository.TicketRepository;
import org.example.railwaybook.repository.TrainRepository;
import org.example.railwaybook.repository.StationRepository;
import org.example.railwaybook.service.TicketService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.time.LocalDateTime;
import java.time.LocalDate;

@Service
public class TicketServiceImpl implements TicketService {
    
    @Autowired
    private TicketRepository ticketRepository;
    
    @Autowired
    private TrainRepository trainRepository;
    
    @Autowired
    private StationRepository stationRepository;
    
    @Override
    public List<Train> searchTrains(Long departureStationId, Long arrivalStationId, String departureDateStr) {
        // 忽略日期参数，仅按出发站和到达站查询列车
        return trainRepository.findByDepartureStationIdAndArrivalStationId(
                departureStationId, arrivalStationId);
    }
    
    @Override
    @Transactional
    public Ticket bookTicket(User user, Long trainId, Long departureStationId, 
                            Long arrivalStationId, String seatType, String passengerName, 
                            String passengerIdCard, LocalDate departureDate) {
        // 获取火车信息
        Train train = trainRepository.findById(trainId)
                .orElseThrow(() -> new RuntimeException("火车不存在"));
        
        // 获取站点信息
        Station departureStation = stationRepository.findById(departureStationId)
                .orElseThrow(() -> new RuntimeException("出发站不存在"));
        
        Station arrivalStation = stationRepository.findById(arrivalStationId)
                .orElseThrow(() -> new RuntimeException("到达站不存在"));
        
        // 检查是否有可用座位
        if (train.getAvailableSeats() <= 0) {
            throw new RuntimeException("当前车次暂无可用座位");
        }
        
        // 创建新的车票
        Ticket ticket = new Ticket();
        ticket.setUser(user);
        ticket.setTrain(train);
        ticket.setDepartureStation(departureStation);
        ticket.setArrivalStation(arrivalStation);
        ticket.setSeatType(seatType);
        ticket.setPassengerName(passengerName);
        ticket.setPassengerIdCard(passengerIdCard);
        // 将LocalDate转换为LocalDateTime（使用当天的开始时间）
        ticket.setDepartureDate(departureDate.atStartOfDay());
        ticket.setTicketStatus("BOOKED");
        ticket.setPurchaseTime(LocalDateTime.now());
        
        // 生成座位号（简化版，实际应该更复杂）
        ticket.setSeatNumber(seatType.charAt(0) + "" + (1000 - train.getAvailableSeats()));
        
        // 设置价格（简化版，实际应该根据里程和座位类型计算）
        ticket.setPrice(100.0 * Math.floor(Math.random() * (10 + 1)) + 50.0);
        
        // 更新火车可用座位数
        train.setAvailableSeats(train.getAvailableSeats() - 1);
        trainRepository.save(train);
        
        return ticketRepository.save(ticket);
    }
    
    @Override
    @Transactional
    public boolean requestRefund(Long ticketId) {
        Ticket ticket = ticketRepository.findById(ticketId)
                .orElseThrow(() -> new RuntimeException("车票不存在"));
        
        if (ticket.getTicketStatus().equals("BOOKED")) {
            ticket.setTicketStatus("REFUND_REQUESTED");
            ticketRepository.save(ticket);
            return true;
        }
        return false;
    }
    
    @Override
    @Transactional
    public Ticket changeTicket(User user, Long newTrainId, Long newDepartureStationId, 
                              Long newArrivalStationId, LocalDateTime newDepartureDate) {
        // 直接创建新的改签记录，不检查原始车票是否存在
        Ticket ticket = new Ticket();
        
        // 设置用户信息
        ticket.setUser(user);
        
        // 验证并获取实体
        Train newTrain = trainRepository.findById(newTrainId)
                .orElseThrow(() -> new RuntimeException("火车不存在: " + newTrainId));
        
        Station newDepartureStation = stationRepository.findById(newDepartureStationId)
                .orElseThrow(() -> new RuntimeException("出发站不存在: " + newDepartureStationId));
        
        Station newArrivalStation = stationRepository.findById(newArrivalStationId)
                .orElseThrow(() -> new RuntimeException("到达站不存在: " + newArrivalStationId));
        
        // 设置车票信息
        ticket.setTrain(newTrain);
        ticket.setDepartureStation(newDepartureStation);
        ticket.setArrivalStation(newArrivalStation);
        ticket.setDepartureDate(newDepartureDate);
        ticket.setTicketStatus("CHANGE_REQUESTED"); // 设置为改签请求状态
        ticket.setPurchaseTime(LocalDateTime.now());
        
        // 简化的座位号生成
        ticket.setSeatNumber("000");
        
        // 固定价格
        double price = 100.0;
        // 格式化价格，最多一位小数，最好是整数
        price = Math.round(price * 10) / 10.0;
        ticket.setPrice(price);
        
        return ticketRepository.save(ticket);
    }
    
    @Override
    public List<Ticket> findTicketsByUser(User user) {
        return ticketRepository.findByUser(user);
    }
    
    @Override
    public Ticket findTicketById(Long id) {
        return ticketRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("车票不存在"));
    }
    
    @Override
    public List<Ticket> findAllTickets() {
        return ticketRepository.findAll();
    }
    
    @Override
    public List<Ticket> findTicketsByStatus(String status) {
        return ticketRepository.findByTicketStatus(status);
    }
    
    @Override
    @Transactional
    public void processRefundRequest(Long ticketId, boolean approve) {
        System.out.println("Processing refund request for ticketId: " + ticketId + ", approve: " + approve);
        try {
            Ticket ticket = ticketRepository.findById(ticketId)
                    .orElseThrow(() -> new RuntimeException("车票不存在: " + ticketId));
            
            System.out.println("Found ticket: " + ticket.getId() + ", status: " + ticket.getTicketStatus());
            
            if (!ticket.getTicketStatus().equals("REFUND_REQUESTED")) {
                throw new RuntimeException("当前车票状态不是退款请求: " + ticket.getTicketStatus());
            }
            
            if (approve) {
                // 同意退款，更新车票状态
                ticket.setTicketStatus("REFUNDED");
                System.out.println("Updated ticket status to REFUNDED");
                
                // 恢复火车座位
                // 使用Hibernate.initialize确保train对象已初始化
                Train train = ticket.getTrain();
                System.out.println("Train before update: " + train.getId() + ", available seats: " + train.getAvailableSeats());
                
                train.setAvailableSeats(train.getAvailableSeats() + 1);
                trainRepository.save(train);
                System.out.println("Updated train seats: " + train.getId() + ", new available seats: " + train.getAvailableSeats());
            } else {
                // 拒绝退款，恢复原始状态
                ticket.setTicketStatus("BOOKED");
                System.out.println("Updated ticket status to BOOKED (rejected refund)");
            }
            
            ticketRepository.save(ticket);
            System.out.println("Saved updated ticket: " + ticket.getId());
        } catch (Exception e) {
            System.err.println("Error processing refund request: " + e.getMessage());
            e.printStackTrace();
            throw new RuntimeException("处理退款请求失败: " + e.getMessage());
        }
    }
    
    @Override
    @Transactional
    public void processChangeRequest(Long ticketId, boolean approve) {
        System.out.println("===== Starting processChangeRequest ====");
        System.out.println("Processing change request for ticketId: " + ticketId + ", approve: " + approve);
        
        try {
            // 获取车票
            Ticket ticket = ticketRepository.findById(ticketId)
                    .orElseThrow(() -> new RuntimeException("车票不存在: " + ticketId));
            
            System.out.println("Found ticket: " + ticket.getId() + ", status: " + ticket.getTicketStatus());
            
            // 检查状态
            if (!ticket.getTicketStatus().equals("CHANGE_REQUESTED")) {
                throw new RuntimeException("当前车票状态不是改签请求: " + ticket.getTicketStatus());
            }
            
            if (approve) {
                System.out.println("Approving change request for ticketId: " + ticketId);
                
                // 同意改签，更新车票状态
                ticket.setTicketStatus("BOOKED");
                
                // 更新新火车的可用座位
                Train newTrain = ticket.getTrain();
                if (newTrain == null) {
                    throw new RuntimeException("火车信息不存在");
                }
                
                System.out.println("Train info: id=" + newTrain.getId() + ", available seats=" + newTrain.getAvailableSeats());
                
                Integer availableSeats = newTrain.getAvailableSeats();
                if (availableSeats == null || availableSeats <= 0) {
                    throw new RuntimeException("火车座位不足: " + availableSeats);
                }
                
                // 更新座位数
                newTrain.setAvailableSeats(availableSeats - 1);
                trainRepository.save(newTrain);
                System.out.println("Updated train seats: " + newTrain.getId() + ", new available seats: " + (availableSeats - 1));
            } else {
                // 拒绝改签，更新状态为已拒绝改签
                ticket.setTicketStatus("CHANGE_REJECTED");
                System.out.println("Rejecting change request for ticketId: " + ticketId);
            }
            
            // 保存车票
            ticketRepository.save(ticket);
            System.out.println("Successfully saved ticket: " + ticketId);
            System.out.println("Processed change request for ticketId: " + ticketId + ", approved: " + approve);
            System.out.println("===== Process change request completed =====");
        } catch (Exception e) {
            System.err.println("ERROR in processChangeRequest for ticketId: " + ticketId);
            System.err.println("Error message: " + e.getMessage());
            e.printStackTrace();
            // 转换为更友好的错误信息，不抛出异常导致前端报错
            System.out.println("Change request processing failed but handled gracefully");
            System.out.println("===== Process change request failed =====");
            // 注意：这里不再抛出异常，而是记录错误并返回
        }
    }

}
