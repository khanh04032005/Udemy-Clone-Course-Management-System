package com.github.udemy.service;

import com.github.udemy.domain.dto.PostSearchResult;
import com.github.udemy.domain.dto.ReplyResponse;
import com.github.udemy.repository.PostRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Service
@Transactional
public class PostService {

    private final PostRepository postRepository;

    public PostService(PostRepository postRepository) {
        this.postRepository = postRepository;
    }

    public List<PostSearchResult> searchPosts(int courseId, String keyword, String sortType) {
        if (sortType == null || sortType.isBlank()) {
            sortType = "newest";
        }
        List<Object[]> rows = postRepository.searchPostsRaw(courseId, keyword, sortType);
        List<PostSearchResult> result = new ArrayList<>();

        for (Object[] row : rows) {
            Integer postId = (Integer) row[0];
            int forumId = (int) row[1];
            String forumName = (String) row[2];
            int userId = (int) row[3];
            String userName = (String) row[4];
            String title = (String) row[5];
            String content = (String) row[6];
            Timestamp ts = (Timestamp) row[7];
            LocalDateTime createdAt = ts.toLocalDateTime();
            Long replyCount = ((Number) row[8]).longValue();

            result.add(new PostSearchResult(
                    postId, forumId, forumName,
                    userId, userName,
                    title, content,
                    createdAt, replyCount));
        }
        return result;
    }

    public int addPost(int forumId, int userId, String title, String content) {
        return postRepository.addPost(forumId, userId, title, content);
    }

    public void updatePost(Integer postId, int forumId, String title, String content) {
        postRepository.updatePost(postId, forumId, title, content);
    }

    public void deletePost(Integer postId, int forumId) {
        postRepository.deletePost(postId, forumId);
    }

    public void addReply(int postId, int forumId, int userId, String content) {
        postRepository.addReply(postId, forumId, userId, content);
    }

    public void deleteReply(int replyId, int postId, int forumId) {
        postRepository.deleteReply(replyId, postId, forumId);
    }

    public List<ReplyResponse> getReplies(int postId, int forumId) {
        List<Object[]> rows = postRepository.getReplies(postId, forumId);

        List<ReplyResponse> list = new ArrayList<>();
        for (Object[] r : rows) {
            list.add(new ReplyResponse(
                    (int) r[0], // replyId
                    (int) r[1], // postId
                    (int) r[2], // forumId
                    (int) r[3], // userId
                    (String) r[4], // userName
                    (String) r[5], // content
                    r[6].toString() // time
            ));
        }

        return list;
    }
}
