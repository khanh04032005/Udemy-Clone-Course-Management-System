package com.github.udemy.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.ParameterMode;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.StoredProcedureQuery;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
@Transactional
public class PostRepository {

        @PersistenceContext
        private EntityManager em;

        @SuppressWarnings("unchecked")
        public List<Object[]> searchPostsRaw(int courseId, String keyword, String sortType) {
                return em.createNativeQuery("EXEC search_forum_posts :courseId, :keyword, :sortType")
                                .setParameter("courseId", courseId)
                                .setParameter("keyword", keyword)
                                .setParameter("sortType", sortType)
                                .getResultList();
        }

        public int addPost(int forumId, int userId, String title, String content) {
                StoredProcedureQuery query = em
                                .createStoredProcedureQuery("add_post")
                                .registerStoredProcedureParameter("ForumId", Integer.class, ParameterMode.IN)
                                .registerStoredProcedureParameter("UserId", Integer.class, ParameterMode.IN)
                                .registerStoredProcedureParameter("Title", String.class, ParameterMode.IN)
                                .registerStoredProcedureParameter("Content", String.class, ParameterMode.IN)
                                .registerStoredProcedureParameter("NewPostId", Integer.class, ParameterMode.OUT)
                                .setParameter("ForumId", forumId)
                                .setParameter("UserId", userId)
                                .setParameter("Title", title)
                                .setParameter("Content", content);

                query.execute();

                return (Integer) query.getOutputParameterValue("NewPostId");
        }

        public void updatePost(Integer postId, int forumId, String title, String content) {
                em.createNativeQuery("EXEC update_post :postId, :forumId, :title, :content")
                                .setParameter("postId", postId)
                                .setParameter("forumId", forumId)
                                .setParameter("title", title)
                                .setParameter("content", content)
                                .executeUpdate();
        }

        public void deletePost(Integer postId, int forumId) {
                em.createNativeQuery("EXEC delete_post :postId, :forumId")
                                .setParameter("postId", postId)
                                .setParameter("forumId", forumId)
                                .executeUpdate();
        }

        public void addReply(int postId, int forumId, int userId, String content) {
                em.createNativeQuery("EXEC add_reply :postId, :forumId, :userId, :content")
                                .setParameter("postId", postId)
                                .setParameter("forumId", forumId)
                                .setParameter("userId", userId)
                                .setParameter("content", content)
                                .executeUpdate();
        }

        public void deleteReply(int replyId, int postId, int forumId) {
                em.createNativeQuery("EXEC delete_reply :replyId, :postId, :forumId")
                                .setParameter("replyId", replyId)
                                .setParameter("postId", postId)
                                .setParameter("forumId", forumId)
                                .executeUpdate();
        }

        @SuppressWarnings("unchecked")
        public List<Object[]> getReplies(int postId, int forumId) {
                return em.createNativeQuery(
                                "EXEC get_replies_by_post :postId, :forumId")
                                .setParameter("postId", postId)
                                .setParameter("forumId", forumId)
                                .getResultList();
        }
}
