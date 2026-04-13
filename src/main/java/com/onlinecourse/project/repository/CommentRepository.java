package com.onlinecourse.project.repository;

import com.onlinecourse.project.model.Comment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CommentRepository extends JpaRepository<Comment, Long> {
    List<Comment> findByLectureIdOrderByCreatedAtAsc(Long lectureId);
    List<Comment> findByPollIdOrderByCreatedAtAsc(Long pollId);
    List<Comment> findByAuthorIdOrderByCreatedAtDesc(Long userId);
}
