package com.onlinecourse.project.controller;

import com.onlinecourse.project.model.User;
import com.onlinecourse.project.service.CommentService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequiredArgsConstructor
public class CommentController {

    private final CommentService commentService;

    // ── Comment history ────────────────────────────────────────────────
    @GetMapping("/comments/history")
    public String commentHistory(@AuthenticationPrincipal User user, Model model) {
        model.addAttribute("comments", commentService.getCommentsByUser(user.getId()));
        return "comment-history";
    }

    // ── Teacher: Delete comment ────────────────────────────────────────
    @PostMapping("/teacher/comments/{id}/delete")
    @PreAuthorize("hasRole('TEACHER')")
    public String deleteComment(@PathVariable Long id,
                                @RequestParam(required = false) Long lectureId,
                                @RequestParam(required = false) Long pollId) {
        commentService.deleteComment(id);
        if (lectureId != null) return "redirect:/lectures/" + lectureId;
        if (pollId != null)    return "redirect:/polls/" + pollId;
        return "redirect:/";
    }
}
