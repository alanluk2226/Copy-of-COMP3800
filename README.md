Entities:

Comment.java — stores content, author (FK to User), and either lectureId or pollId
CourseFile.java — stores file bytes in H2 (as @Lob), linked to a lecture
Repositories:

CommentRepository.java — queries by lecture, poll, or user
CourseFileRepository.java — queries by lecture
DTOs:

CommentDTO.java — safe transfer object for comments
Services:

CommentService.java — add/delete comments, get history by user
CourseFileService.java — batch upload, download, delete files
Controllers:

CommentController.java — POST to add, POST to delete (teacher), GET /comments/history
CourseFileController.java — GET/POST upload form, GET download, POST delete
JSP Views:

comment-history.jsp — shows all comments by the logged-in user with links back to lecture/poll
batch-upload.jsp — multi-file upload form + table of existing files with download/delete
comments-section.jsp — reusable fragment your teammates include in their lecture/poll JSPs
Integration note for teammates: In their lecture/poll controller methods, they just need to add model.addAttribute("comments", commentService.getCommentsByLecture(id)) and <%@ include file="comments-section.jsp" %> in their JSP. The lectureId/pollId model attributes control which form action gets rendered.