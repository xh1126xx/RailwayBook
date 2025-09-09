package org.example.railwaybook.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "tickets")
public class Ticket {

    public Ticket(Ticket other) {
        this.id = other.id;
        this.user = other.user;
        this.train = other.train;
        this.departureStation = other.departureStation;
        this.arrivalStation = other.arrivalStation;
        this.seatType = other.seatType;
        this.seatNumber = other.seatNumber;
        this.price = other.price;
        this.ticketStatus = other.ticketStatus;
        this.purchaseTime = other.purchaseTime;
        this.departureDate = other.departureDate;
        this.passengerName = other.passengerName;
        this.passengerIdCard = other.passengerIdCard;
    }
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    @ManyToOne
    @JoinColumn(name = "train_id", nullable = false)
    private Train train;
    
    @ManyToOne
    @JoinColumn(name = "departure_station_id", nullable = false)
    private Station departureStation;
    
    @ManyToOne
    @JoinColumn(name = "arrival_station_id", nullable = false)
    private Station arrivalStation;
    
    private String seatType;
    private String seatNumber;
    private Double price;
    private String ticketStatus;
    private LocalDateTime purchaseTime;
    private LocalDateTime departureDate;
    private String passengerName;
    private String passengerIdCard;
}