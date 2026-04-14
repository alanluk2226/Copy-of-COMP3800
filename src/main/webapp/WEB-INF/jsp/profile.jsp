<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>My Profile – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>body { background: #f8f9fa; }</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container py-4" style="max-width:600px">
  <h2 class="fw-bold mb-4"><i class="bi bi-person-circle me-2 text-primary"></i>My Profile</h2>

  <c:if test="${not empty success}">
    <div class="alert alert-success"><i class="bi bi-check-circle me-1"></i>${success}</div>
  </c:if>
  <c:if test="${not empty error}">
    <div class="alert alert-danger"><i class="bi bi-exclamation-circle me-1"></i>${error}</div>
  </c:if>

  <div class="card p-4">
    <form action="${pageContext.request.contextPath}/profile" method="post">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

      <div class="mb-3">
        <label class="form-label fw-semibold">Username</label>
        <input type="text" class="form-control bg-light" value="${user.username}" disabled>
        <div class="form-text">Username cannot be changed.</div>
      </div>

      <div class="mb-3">
        <label class="form-label fw-semibold">Full Name <span class="text-danger">*</span></label>
        <input type="text" name="fullName" class="form-control" value="${user.fullName}" required>
      </div>

      <div class="mb-3">
        <label class="form-label fw-semibold">Email <span class="text-danger">*</span></label>
        <sec:authorize access="hasRole('TEACHER')">
          <input type="email" name="email" class="form-control" value="${user.email}" required>
        </sec:authorize>
        <sec:authorize access="!hasRole('TEACHER')">
          <%-- disabled fields don't submit — use readonly + hidden input instead --%>
          <input type="email" class="form-control bg-light" value="${user.email}" readonly>
          <input type="hidden" name="email" value="${user.email}"/>
          <div class="form-text text-muted">Email cannot be changed by students.</div>
        </sec:authorize>
      </div>

      <div class="mb-3">
        <label class="form-label fw-semibold">Phone</label>
        <input type="text" name="phone" class="form-control" value="${user.phone}">
      </div>

      <div class="mb-4">
        <label class="form-label fw-semibold">New Password</label>
        <input type="password" name="newPassword" class="form-control" placeholder="Leave blank to keep current">
      </div>

      <button type="submit" class="btn btn-primary">
        <i class="bi bi-save me-1"></i>Save Changes
      </button>
      <a href="${pageContext.request.contextPath}/" class="btn btn-outline-secondary ms-2">Cancel</a>
    </form>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
