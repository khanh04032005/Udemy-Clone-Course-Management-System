package com.github.udemy.controller;

import com.github.udemy.domain.dto.UpdatePostRequest;
import com.github.udemy.domain.dto.AddPostRequest;
import com.github.udemy.domain.dto.CreateReplyRequest;
import com.github.udemy.domain.dto.PostSearchResult;
import com.github.udemy.service.PostService;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/posts")
public class PostController {

    private final PostService postService;

    public PostController(PostService postService) {
        this.postService = postService;
    }

    @GetMapping("/search")
    public List<PostSearchResult> searchPosts(
            @RequestParam(required = true) int courseId,
            @RequestParam(required = true) String keyword,
            @RequestParam(defaultValue = "newest") String sortType) {
        return postService.searchPosts(courseId, keyword, sortType);
    }

    @PostMapping("/add")
    public ResponseEntity<?> addPost(@RequestBody AddPostRequest req) {

        int newPostId = postService.addPost(
                req.getForumId(),
                req.getUserId(),
                req.getTitle(),
                req.getContent());

        return ResponseEntity.ok(Map.of(
                "message", "Post added successfully",
                "postId", newPostId));
    }

    @PutMapping("/update")
    public String updatePost(@RequestBody UpdatePostRequest req) {
        postService.updatePost(req.getPostId(), req.getForumId(), req.getTitle(), req.getContent());
        return "Post updated successfully";
    }

    @DeleteMapping("/delete")
    public String deletePost(
            @RequestParam Integer postId,
            @RequestParam int forumId) {
        postService.deletePost(postId, forumId);
        return "Post deleted successfully";
    }

    @PostMapping("/reply")
    public ResponseEntity<?> addReply(@RequestBody CreateReplyRequest req) {
        postService.addReply(req.getPostId(), req.getForumId(), req.getUserId(), req.getContent());
        return ResponseEntity.ok("Reply added");
    }

    @DeleteMapping("/reply")
    public ResponseEntity<?> deleteReply(
            @RequestParam int replyId,
            @RequestParam int postId,
            @RequestParam int forumId) {
        postService.deleteReply(replyId, postId, forumId);
        return ResponseEntity.ok("Reply deleted");
    }

    @GetMapping("/{postId}/replies")
    public ResponseEntity<?> getReplies(
            @PathVariable int postId,
            @RequestParam int forumId) {

        return ResponseEntity.ok(
                postService.getReplies(postId, forumId));
    }
}
