package com.onlinecourse.project.service;

import com.onlinecourse.project.model.CourseMaterial;
import com.onlinecourse.project.model.Lecture;
import com.onlinecourse.project.repository.CourseMaterialRepository;
import com.onlinecourse.project.repository.LectureRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;

@Service
@RequiredArgsConstructor
public class LectureService {

    private final LectureRepository lectureRepository;
    private final CourseMaterialRepository materialRepository;

    public List<Lecture> getAllLectures() {
        return lectureRepository.findAll();
    }

    public Lecture getLectureById(Long id) {
        return lectureRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Lecture not found: " + id));
    }

    @Transactional
    public Lecture createLecture(String title, String summary) {
        Lecture lecture = new Lecture();
        lecture.setTitle(title);
        lecture.setSummary(summary);
        return lectureRepository.save(lecture);
    }

    @Transactional
    public Lecture updateLecture(Long id, String title, String summary) {
        Lecture lecture = getLectureById(id);
        lecture.setTitle(title);
        lecture.setSummary(summary);
        return lectureRepository.save(lecture);
    }

    @Transactional
    public void deleteLecture(Long id) {
        lectureRepository.deleteById(id);
    }

    public List<CourseMaterial> getMaterials(Long lectureId) {
        return materialRepository.findByLectureId(lectureId);
    }

    public CourseMaterial getMaterialById(Long id) {
        return materialRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Material not found: " + id));
    }

    @Transactional
    public void uploadFiles(Long lectureId, MultipartFile[] files) throws IOException {
        Lecture lecture = getLectureById(lectureId);
        for (MultipartFile file : files) {
            if (file.isEmpty()) continue;
            CourseMaterial material = new CourseMaterial();
            material.setLecture(lecture);
            material.setFileName(file.getOriginalFilename());
            material.setContentType(file.getContentType());
            material.setFileData(file.getBytes());
            materialRepository.save(material);
        }
    }

    @Transactional
    public void deleteMaterial(Long materialId) {
        materialRepository.deleteById(materialId);
    }
}
