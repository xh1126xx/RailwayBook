package org.example.railwaybook.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import java.time.LocalTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "train_stations")
public class TrainStation {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "train_id", nullable = false)
    private Train train;
    
    @ManyToOne
    @JoinColumn(name = "station_id", nullable = false)
    private Station station;
    
    private int sequenceNumber;
    private LocalTime arrivalTime;
    private LocalTime departureTime;
    private int distanceFromStart;
    private int stopTimeMinutes;
    private int availableSeats;
}