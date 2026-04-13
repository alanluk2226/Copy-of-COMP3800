package com.onlinecourse.project.controller;

import com.onlinecourse.project.model.Role;
import com.onlinecourse.project.model.User;
import com.onlinecourse.project.service.UserManagementService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/teacher/users")
@PreAuthorize("hasRole('TEACHER')")
@RequiredArgsConstructor
public class UserManagementController {

    private final UserManagementService userManagementService;

    @GetMapping
    public String listUsers(Model model) {
        model.addAttribute("users", userManagementService.getAllUsers());
        return "admin/users";
    }

    @GetMapping("/add")
    public String addUserForm(Model model) {
        model.addAttribute("roles", Role.values());
        return "admin/user-form";
    }

    @PostMapping("/add")
    public String addUser(@RequestParam String username,
                          @RequestParam String password,
                          @RequestParam String fullName,
                          @RequestParam String email,
                          @RequestParam(required = false) String phone,
                          @RequestParam Role role,
                          RedirectAttributes ra) {
        try {
            userManagementService.registerUser(username, password, fullName, email, phone, role);
            ra.addFlashAttribute("success", "User created successfully.");
        } catch (RuntimeException e) {
            ra.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/teacher/users";
    }

    @GetMapping("/{id}/edit")
    public String editUserForm(@PathVariable Long id, Model model) {
        model.addAttribute("user", userManagementService.getUserById(id));
        model.addAttribute("roles", Role.values());
        return "admin/user-edit";
    }

    @PostMapping("/{id}/edit")
    public String editUser(@PathVariable Long id,
                           @RequestParam String username,
                           @RequestParam String fullName,
                           @RequestParam String email,
                           @RequestParam(required = false) String phone,
                           @RequestParam Role role,
                           @RequestParam(required = false) String newPassword,
                           RedirectAttributes ra) {
        try {
            userManagementService.adminUpdateUser(id, username, fullName, email, phone, role, newPassword);
            ra.addFlashAttribute("success", "User updated.");
        } catch (RuntimeException e) {
            ra.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/teacher/users";
    }

    @PostMapping("/{id}/delete")
    public String deleteUser(@PathVariable Long id, RedirectAttributes ra) {
        userManagementService.deleteUser(id);
        ra.addFlashAttribute("success", "User deleted.");
        return "redirect:/teacher/users";
    }

    @PostMapping("/{id}/toggle")
    public String toggleStatus(@PathVariable Long id, RedirectAttributes ra) {
        userManagementService.toggleUserStatus(id);
        ra.addFlashAttribute("success", "User status updated.");
        return "redirect:/teacher/users";
    }
}
