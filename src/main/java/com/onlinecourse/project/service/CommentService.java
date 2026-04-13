package com.onlinecourse.project.service;

import com.onlinecourse.project.model.Comment;
import com.onlinecourse.project.model.User;
import com.onlinecourse.project.repository.CommentRepository;
import com.onlinecourse.project.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CommentService {

    private final CommentRepository commentRepository;
    private final UserRepository userRepository;

    public List<Comment> getCommentsByLecture(Long lectureId) {
        return commentRepository.findByLectureIdOrderByCreatedAtAsc(lectureId);
    }

    public List<Comment> getCommentsByPoll(Long pollId) {
        return commentRepository.findByPollIdOrderByCreatedAtAsc(pollId);
    }

    public List<Comment> getCommentsByUser(Long userId) {
        return commentRepository.findByAuthorIdOrderByCreatedAtDesc(userId);
    }

    @Transactional
    public void addCommentToLecture(Long lectureId, String content, String username) {
        User author = findUser(username);
        Comment comment = new Comment();
        comment.setContent(content);
        comment.setAuthor(author);
        comment.setLectureId(lectureId);
        commentRepository.save(comment);
    }

    @Transactional
    public void addCommentToPoll(Long pollId, String content, String username) {
        User author = findUser(username);
        Comment comment = new Comment();
        comment.setContent(content);
        comment.setAuthor(author);
        comment.setPollId(pollId);
        commentRepository.save(comment);
    }

    @Transactional
    public void deleteComment(Long commentId) {
        commentRepository.deleteById(commentId);
    }

    private User findUser(String username) {
        return userRepository.findByUsername(username)
                .orElseThrow(() -> new RuntimeException("User not found: " + username));
    }
}
