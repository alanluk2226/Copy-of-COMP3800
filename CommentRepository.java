package com.yourapp.repository;

import com.yourapp.entity.Comment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CommentRepository extends JpaRepository<Comment, Long> {

    List<Comment> findByLectureIdOrderByCreatedAtAsc(Long lectureId);

    List<Comment> findByPollIdOrderByCreatedAtAsc(Long pollId);

    // For comment history page — all comments by a specific user
    List<Comment> findByAuthorIdOrderByCreatedAtDesc(Long userId);
}
