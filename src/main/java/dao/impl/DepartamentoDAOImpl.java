package dao.impl;

import java.io.Serializable;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import dao.GenericDAO;
import model.Departamento;
import utils.HibernateUtil;

public class DepartamentoDAOImpl implements GenericDAO<Departamento> {

    @Override
    public Departamento guardar(Departamento entity) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.saveOrUpdate(entity);
            transaction.commit();
            return entity;
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public Departamento obtenerPorId(Serializable id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Departamento.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public void eliminar(Departamento entity) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();

            long count = (long) session.createQuery("SELECT count(*) FROM Empleado WHERE departamentos = :depto")
                    .setParameter("depto", entity)
                    .uniqueResult();

            if (count > 0) {
                throw new RuntimeException("No se puede eliminar el departamento porque tiene empleados asociados.");
            } 

            session.delete(entity);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            throw new RuntimeException("Error al eliminar el departamento: " + e.getMessage(), e);
        }
    }

    @Override
    public List<Departamento> obtenerTodos() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            List<Departamento> lista = session.createQuery("FROM Departamento", Departamento.class).list();
            return lista != null ? lista : java.util.Collections.emptyList();
        } catch (Exception e) {
            e.printStackTrace();
            return java.util.Collections.emptyList();
        }
    }
}

