package com.github.udemy.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

@Repository
@Transactional
public class AuthRepository {

    @PersistenceContext
    private EntityManager em;

    public Object[] login(String email, String password) {
        var list = em.createNativeQuery(
                "EXEC login_user :email, :password")
                .setParameter("email", email)
                .setParameter("password", password)
                .getResultList();

        if (list.isEmpty())
            return null;

        return (Object[]) list.get(0);
    }
}
