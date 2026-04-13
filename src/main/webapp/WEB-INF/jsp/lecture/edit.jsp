<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Edit Lecture – OnlineCourse</title>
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
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/lectures/${lecture.id}">${lecture.title}</a></li>
      <li class="breadcrumb-item active">Edit</li>
    </ol>
  </nav>

  <div class="card p-4">
    <h3 class="fw-bold mb-4"><i class="bi bi-pencil me-2 text-primary"></i>Edit Lecture</h3>
    <form action="${pageContext.request.contextPath}/teacher/lectures/${lecture.id}/edit" method="post" enctype="multipart/form-data">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
      <div class="mb-3">
        <label class="form-label fw-semibold">Lecture Title <span class="text-danger">*</span></label>
        <input type="text" name="title" class="form-control" value="${lecture.title}" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold">Summary</label>
        <textarea name="summary" class="form-control" rows="5">${lecture.summary}</textarea>
      </div>
      <div class="mb-4">
        <label class="form-label fw-semibold">Add More Lecture Notes (optional)</label>
        <input type="file" name="files" class="form-control" multiple
               accept=".pdf,.ppt,.pptx,.doc,.docx,.zip,.txt">
        <div class="form-text">Existing files are kept. Hold Ctrl/Cmd to select multiple.</div>
      </div>
      <button type="submit" class="btn btn-primary">
        <i class="bi bi-save me-1"></i>Save Changes
      </button>
      <a href="${pageContext.request.contextPath}/lectures/${lecture.id}" class="btn btn-outline-secondary ms-2">Cancel</a>
    </form>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
