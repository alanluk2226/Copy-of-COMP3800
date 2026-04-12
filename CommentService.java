package com.yourapp.service;

import com.yourapp.dto.CommentDTO;
import com.yourapp.entity.Comment;
import com.yourapp.entity.User;
import com.yourapp.repository.CommentRepository;
import com.yourapp.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CommentService {

    private final CommentRepository commentRepository;
    private final UserRepository userRepository;

    // --- Read ---

    public List<CommentDTO> getCommentsByLecture(Long lectureId) {
        return commentRepository.findByLectureIdOrderByCreatedAtAsc(lectureId)
                .stream().map(this::toDTO).collect(Collectors.toList());
    }

    public List<CommentDTO> getCommentsByPoll(Long pollId) {
        return commentRepository.findByPollIdOrderByCreatedAtAsc(pollId)
                .stream().map(this::toDTO).collect(Collectors.toList());
    }

    // Comment history for a specific user
    public List<CommentDTO> getCommentsByUser(Long userId) {
        return commentRepository.findByAuthorIdOrderByCreatedAtDesc(userId)
                .stream().map(this::toDTO).collect(Collectors.toList());
    }

    // --- Write ---

    @Transactional
    public CommentDTO addCommentToLecture(Long lectureId, String content, String username) {
        User author = findUser(username);
        Comment comment = Comment.builder()
                .content(content)
                .author(author)
                .lectureId(lectureId)
                .build();
        return toDTO(commentRepository.save(comment));
    }

    @Transactional
    public CommentDTO addCommentToPoll(Long pollId, String content, String username) {
        User author = findUser(username);
        Comment comment = Comment.builder()
                .content(content)
                .author(author)
                .pollId(pollId)
                .build();
        return toDTO(commentRepository.save(comment));
    }

    // --- Delete (teacher only — enforced at controller level) ---

    @Transactional
    public void deleteComment(Long commentId) {
        commentRepository.findById(commentId)
                .orElseThrow(() -> new RuntimeException("Comment not found: " + commentId));
        commentRepository.deleteById(commentId);
    }

    // --- Helpers ---

    private User findUser(String username) {
        return userRepository.findByUsername(username)
                .orElseThrow(() -> new RuntimeException("User not found: " + username));
    }

    private CommentDTO toDTO(Comment c) {
        return CommentDTO.builder()
                .id(c.getId())
                .content(c.getContent())
                .authorUsername(c.getAuthor().getUsername())
                .authorId(c.getAuthor().getId())
                .lectureId(c.getLectureId())
                .pollId(c.getPollId())
                .createdAt(c.getCreatedAt())
                .build();
    }
}
