package org.example.railwaybook.service;

import org.example.railwaybook.entity.Train;
import java.util.List;
import java.util.Optional;

public interface TrainService {
    Train saveTrain(Train train);
    List<Train> findAllTrains();
    Optional<Train> findById(Long id);
    Optional<Train> findByTrainNumber(String trainNumber);
    Train updateTrain(Train train);
    void deleteTrain(Long id);
    List<Train> findTrainsByDepartureAndArrivalStations(Long departureStationId, Long arrivalStationId);
}