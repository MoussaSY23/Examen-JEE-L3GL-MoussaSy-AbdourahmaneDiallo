package sn.isi.examen_jee.Repository;


import sn.isi.examen_jee.dao.LocationDAO;
import sn.isi.examen_jee.model.Location;

import java.util.List;

public class LocationRepository {
    private LocationDAO locationDAO = new LocationDAO();

    public void add(Location l) {
        locationDAO.save(l);
    }

    public void update(Location l) {
        locationDAO.update(l);
    }

    public void delete(Long id) {
        locationDAO.delete(id);
    }

    public Location findById(Long id) {
        return locationDAO.findById(id);
    }

    public List<Location> findAll() {
        return locationDAO.findAll();
    }

    public List<Location> findByLocataire(Long locataireId) {
        return locationDAO.findByLocataire(locataireId);
    }

    public List<Location> findOngoing() {
        return locationDAO.findOngoing();
    }

    public List<Location> findByAppartement(Long appartementId) {
        return locationDAO.findByAppartement(appartementId);
    }
}

