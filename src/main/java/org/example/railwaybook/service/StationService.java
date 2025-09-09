package org.example.railwaybook.service;

import org.example.railwaybook.entity.Station;
import java.util.List;
import java.util.Optional;

public interface StationService {
    Station saveStation(Station station);
    List<Station> findAllStations();
    Optional<Station> findById(Long id);
    Optional<Station> findByStationCode(String stationCode);
    Optional<Station> findByStationName(String stationName);
    List<Station> findByCity(String city);
    List<Station> findByProvince(String province);
    void deleteStation(Long id);
    Station updateStation(Station station);
}