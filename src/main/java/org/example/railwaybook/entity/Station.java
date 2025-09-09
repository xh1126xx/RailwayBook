package org.example.railwaybook.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import java.util.Set;
import java.util.HashSet;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "stations")
public class Station {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, unique = true)
    private String stationCode;
    
    @Column(nullable = false)
    private String stationName;
    
    private String city;
    private String province;
    private String address;
    
    @OneToMany(mappedBy = "station", cascade = CascadeType.ALL)
    private Set<TrainStation> trainStations = new HashSet<>();
}