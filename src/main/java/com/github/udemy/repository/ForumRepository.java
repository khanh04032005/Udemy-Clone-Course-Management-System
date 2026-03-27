package com.github.udemy.repository;

import org.springframework.stereotype.Repository;

import com.github.udemy.domain.dto.ForumPostResult;
import com.github.udemy.domain.dto.ForumResult;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;

@Repository
@Transactional
public class ForumRepository {

    @PersistenceContext
    private EntityManager em;

    public ForumResult execGetForumDetail(int forumId) {

        var session = em.unwrap(org.hibernate.Session.class);

        return session.doReturningWork(connection -> {
            try (var stmt = connection.prepareCall("EXEC get_forum_detail ?")) {
                stmt.setInt(1, forumId);

                boolean hasResult = stmt.execute();

                ForumResult result = new ForumResult();

                // 1) Forum info
                if (hasResult) {
                    try (var rs = stmt.getResultSet()) {
                        if (rs.next()) {
                            result.forumId = rs.getInt("ForumId");
                            result.name = rs.getString("ForumName");
                            result.description = rs.getString("Description");
                            result.courseId = rs.getInt("CourseId");
                        }
                    }
                }

                // 2) Move to next result set (Posts)
                if (stmt.getMoreResults()) {
                    try (var rs = stmt.getResultSet()) {
                        while (rs.next()) {
                            result.posts.add(new ForumPostResult(
                                    rs.getInt("PostId"),
                                    rs.getString("Title"),
                                    rs.getString("Content"),
                                    rs.getString("CreatedAt"),
                                    rs.getInt("UserId"),
                                    rs.getString("UserName"),
                                    rs.getInt("ReplyCount")));
                        }
                    }
                }

                return result;
            }
        });
    }
}
