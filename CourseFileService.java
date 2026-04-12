package com.yourapp.service;

import com.yourapp.entity.CourseFile;
import com.yourapp.entity.User;
import com.yourapp.repository.CourseFileRepository;
import com.yourapp.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;

@Service
@RequiredArgsConstructor
public class CourseFileService {

    private final CourseFileRepository courseFileRepository;
    private final UserRepository userRepository;

    public List<CourseFile> getFilesForLecture(Long lectureId) {
        return courseFileRepository.findByLectureIdOrderByUploadedAtAsc(lectureId);
    }

    // Batch upload: accepts multiple files for one lecture
    @Transactional
    public void uploadFiles(Long lectureId, MultipartFile[] files, String uploaderUsername) throws IOException {
        User uploader = userRepository.findByUsername(uploaderUsername)
                .orElseThrow(() -> new RuntimeException("User not found: " + uploaderUsername));

        for (MultipartFile file : files) {
            if (file.isEmpty()) continue;

            CourseFile courseFile = CourseFile.builder()
                    .fileName(file.getOriginalFilename())
                    .contentType(file.getContentType())
                    .data(file.getBytes())
                    .lectureId(lectureId)
                    .uploadedBy(uploader)
                    .build();

            courseFileRepository.save(courseFile);
        }
    }

    // Download a single file by its ID
    public CourseFile getFile(Long fileId) {
        return courseFileRepository.findById(fileId)
                .orElseThrow(() -> new RuntimeException("File not found: " + fileId));
    }

    @Transactional
    public void deleteFile(Long fileId) {
        courseFileRepository.findById(fileId)
                .orElseThrow(() -> new RuntimeException("File not found: " + fileId));
        courseFileRepository.deleteById(fileId);
    }
}
