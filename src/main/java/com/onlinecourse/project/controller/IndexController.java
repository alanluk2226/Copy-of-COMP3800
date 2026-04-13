package com.onlinecourse.project.controller;

import com.onlinecourse.project.service.LectureService;
import com.onlinecourse.project.service.PollService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
@RequiredArgsConstructor
public class IndexController {

    private final LectureService lectureService;
    private final PollService pollService;

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("courseName", "COMP S380F – Web Application Development");
        model.addAttribute("courseDescription",
            "This course covers the design and development of modern web applications using Jakarta EE, " +
            "Spring Boot, Spring MVC, Spring Security, JSP/JSTL, and H2 database. " +
            "Students will build full-stack web applications with authentication, file management, and interactive features.");
        model.addAttribute("lectures", lectureService.getAllLectures());
        model.addAttribute("polls", pollService.getAllPolls());
        return "index";
    }
}
