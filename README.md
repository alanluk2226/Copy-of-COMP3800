# COMP S380F – Online Course Web Application

A full-stack web application built with Spring Boot, Spring MVC, Spring Security, JSP/JSTL, and H2 database. Developed as a group project for COMP S380F / COMP 3800SEF Web Application Development.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | Java 17, Spring Boot 3.2.5, Spring MVC, Spring Security |
| View | JSP, JSTL, EL (Jakarta EE) |
| Database | H2 (file-based, embedded) |
| ORM | Spring Data JPA / Hibernate |
| Frontend | Bootstrap 5.3, Bootstrap Icons |
| Build | Gradle 8.7 |

---

## Features

### Basic Features
- **Index page** — course name, description, list of lectures and MC polls
- **Lecture pages** — title, summary, downloadable course materials, comments
- **Poll pages** — poll question, exactly 5 MC options, live vote counts with progress bars, comments
- **Registration & Login** — username, password, full name, email, phone number
- **Role-based access control**
  - Guests: read index page only (lecture/poll pages are read-only viewable)
  - Students: read all pages, post comments, vote in polls, edit own profile (except username and email)
  - Teachers: full CRUD on lectures, polls, users, materials, and comments

### Additional Features
1. **Voting history** — `/votes/history` shows all polls a user has voted in with their selected option
2. **Comment history** — `/comments/history` shows all comments posted by the logged-in user
3. **Batch file upload** — teachers can upload multiple lecture note files at once
4. **Multiple languages** — English / 繁體中文 toggle button on every page (cookie-based, no translation service)

---

## Default Accounts

| Role | Username | Password |
|---|---|---|
| Teacher | `teacher` | `teacher123` |
| Student | `student1` | `student123` |
| Student | `student2` | `student123` |

---

## Getting Started

### Prerequisites
- Java 17+
- IntelliJ IDEA (recommended)

### Run
1. Open the project in IntelliJ IDEA
2. Let Gradle sync dependencies
3. Run `OnlineCourseAppApplication.java`
4. Open `http://localhost:8080` in your browser

The H2 database is file-based and stored at `data/coursedb.mv.db`. Seed data (users, lectures, polls) is loaded automatically on first run.

### H2 Console
Access the database browser at `http://localhost:8080/h2-console`

```
JDBC URL:  jdbc:h2:file:./data/coursedb
Username:  sa
Password:  (leave blank)
```

---

## Project Structure

```
src/
├── main/
│   ├── java/com/onlinecourse/project/
│   │   ├── config/          # SecurityConfig, WebConfig (locale)
│   │   ├── controller/      # AuthController, LectureController, PollController,
│   │   │                    # CommentController, UserManagementController, IndexController
│   │   ├── model/           # User, Role, Lecture, CourseMaterial, Poll, PollOption, Vote, Comment
│   │   ├── repository/      # Spring Data JPA repositories
│   │   └── service/         # Business logic layer
│   ├── resources/
│   │   ├── application.properties
│   │   ├── messages.properties          # English i18n strings
│   │   ├── messages_zh_TW.properties    # Traditional Chinese i18n strings
│   │   └── static/                      # Static assets
│   └── webapp/WEB-INF/jsp/
│       ├── index.jsp, login.jsp, register.jsp, profile.jsp
│       ├── navbar.jsp                   # Shared navigation bar
│       ├── lecture/                     # view, add, edit, upload
│       ├── poll/                        # view, add
│       ├── admin/                       # users, user-form, user-edit
│       ├── comment-history.jsp
│       └── vote-history.jsp
```

---

## Key URLs

| URL | Access | Description |
|---|---|---|
| `/` | Public | Index page |
| `/login` | Public | Login |
| `/register` | Public | Student registration |
| `/lectures/{id}` | Public (read) | Lecture page |
| `/polls/{id}` | Public (read) | Poll page |
| `/profile` | Logged in | Edit own profile |
| `/comments/history` | Logged in | Comment history |
| `/votes/history` | Logged in | Voting history |
| `/teacher/lectures/add` | Teacher | Add lecture |
| `/teacher/polls/add` | Teacher | Add poll |
| `/teacher/users` | Teacher | Manage users |
| `/h2-console` | Dev | H2 database console |
