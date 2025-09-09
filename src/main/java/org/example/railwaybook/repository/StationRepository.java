package org.example.railwaybook.repository;

import org.example.railwaybook.entity.Station;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;
import java.util.List;

@Repository
public interface StationRepository extends JpaRepository<Station, Long> {
    Optional<Station> findByStationCode(String stationCode);
    Optional<Station> findByStationName(String stationName);
    List<Station> findByCity(String city);
    List<Station> findByProvince(String province);
}