package com.onlinecourse.project.controller;

import com.onlinecourse.project.model.CourseMaterial;
import com.onlinecourse.project.model.Lecture;
import com.onlinecourse.project.model.User;
import com.onlinecourse.project.service.CommentService;
import com.onlinecourse.project.service.LectureService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.IOException;

@Controller
@RequiredArgsConstructor
public class LectureController {

    private final LectureService lectureService;
    private final CommentService commentService;

    // ── View lecture page ──────────────────────────────────────────────
    @GetMapping("/lectures/{id}")
    public String viewLecture(@PathVariable Long id, Model model) {
        Lecture lecture = lectureService.getLectureById(id);
        model.addAttribute("lecture", lecture);
        model.addAttribute("materials", lectureService.getMaterials(id));
        model.addAttribute("comments", commentService.getCommentsByLecture(id));
        model.addAttribute("lectureId", id);
        return "lecture/view";
    }

    // ── Teacher: Add lecture form ──────────────────────────────────────
    @GetMapping("/teacher/lectures/add")
    @PreAuthorize("hasRole('TEACHER')")
    public String addLectureForm() {
        return "lecture/add";
    }

    @PostMapping("/teacher/lectures/add")
    @PreAuthorize("hasRole('TEACHER')")
    public String addLecture(@RequestParam String title,
                             @RequestParam String summary,
                             @RequestParam(value = "files", required = false) MultipartFile[] files,
                             RedirectAttributes ra) {
        Lecture lecture = lectureService.createLecture(title, summary);
        if (files != null && files.length > 0) {
            try {
                lectureService.uploadFiles(lecture.getId(), files);
            } catch (IOException e) {
                ra.addFlashAttribute("error", "Lecture created but file upload failed: " + e.getMessage());
                return "redirect:/lectures/" + lecture.getId();
            }
        }
        ra.addFlashAttribute("success", "Lecture created successfully.");
        return "redirect:/lectures/" + lecture.getId();
    }

    // ── Teacher: Edit lecture ──────────────────────────────────────────
    @GetMapping("/teacher/lectures/{id}/edit")
    @PreAuthorize("hasRole('TEACHER')")
    public String editLectureForm(@PathVariable Long id, Model model) {
        model.addAttribute("lecture", lectureService.getLectureById(id));
        return "lecture/edit";
    }

    @PostMapping("/teacher/lectures/{id}/edit")
    @PreAuthorize("hasRole('TEACHER')")
    public String editLecture(@PathVariable Long id,
                              @RequestParam String title,
                              @RequestParam String summary,
                              @RequestParam(value = "files", required = false) MultipartFile[] files,
                              RedirectAttributes ra) {
        lectureService.updateLecture(id, title, summary);
        if (files != null && files.length > 0) {
            try {
                lectureService.uploadFiles(id, files);
            } catch (IOException e) {
                ra.addFlashAttribute("error", "Lecture updated but file upload failed: " + e.getMessage());
                return "redirect:/lectures/" + id;
            }
        }
        ra.addFlashAttribute("success", "Lecture updated.");
        return "redirect:/lectures/" + id;
    }

    // ── Teacher: Delete lecture ────────────────────────────────────────
    @PostMapping("/teacher/lectures/{id}/delete")
    @PreAuthorize("hasRole('TEACHER')")
    public String deleteLecture(@PathVariable Long id, RedirectAttributes ra) {
        lectureService.deleteLecture(id);
        ra.addFlashAttribute("success", "Lecture deleted.");
        return "redirect:/";
    }

    // ── Teacher: Upload files (batch) ──────────────────────────────────
    @GetMapping("/teacher/lectures/{id}/upload")
    @PreAuthorize("hasRole('TEACHER')")
    public String uploadForm(@PathVariable Long id, Model model) {
        model.addAttribute("lecture", lectureService.getLectureById(id));
        model.addAttribute("materials", lectureService.getMaterials(id));
        return "lecture/upload";
    }

    @PostMapping("/teacher/lectures/{id}/upload")
    @PreAuthorize("hasRole('TEACHER')")
    public String uploadFiles(@PathVariable Long id,
                              @RequestParam("files") MultipartFile[] files,
                              RedirectAttributes ra) {
        try {
            lectureService.uploadFiles(id, files);
            ra.addFlashAttribute("success", "Files uploaded successfully.");
        } catch (IOException e) {
            ra.addFlashAttribute("error", "Upload failed: " + e.getMessage());
        }
        return "redirect:/teacher/lectures/" + id + "/upload";
    }

    // ── Download material ──────────────────────────────────────────────
    @GetMapping("/lectures/materials/{materialId}/download")
    public ResponseEntity<byte[]> downloadMaterial(@PathVariable Long materialId) {
        CourseMaterial m = lectureService.getMaterialById(materialId);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + m.getFileName() + "\"")
                .contentType(MediaType.parseMediaType(
                        m.getContentType() != null ? m.getContentType() : "application/octet-stream"))
                .body(m.getFileData());
    }

    // ── Teacher: Delete material ───────────────────────────────────────
    @PostMapping("/teacher/lectures/materials/{materialId}/delete")
    @PreAuthorize("hasRole('TEACHER')")
    public String deleteMaterial(@PathVariable Long materialId,
                                 @RequestParam Long lectureId,
                                 RedirectAttributes ra) {
        lectureService.deleteMaterial(materialId);
        ra.addFlashAttribute("success", "File deleted.");
        return "redirect:/lectures/" + lectureId;
    }

    // ── Comments ───────────────────────────────────────────────────────
    @PostMapping("/lectures/{id}/comments")
    @PreAuthorize("isAuthenticated()")
    public String addComment(@PathVariable Long id,
                             @RequestParam String content,
                             @AuthenticationPrincipal User user) {
        commentService.addCommentToLecture(id, content, user.getUsername());
        return "redirect:/lectures/" + id;
    }
}
