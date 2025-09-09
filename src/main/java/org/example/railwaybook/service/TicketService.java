package org.example.railwaybook.service;

import org.example.railwaybook.entity.Ticket;
import org.example.railwaybook.entity.User;
import org.example.railwaybook.entity.Train;
import org.example.railwaybook.entity.Station;
import java.util.List;
import java.time.LocalDate;
import java.time.LocalDateTime;

public interface TicketService {
    List<Train> searchTrains(Long departureStationId, Long arrivalStationId, String departureDate);
    Ticket bookTicket(User user, Long trainId, Long departureStationId, 
                      Long arrivalStationId, String seatType, String passengerName, 
                      String passengerIdCard, LocalDate departureDate); // 注意：实现类中已转换为LocalDateTime
    boolean requestRefund(Long ticketId);
    Ticket changeTicket(User user, Long newTrainId, Long newDepartureStationId, 
                       Long newArrivalStationId, LocalDateTime newDepartureDate);
    List<Ticket> findTicketsByUser(User user);
    Ticket findTicketById(Long id);
    List<Ticket> findAllTickets();
    List<Ticket> findTicketsByStatus(String status);
    void processRefundRequest(Long ticketId, boolean approve);
    void processChangeRequest(Long ticketId, boolean approve);
}