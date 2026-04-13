<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Add Lecture – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>body { background: #f8f9fa; }</style>
</head>
<body>
<%@ include file="../navbar.jsp" %>
<div class="container py-4" style="max-width:700px">
  <nav aria-label="breadcrumb" class="mb-3">
    <ol class="breadcrumb">
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Home</a></li>
      <li class="breadcrumb-item active">Add Lecture</li>
    </ol>
  </nav>

  <div class="card p-4">
    <h3 class="fw-bold mb-4"><i class="bi bi-plus-circle me-2 text-primary"></i>Add New Lecture</h3>
    <form action="${pageContext.request.contextPath}/teacher/lectures/add" method="post" enctype="multipart/form-data">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

      <div class="mb-3">
        <label class="form-label fw-semibold">Lecture Title <span class="text-danger">*</span></label>
        <input type="text" name="title" class="form-control" placeholder="e.g. Lecture 1: Introduction" required>
      </div>

      <div class="mb-3">
        <label class="form-label fw-semibold">Summary</label>
        <textarea name="summary" class="form-control" rows="4"
                  placeholder="Brief description of this lecture's content..."></textarea>
      </div>

      <div class="mb-4">
        <label class="form-label fw-semibold">Lecture Notes (optional)</label>
        <input type="file" name="files" class="form-control" multiple
               accept=".pdf,.ppt,.pptx,.doc,.docx,.zip,.txt">
        <div class="form-text">Hold Ctrl/Cmd to select multiple files. PDF, PPT, DOC, etc.</div>
      </div>

      <button type="submit" class="btn btn-primary">
        <i class="bi bi-save me-1"></i>Create Lecture
      </button>
      <a href="${pageContext.request.contextPath}/" class="btn btn-outline-secondary ms-2">Cancel</a>
    </form>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
