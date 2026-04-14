<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><fmt:message key="lecture.batchUpload"/> – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>body { background: #f8f9fa; }</style>
</head>
<body>
<%@ include file="../navbar.jsp" %>
<div class="container py-4" style="max-width:800px">
  <nav aria-label="breadcrumb" class="mb-3">
    <ol class="breadcrumb">
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/"><fmt:message key="nav.home"/></a></li>
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/lectures/${lecture.id}">${lecture.title}</a></li>
      <li class="breadcrumb-item active"><fmt:message key="lecture.batchUpload"/></li>
    </ol>
  </nav>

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

  <div class="card mb-4 p-4">
    <h4 class="fw-bold mb-3">
      <i class="bi bi-cloud-upload me-2 text-primary"></i><fmt:message key="lecture.batchUpload"/> – ${lecture.title}
    </h4>
    <form action="${pageContext.request.contextPath}/teacher/lectures/${lecture.id}/upload"
          method="post" enctype="multipart/form-data">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
      <div class="mb-3">
        <label class="form-label fw-semibold"><fmt:message key="lecture.selectFiles"/></label>
        <input type="file" name="files" class="form-control" multiple required>
      </div>
      <button type="submit" class="btn btn-primary">
        <i class="bi bi-upload me-1"></i><fmt:message key="lecture.uploadFiles"/>
      </button>
      <a href="${pageContext.request.contextPath}/lectures/${lecture.id}" class="btn btn-outline-secondary ms-2">
        <fmt:message key="admin.cancel"/>
      </a>
    </form>
  </div>

  <div class="card">
    <div class="card-header bg-white fw-semibold py-3">
      <i class="bi bi-files me-2 text-primary"></i><fmt:message key="lecture.uploadedFiles"/>
    </div>
    <div class="card-body">
      <c:choose>
        <c:when test="${empty materials}">
          <p class="text-muted mb-0"><i class="bi bi-inbox me-1"></i><fmt:message key="lecture.noFiles"/></p>
        </c:when>
        <c:otherwise>
          <table class="table table-hover mb-0">
            <thead class="table-light">
              <tr>
                <th><fmt:message key="lecture.fileName"/></th>
                <th><fmt:message key="lecture.uploadedAt"/></th>
                <th><fmt:message key="lecture.actions"/></th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="m" items="${materials}">
                <tr>
                  <td><i class="bi bi-file-earmark me-1 text-primary"></i>${m.fileName}</td>
                  <td>${m.uploadedAt}</td>
                  <td>
                    <a href="${pageContext.request.contextPath}/lectures/materials/${m.id}/download"
                       class="btn btn-sm btn-outline-primary me-1">
                      <i class="bi bi-download"></i>
                    </a>
                    <form action="${pageContext.request.contextPath}/teacher/lectures/materials/${m.id}/delete"
                          method="post" style="display:inline"
                          onsubmit="return confirm('Delete this file?')">
                      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                      <input type="hidden" name="lectureId" value="${lecture.id}"/>
                      <button class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                    </form>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
