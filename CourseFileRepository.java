package com.yourapp.repository;

import com.yourapp.entity.CourseFile;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CourseFileRepository extends JpaRepository<CourseFile, Long> {

    List<CourseFile> findByLectureIdOrderByUploadedAtAsc(Long lectureId);
}
