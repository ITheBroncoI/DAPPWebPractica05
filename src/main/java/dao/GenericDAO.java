package dao;

import java.io.Serializable;
import java.util.List;

public interface GenericDAO<T extends Serializable> {

    // Guarda o actualiza un objeto
    T guardar(T entity);

    // Obtiene un objeto por su ID
    T obtenerPorId(Serializable id);

    // Elimina un objeto
    void eliminar(T entity);

    // Obtiene todos los objetos
    List<T> obtenerTodos();
    
} 
