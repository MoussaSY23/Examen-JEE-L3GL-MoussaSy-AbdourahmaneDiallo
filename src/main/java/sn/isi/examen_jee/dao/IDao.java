package sn.isi.examen_jee.dao;

import java.util.List;

public interface IDao<T> {
    void save(T t);
    void update(T t);
    void delete(Long id);
    T findById(Long id);
    List<T> findAll();
}

