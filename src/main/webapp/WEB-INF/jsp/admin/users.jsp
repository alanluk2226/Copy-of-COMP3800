<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><fmt:message key="admin.users"/> – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>body { background: #f8f9fa; }</style>
</head>
<body>
<%@ include file="../navbar.jsp" %>
<div class="container py-4">
  <div class="d-flex justify-content-between align-items-center mb-4">
    <h2 class="fw-bold mb-0"><i class="bi bi-people me-2 text-primary"></i><fmt:message key="admin.users"/></h2>
    <a href="${pageContext.request.contextPath}/teacher/users/add" class="btn btn-primary">
      <i class="bi bi-person-plus me-1"></i><fmt:message key="admin.addUser"/>
    </a>
  </div>

  <c:if test="${not empty success}">
    <div class="alert alert-success alert-dismissible fade show">
      <i class="bi bi-check-circle me-1"></i>${success}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>
  <c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show">
      <i class="bi bi-exclamation-circle me-1"></i>${error}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <div class="card">
    <div class="table-responsive">
      <table class="table table-hover mb-0">
        <thead class="table-light">
          <tr>
            <th>ID</th>
            <th><fmt:message key="admin.username"/></th>
            <th><fmt:message key="admin.fullName"/></th>
            <th><fmt:message key="admin.email"/></th>
            <th><fmt:message key="admin.phone"/></th>
            <th><fmt:message key="admin.role"/></th>
            <th><fmt:message key="admin.status"/></th>
            <th><fmt:message key="admin.actions"/></th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="u" items="${users}">
            <tr>
              <td class="text-muted">${u.id}</td>
              <td><strong>${u.username}</strong></td>
              <td>${u.fullName}</td>
              <td>${u.email}</td>
              <td>${u.phone}</td>
              <td>
                <c:choose>
                  <c:when test="${u.role == 'TEACHER'}">
                    <span class="badge bg-warning text-dark"><i class="bi bi-person-badge me-1"></i>Teacher</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge bg-info text-dark"><i class="bi bi-person me-1"></i>Student</span>
                  </c:otherwise>
                </c:choose>
              </td>
              <td>
                <c:choose>
                  <c:when test="${u.enabled}">
                    <span class="badge bg-success"><fmt:message key="admin.active"/></span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge bg-secondary"><fmt:message key="admin.disabled"/></span>
                  </c:otherwise>
                </c:choose>
              </td>
              <td>
                <a href="${pageContext.request.contextPath}/teacher/users/${u.id}/edit"
                   class="btn btn-sm btn-outline-secondary me-1">
                  <i class="bi bi-pencil"></i>
                </a>
                <form action="${pageContext.request.contextPath}/teacher/users/${u.id}/toggle"
                      method="post" style="display:inline">
                  <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                  <button class="btn btn-sm btn-outline-warning me-1" title="Toggle status">
                    <i class="bi bi-toggle-on"></i>
                  </button>
                </form>
                <form action="${pageContext.request.contextPath}/teacher/users/${u.id}/delete"
                      method="post" style="display:inline"
                      onsubmit="return confirm('Delete user ${u.username}?')">
                  <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                  <button class="btn btn-sm btn-outline-danger">
                    <i class="bi bi-trash"></i>
                  </button>
                </form>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
