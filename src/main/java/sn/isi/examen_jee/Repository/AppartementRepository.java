package sn.isi.examen_jee.Repository;



import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.model.Appartement;

import java.util.List;

public class AppartementRepository {
    private AppartementDAO appartementDAO = new AppartementDAO();

    public void add(Appartement a) {
        appartementDAO.save(a);
    }

    public void update(Appartement a) {
        appartementDAO.update(a);
    }

    public void delete(Long id) {
        appartementDAO.delete(id);
    }

    public Appartement findById(Long id) {
        return appartementDAO.findById(id);
    }

    public List<Appartement> findAll() {
        return appartementDAO.findAll();
    }

    public List<Appartement> findAvailable() {
        return appartementDAO.findAvailable();
    }

    public List<Appartement> findByImmeuble(Long immeubleId) {
        return appartementDAO.findByImmeuble(immeubleId);
    }
}
