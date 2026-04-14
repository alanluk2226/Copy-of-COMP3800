package com.onlinecourse.project.controller;

import com.onlinecourse.project.model.Poll;
import com.onlinecourse.project.model.User;
import com.onlinecourse.project.model.Vote;
import com.onlinecourse.project.service.CommentService;
import com.onlinecourse.project.service.PollService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class PollController {

    private final PollService pollService;
    private final CommentService commentService;

    // ── View poll ──────────────────────────────────────────────────────
    @GetMapping("/polls/{id}")
    public String viewPoll(@PathVariable Long id,
                           @AuthenticationPrincipal User user,
                           Model model) {
        Poll poll = pollService.getPollById(id);
        model.addAttribute("poll", poll);
        model.addAttribute("comments", commentService.getCommentsByPoll(id));
        model.addAttribute("pollId", id);
        if (user != null) {
            Vote userVote = pollService.getUserVoteForPoll(user.getId(), id);
            model.addAttribute("userVote", userVote);
        }
        return "poll/view";
    }

    // ── Vote ───────────────────────────────────────────────────────────
    @PostMapping("/polls/{id}/vote")
    @PreAuthorize("isAuthenticated()")
    public String vote(@PathVariable Long id,
                       @RequestParam Long optionId,
                       @AuthenticationPrincipal User user,
                       RedirectAttributes ra) {
        pollService.saveOrUpdateVote(user.getUsername(), id, optionId);
        ra.addFlashAttribute("success", "Your vote has been recorded.");
        return "redirect:/polls/" + id;
    }

    // ── Comments ───────────────────────────────────────────────────────
    @PostMapping("/polls/{id}/comments")
    @PreAuthorize("isAuthenticated()")
    public String addComment(@PathVariable Long id,
                             @RequestParam String content,
                             @AuthenticationPrincipal User user) {
        commentService.addCommentToPoll(id, content, user.getUsername());
        return "redirect:/polls/" + id;
    }

    // ── Teacher: Create poll form ──────────────────────────────────────
    @GetMapping("/teacher/polls/add")
    @PreAuthorize("hasRole('TEACHER')")
    public String addPollForm() {
        return "poll/add";
    }

    @PostMapping("/teacher/polls/add")
    @PreAuthorize("hasRole('TEACHER')")
    public String addPoll(@RequestParam String question,
                          @RequestParam String option1,
                          @RequestParam String option2,
                          @RequestParam String option3,
                          @RequestParam String option4,
                          @RequestParam String option5,
                          RedirectAttributes ra) {
        pollService.createPoll(question, List.of(option1, option2, option3, option4, option5));
        ra.addFlashAttribute("success", "Poll created successfully.");
        return "redirect:/";
    }

    // ── Teacher: Delete poll ───────────────────────────────────────────
    @PostMapping("/teacher/polls/{id}/delete")
    @PreAuthorize("hasRole('TEACHER')")
    public String deletePoll(@PathVariable Long id, RedirectAttributes ra) {
        pollService.deletePoll(id);
        ra.addFlashAttribute("success", "Poll deleted.");
        return "redirect:/";
    }

    // ── Voting history ─────────────────────────────────────────────────
    @GetMapping("/votes/history")
    public String votingHistory(@AuthenticationPrincipal User user, Model model) {
        model.addAttribute("votes", pollService.getVotesByUser(user.getId()));
        return "vote-history";
    }
}
