package org.example.railwaybook.service.impl;

import org.example.railwaybook.entity.Train;
import org.example.railwaybook.repository.TrainRepository;
import org.example.railwaybook.service.TrainService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.Optional;

@Service
public class TrainServiceImpl implements TrainService {
    
    @Autowired
    private TrainRepository trainRepository;
    
    @Override
    @Transactional
    public Train saveTrain(Train train) {
        // 设置可用座位数等于总座位数
        if (train.getAvailableSeats() == 0) {
            train.setAvailableSeats(train.getTotalSeats());
        }
        return trainRepository.save(train);
    }
    
    @Override
    public List<Train> findAllTrains() {
        return trainRepository.findAll();
    }
    
    @Override
    public Optional<Train> findById(Long id) {
        return trainRepository.findById(id);
    }
    
    @Override
    public Optional<Train> findByTrainNumber(String trainNumber) {
        return trainRepository.findByTrainNumber(trainNumber);
    }
    
    @Override
    @Transactional
    public Train updateTrain(Train train) {
        // 检查火车是否存在
        Train existingTrain = trainRepository.findById(train.getId())
                .orElseThrow(() -> new RuntimeException("火车不存在"));
        
        // 更新火车信息
        existingTrain.setTrainNumber(train.getTrainNumber());
        existingTrain.setTrainType(train.getTrainType());
        existingTrain.setTotalSeats(train.getTotalSeats());
        existingTrain.setStatus(train.getStatus());
        existingTrain.setDepartureTime(train.getDepartureTime());
        existingTrain.setDepartureDate(train.getDepartureDate());
        existingTrain.setJourneyTimeMinutes(train.getJourneyTimeMinutes());
        
        // 如果总座位数发生变化，重新计算可用座位数
        if (train.getTotalSeats() != existingTrain.getTotalSeats()) {
            // 这里简化处理，实际应该根据已售出的票数计算
            existingTrain.setAvailableSeats(train.getTotalSeats() - 
                                          (existingTrain.getTotalSeats() - existingTrain.getAvailableSeats()));
        }
        
        return trainRepository.save(existingTrain);
    }
    
    @Override
    @Transactional
    public void deleteTrain(Long id) {
        trainRepository.deleteById(id);
    }
    
    @Override
    public List<Train> findTrainsByDepartureAndArrivalStations(Long departureStationId, Long arrivalStationId) {
        return trainRepository.findByDepartureStationIdAndArrivalStationId(
                departureStationId, arrivalStationId);
    }
}