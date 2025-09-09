package org.example.railwaybook.repository;

import org.example.railwaybook.entity.Train;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.time.LocalDate;
import java.util.Optional;

@Repository
public interface TrainRepository extends JpaRepository<Train, Long> {
    Optional<Train> findByTrainNumber(String trainNumber);
    
    // 根据出发站和到达站查询列车
    List<Train> findByDepartureStationIdAndArrivalStationId(
            Long departureStationId, Long arrivalStationId);

    // 根据出发站、到达站和日期查询列车
    List<Train> findByDepartureStationIdAndArrivalStationIdAndDepartureDate(
            Long departureStationId, Long arrivalStationId, LocalDate departureDate);
}