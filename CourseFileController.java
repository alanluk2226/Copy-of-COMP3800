package com.yourapp.controller;

import com.yourapp.entity.CourseFile;
import com.yourapp.service.CourseFileService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.IOException;

@Controller
@RequiredArgsConstructor
public class CourseFileController {

    private final CourseFileService courseFileService;

    // ----------------------------------------------------------------
    // Show batch upload form (teacher only)
    // ----------------------------------------------------------------
    @GetMapping("/lectures/{lectureId}/files/upload")
    @PreAuthorize("hasRole('TEACHER')")
    public String showUploadForm(@PathVariable Long lectureId, Model model) {
        model.addAttribute("lectureId", lectureId);
        model.addAttribute("existingFiles", courseFileService.getFilesForLecture(lectureId));
        return "batch-upload"; // resolves to /WEB-INF/views/batch-upload.jsp
    }

    // ----------------------------------------------------------------
    // Handle batch file upload (teacher only)
    // ----------------------------------------------------------------
    @PostMapping("/lectures/{lectureId}/files/upload")
    @PreAuthorize("hasRole('TEACHER')")
    public String handleUpload(@PathVariable Long lectureId,
                               @RequestParam("files") MultipartFile[] files,
                               @AuthenticationPrincipal UserDetails user,
                               RedirectAttributes redirectAttributes) {
        try {
            courseFileService.uploadFiles(lectureId, files, user.getUsername());
            redirectAttributes.addFlashAttribute("successMessage",
                    files.length + " file(s) uploaded successfully.");
        } catch (IOException e) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Upload failed: " + e.getMessage());
        }
        return "redirect:/lectures/" + lectureId + "/files/upload";
    }

    // ----------------------------------------------------------------
    // Download a file
    // ----------------------------------------------------------------
    @GetMapping("/files/{fileId}/download")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<byte[]> downloadFile(@PathVariable Long fileId) {
        CourseFile file = courseFileService.getFile(fileId);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        "attachment; filename=\"" + file.getFileName() + "\"")
                .contentType(MediaType.parseMediaType(file.getContentType()))
                .body(file.getData());
    }

    // ----------------------------------------------------------------
    // Delete a file (teacher only)
    // ----------------------------------------------------------------
    @PostMapping("/files/{fileId}/delete")
    @PreAuthorize("hasRole('TEACHER')")
    public String deleteFile(@PathVariable Long fileId,
                             @RequestParam Long lectureId,
                             RedirectAttributes redirectAttributes) {
        courseFileService.deleteFile(fileId);
        redirectAttributes.addFlashAttribute("successMessage", "File deleted.");
        return "redirect:/lectures/" + lectureId + "/files/upload";
    }
}
