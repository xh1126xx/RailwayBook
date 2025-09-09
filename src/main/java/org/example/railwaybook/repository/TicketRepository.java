package org.example.railwaybook.repository;

import org.example.railwaybook.entity.Ticket;
import org.example.railwaybook.entity.User;
import org.example.railwaybook.entity.Train;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.time.LocalDate;

@Repository
public interface TicketRepository extends JpaRepository<Ticket, Long> {
    List<Ticket> findByUser(User user);
    List<Ticket> findByTrain(Train train);
    List<Ticket> findByTicketStatus(String status);
    List<Ticket> findByPassengerIdCard(String idCard);
    List<Ticket> findByDepartureDateBetween(LocalDate startDate, LocalDate endDate);
}