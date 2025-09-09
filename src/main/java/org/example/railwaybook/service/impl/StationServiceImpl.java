package org.example.railwaybook.service.impl;

import org.example.railwaybook.entity.Station;
import org.example.railwaybook.repository.StationRepository;
import org.example.railwaybook.service.StationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.Optional;

@Service
public class StationServiceImpl implements StationService {
    
    @Autowired
    private StationRepository stationRepository;
    
    @Override
    @Transactional
    public Station saveStation(Station station) {
        return stationRepository.save(station);
    }
    
    @Override
    public List<Station> findAllStations() {
        return stationRepository.findAll();
    }
    
    @Override
    public Optional<Station> findById(Long id) {
        return stationRepository.findById(id);
    }
    
    @Override
    public Optional<Station> findByStationCode(String stationCode) {
        return stationRepository.findByStationCode(stationCode);
    }
    
    @Override
    public Optional<Station> findByStationName(String stationName) {
        return stationRepository.findByStationName(stationName);
    }
    
    @Override
    public List<Station> findByCity(String city) {
        return stationRepository.findByCity(city);
    }
    
    @Override
    public List<Station> findByProvince(String province) {
        return stationRepository.findByProvince(province);
    }
    
    @Override
    @Transactional
    public void deleteStation(Long id) {
        stationRepository.deleteById(id);
    }
    
    @Override
    @Transactional
    public Station updateStation(Station station) {
        // 检查站点是否存在
        Station existingStation = stationRepository.findById(station.getId())
                .orElseThrow(() -> new RuntimeException("站点不存在"));
        
        // 更新站点信息
        existingStation.setStationCode(station.getStationCode());
        existingStation.setStationName(station.getStationName());
        existingStation.setCity(station.getCity());
        existingStation.setProvince(station.getProvince());
        existingStation.setAddress(station.getAddress());
        
        return stationRepository.save(existingStation);
    }
}