package sn.isi.examen_jee.Repository;


import sn.isi.examen_jee.dao.ImmeubleDAO;
import sn.isi.examen_jee.model.Immeuble;

import java.util.List;

public class ImmeubleRepository {
    private final ImmeubleDAO immeubleDAO;

    public ImmeubleRepository() {
        this.immeubleDAO = new ImmeubleDAO();
    }

    public List<Immeuble> getAllImmeubles() {
        return immeubleDAO.findAll();
    }

    public Immeuble getImmeubleById(Long id) {
        return immeubleDAO.findById(id);
    }

    public Immeuble getImmeubleByName(String nom) {
        return immeubleDAO.findByName(nom);
    }

    public void saveImmeuble(Immeuble immeuble) {
        immeubleDAO.save(immeuble);
    }

    public void deleteImmeuble(Long id) {
        immeubleDAO.delete(id);
    }

    public long countImmeubles() {
        return immeubleDAO.countAll();
    }
}

