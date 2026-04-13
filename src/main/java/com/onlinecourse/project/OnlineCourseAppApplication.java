package com.onlinecourse.project;

import com.onlinecourse.project.model.*;
import com.onlinecourse.project.repository.*;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.core.io.ClassPathResource;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.List;

@SpringBootApplication
public class OnlineCourseAppApplication {

    public static void main(String[] args) {
        SpringApplication.run(OnlineCourseAppApplication.class, args);
    }

    @Bean
    CommandLineRunner seedData(UserRepository userRepo,
                               LectureRepository lectureRepo,
                               PollRepository pollRepo,
                               PollOptionRepository optionRepo,
                               CourseMaterialRepository materialRepo,
                               PasswordEncoder passwordEncoder) {
        return args -> {
            // Seed users only if DB is empty
            if (userRepo.count() == 0) {
                User teacher = new User();
                teacher.setUsername("teacher");
                teacher.setPassword(passwordEncoder.encode("teacher123"));
                teacher.setFullName("Dr. Chan");
                teacher.setEmail("teacher@course.hk");
                teacher.setPhone("12345678");
                teacher.setRole(Role.TEACHER);
                teacher.setEnabled(true);
                userRepo.save(teacher);

                User student1 = new User();
                student1.setUsername("student1");
                student1.setPassword(passwordEncoder.encode("student123"));
                student1.setFullName("Alice Wong");
                student1.setEmail("alice@course.hk");
                student1.setPhone("87654321");
                student1.setRole(Role.STUDENT);
                student1.setEnabled(true);
                userRepo.save(student1);

                User student2 = new User();
                student2.setUsername("student2");
                student2.setPassword(passwordEncoder.encode("student123"));
                student2.setFullName("Bob Lee");
                student2.setEmail("bob@course.hk");
                student2.setPhone("98765432");
                student2.setRole(Role.STUDENT);
                student2.setEnabled(true);
                userRepo.save(student2);
            }

            // Seed lectures only if DB is empty
            if (lectureRepo.count() == 0) {
                Lecture l1 = new Lecture();
                l1.setTitle("Lecture 1: Introduction to Web Applications");
                l1.setSummary("This lecture covers the fundamentals of web application development, including client-server architecture, HTTP protocol, and an overview of Jakarta EE technologies.");
                lectureRepo.save(l1);

                Lecture l2 = new Lecture();
                l2.setTitle("Lecture 2: Spring MVC and Spring Boot");
                l2.setSummary("Deep dive into Spring MVC framework, DispatcherServlet, controllers, view resolvers, and how Spring Boot simplifies configuration with auto-configuration and embedded servers.");
                lectureRepo.save(l2);

                Lecture l3 = new Lecture();
                l3.setTitle("Lecture 3: Spring Security and Authentication");
                l3.setSummary("Covers Spring Security architecture, form-based login, role-based access control, CSRF protection, and securing REST endpoints with method-level security.");
                lectureRepo.save(l3);
            }

            // Seed Lecture 1 PDF if not already uploaded
            if (materialRepo.count() == 0) {
                lectureRepo.findById(1L).ifPresent(lecture -> {
                    try {
                        ClassPathResource res = new ClassPathResource("static/Lecture1.pdf");
                        if (res.exists()) {
                            CourseMaterial m = new CourseMaterial();
                            m.setLecture(lecture);
                            m.setFileName("Lecture 1 update.pdf");
                            m.setContentType("application/pdf");
                            m.setFileData(res.getInputStream().readAllBytes());
                            materialRepo.save(m);
                        }
                    } catch (Exception e) {
                        System.err.println("Could not seed Lecture 1 PDF: " + e.getMessage());
                    }
                });
            }

            // Seed polls only if DB is empty
            if (pollRepo.count() == 0) {
                Poll p1 = new Poll();
                p1.setQuestion("Which topic should be introduced in the next class?");
                pollRepo.save(p1);
                List<String> opts1 = List.of(
                    "RESTful API Design",
                    "Microservices Architecture",
                    "Docker and Containerization",
                    "GraphQL",
                    "WebSockets and Real-time Apps"
                );
                for (String text : opts1) {
                    PollOption opt = new PollOption();
                    opt.setOptionText(text);
                    opt.setPoll(p1);
                    optionRepo.save(opt);
                }

                Poll p2 = new Poll();
                p2.setQuestion("How would you rate the difficulty of the course so far?");
                pollRepo.save(p2);
                List<String> opts2 = List.of(
                    "Very Easy",
                    "Easy",
                    "Moderate",
                    "Difficult",
                    "Very Difficult"
                );
                for (String text : opts2) {
                    PollOption opt = new PollOption();
                    opt.setOptionText(text);
                    opt.setPoll(p2);
                    optionRepo.save(opt);
                }
            }
        };
    }
}
