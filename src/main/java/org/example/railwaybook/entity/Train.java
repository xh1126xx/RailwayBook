package org.example.railwaybook.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Set;
import java.util.HashSet;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "trains")
public class Train {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, unique = true)
    private String trainNumber;
    
    private String trainType;
    private int totalSeats;
    private int availableSeats;
    private String status;
    private LocalTime departureTime;
    private LocalTime arrivalTime;
    private int journeyTimeMinutes;
    private LocalDate departureDate;
    
    @Column(name = "departure_station_id")
    private Long departureStationId;
    
    @Column(name = "arrival_station_id")
    private Long arrivalStationId;
    
    @OneToMany(mappedBy = "train", cascade = CascadeType.ALL)
    private Set<Ticket> tickets = new HashSet<>();
}