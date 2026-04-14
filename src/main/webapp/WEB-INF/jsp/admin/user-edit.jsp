<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><fmt:message key="admin.save"/> – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>body { background: #f8f9fa; }</style>
</head>
<body>
<%@ include file="../navbar.jsp" %>
<div class="container py-4" style="max-width:600px">
  <nav aria-label="breadcrumb" class="mb-3">
    <ol class="breadcrumb">
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/teacher/users"><fmt:message key="admin.users"/></a></li>
      <li class="breadcrumb-item active">${user.username}</li>
    </ol>
  </nav>

  <div class="card p-4">
    <h3 class="fw-bold mb-4"><i class="bi bi-pencil me-2 text-primary"></i><fmt:message key="common.edit"/> – ${user.username}</h3>

    <c:if test="${not empty error}">
      <div class="alert alert-danger"><i class="bi bi-exclamation-circle me-1"></i>${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/teacher/users/${user.id}/edit" method="post">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

      <div class="mb-3">
        <label class="form-label fw-semibold"><fmt:message key="admin.username"/> <span class="text-danger">*</span></label>
        <input type="text" name="username" class="form-control" value="${user.username}" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold"><fmt:message key="admin.fullName"/> <span class="text-danger">*</span></label>
        <input type="text" name="fullName" class="form-control" value="${user.fullName}" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold"><fmt:message key="admin.email"/> <span class="text-danger">*</span></label>
        <input type="email" name="email" class="form-control" value="${user.email}" required>
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold"><fmt:message key="admin.phone"/></label>
        <input type="text" name="phone" class="form-control" value="${user.phone}">
      </div>
      <div class="mb-3">
        <label class="form-label fw-semibold"><fmt:message key="admin.role"/> <span class="text-danger">*</span></label>
        <select name="role" class="form-select" required>
          <c:forEach var="r" items="${roles}">
            <option value="${r}" ${user.role == r ? 'selected' : ''}>${r}</option>
          </c:forEach>
        </select>
      </div>
      <div class="mb-4">
        <label class="form-label fw-semibold"><fmt:message key="profile.newPassword"/></label>
        <input type="password" name="newPassword" class="form-control"
               placeholder="<fmt:message key='profile.passwordHint'/>">
      </div>

      <button type="submit" class="btn btn-primary">
        <i class="bi bi-save me-1"></i><fmt:message key="admin.save"/>
      </button>
      <a href="${pageContext.request.contextPath}/teacher/users" class="btn btn-outline-secondary ms-2">
        <fmt:message key="admin.cancel"/>
      </a>
    </form>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
