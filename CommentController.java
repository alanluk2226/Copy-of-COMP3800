package com.yourapp.controller;

import com.yourapp.dto.CommentDTO;
import com.yourapp.service.CommentService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class CommentController {

    private final CommentService commentService;

    // ----------------------------------------------------------------
    // Add comment to a lecture page
    // ----------------------------------------------------------------
    @PostMapping("/lectures/{lectureId}/comments")
    @PreAuthorize("isAuthenticated()")
    public String addLectureComment(@PathVariable Long lectureId,
                                    @RequestParam String content,
                                    @AuthenticationPrincipal UserDetails user) {
        commentService.addCommentToLecture(lectureId, content, user.getUsername());
        return "redirect:/lectures/" + lectureId;
    }

    // ----------------------------------------------------------------
    // Add comment to a poll page
    // ----------------------------------------------------------------
    @PostMapping("/polls/{pollId}/comments")
    @PreAuthorize("isAuthenticated()")
    public String addPollComment(@PathVariable Long pollId,
                                 @RequestParam String content,
                                 @AuthenticationPrincipal UserDetails user) {
        commentService.addCommentToPoll(pollId, content, user.getUsername());
        return "redirect:/polls/" + pollId;
    }

    // ----------------------------------------------------------------
    // Delete a comment (teacher only)
    // ----------------------------------------------------------------
    @PostMapping("/comments/{commentId}/delete")
    @PreAuthorize("hasRole('TEACHER')")
    public String deleteComment(@PathVariable Long commentId,
                                @RequestParam(required = false) Long lectureId,
                                @RequestParam(required = false) Long pollId) {
        commentService.deleteComment(commentId);
        if (lectureId != null) return "redirect:/lectures/" + lectureId;
        if (pollId != null)    return "redirect:/polls/" + pollId;
        return "redirect:/";
    }

    // ----------------------------------------------------------------
    // Comment history page — any logged-in user sees their own history
    // ----------------------------------------------------------------
    @GetMapping("/comments/history")
    @PreAuthorize("isAuthenticated()")
    public String commentHistory(@AuthenticationPrincipal UserDetails userDetails,
                                 Model model) {
        // Cast to your User entity to get the ID
        com.yourapp.entity.User user = (com.yourapp.entity.User) userDetails;
        List<CommentDTO> history = commentService.getCommentsByUser(user.getId());
        model.addAttribute("comments", history);
        model.addAttribute("pageTitle", "My Comment History");
        return "comment-history"; // resolves to /WEB-INF/views/comment-history.jsp
    }
}
