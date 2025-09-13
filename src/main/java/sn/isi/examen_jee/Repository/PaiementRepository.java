package sn.isi.examen_jee.Repository;


import sn.isi.examen_jee.dao.PaiementDAO;
import sn.isi.examen_jee.model.Paiement;

import java.util.List;

public class PaiementRepository {
    private PaiementDAO paiementDAO = new PaiementDAO();

    public void add(Paiement p) {
        paiementDAO.save(p);
    }

    public void update(Paiement p) {
        paiementDAO.update(p);
    }

    public void delete(Long id) {
        paiementDAO.delete(id);
    }

    public Paiement findById(Long id) {
        return paiementDAO.findById(id);
    }

    public List<Paiement> findAll() {
        return paiementDAO.findAll();
    }

    public List<Paiement> findByLocation(Long locationId) {
        return paiementDAO.findByLocation(locationId);
    }

    public List<Paiement> findByDate(String date) {
        return paiementDAO.findByDate(date);
    }
}

