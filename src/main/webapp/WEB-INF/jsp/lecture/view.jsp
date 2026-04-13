<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${lecture.title} – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>
    body { background: #f8f9fa; }
    .card { border: none; box-shadow: 0 2px 8px rgba(0,0,0,.08); }
    .comment-card { border-left: 3px solid #0d6efd; }
  </style>
</head>
<body>
<%@ include file="../navbar.jsp" %>
<div class="container py-4">
  <nav aria-label="breadcrumb" class="mb-3">
    <ol class="breadcrumb">
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/"><fmt:message key="nav.home"/></a></li>
      <li class="breadcrumb-item active">${lecture.title}</li>
    </ol>
  </nav>

  <c:if test="${not empty success}">
    <div class="alert alert-success alert-dismissible fade show">
      <i class="bi bi-check-circle me-1"></i>${success}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <div class="card mb-4">
    <div class="card-body p-4">
      <div class="d-flex justify-content-between align-items-start">
        <div>
          <h2 class="fw-bold mb-2">${lecture.title}</h2>
          <p class="text-muted mb-0">${lecture.summary}</p>
        </div>
        <sec:authorize access="hasRole('TEACHER')">
          <div class="d-flex gap-2 ms-3 flex-shrink-0">
            <a href="${pageContext.request.contextPath}/teacher/lectures/${lecture.id}/edit"
               class="btn btn-sm btn-outline-secondary">
              <i class="bi bi-pencil me-1"></i><fmt:message key="lecture.edit"/>
            </a>
            <a href="${pageContext.request.contextPath}/teacher/lectures/${lecture.id}/upload"
               class="btn btn-sm btn-outline-primary">
              <i class="bi bi-upload me-1"></i><fmt:message key="lecture.uploadFiles"/>
            </a>
          </div>
        </sec:authorize>
      </div>
    </div>
  </div>

  <%-- Course Materials --%>
  <div class="card mb-4">
    <div class="card-header bg-white fw-semibold py-3">
      <i class="bi bi-file-earmark-text me-2 text-primary"></i><fmt:message key="lecture.courseMaterials"/>
    </div>
    <div class="card-body">
      <c:choose>
        <c:when test="${empty materials}">
          <p class="text-muted mb-0"><i class="bi bi-inbox me-1"></i><fmt:message key="lecture.noFiles"/></p>
        </c:when>
        <c:otherwise>
          <div class="list-group list-group-flush">
            <c:forEach var="m" items="${materials}">
              <div class="list-group-item d-flex justify-content-between align-items-center px-0">
                <div>
                  <i class="bi bi-file-earmark-arrow-down me-2 text-primary"></i>
                  <a href="${pageContext.request.contextPath}/lectures/materials/${m.id}/download"
                     class="text-decoration-none fw-semibold">${m.fileName}</a>
                  <small class="text-muted ms-2">${m.uploadedAt}</small>
                </div>
                <sec:authorize access="hasRole('TEACHER')">
                  <form action="${pageContext.request.contextPath}/teacher/lectures/materials/${m.id}/delete"
                        method="post" onsubmit="return confirm('Delete this file?')">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <input type="hidden" name="lectureId" value="${lecture.id}"/>
                    <button class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                  </form>
                </sec:authorize>
              </div>
            </c:forEach>
          </div>
        </c:otherwise>
      </c:choose>
    </div>
  </div>

  <%-- Comments --%>
  <div class="card">
    <div class="card-header bg-white fw-semibold py-3">
      <i class="bi bi-chat-left-text me-2 text-primary"></i><fmt:message key="lecture.comments"/>
      <span class="badge bg-primary ms-1">${comments.size()}</span>
    </div>
    <div class="card-body">
      <c:choose>
        <c:when test="${empty comments}">
          <p class="text-muted"><fmt:message key="lecture.noComments"/></p>
        </c:when>
        <c:otherwise>
          <c:forEach var="comment" items="${comments}">
            <div class="card comment-card mb-3 p-3">
              <div class="d-flex justify-content-between align-items-start">
                <div>
                  <strong><i class="bi bi-person-circle me-1 text-primary"></i>${comment.author.fullName}</strong>
                  <span class="text-muted small ms-2">@${comment.author.username}</span>
                  <p class="mb-0 mt-1">${comment.content}</p>
                  <small class="text-muted">${comment.createdAt}</small>
                </div>
                <sec:authorize access="hasRole('TEACHER')">
                  <form action="${pageContext.request.contextPath}/teacher/comments/${comment.id}/delete"
                        method="post" onsubmit="return confirm('Delete comment?')">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <input type="hidden" name="lectureId" value="${lecture.id}"/>
                    <button class="btn btn-sm btn-outline-danger ms-2"><i class="bi bi-trash"></i></button>
                  </form>
                </sec:authorize>
              </div>
            </div>
          </c:forEach>
        </c:otherwise>
      </c:choose>
      <sec:authorize access="isAuthenticated()">
        <hr>
        <h6 class="fw-semibold"><fmt:message key="lecture.addComment"/></h6>
        <form action="${pageContext.request.contextPath}/lectures/${lecture.id}/comments" method="post">
          <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
          <div class="mb-2">
            <textarea name="content" class="form-control" rows="3" required maxlength="1000"></textarea>
          </div>
          <button type="submit" class="btn btn-primary btn-sm">
            <i class="bi bi-send me-1"></i><fmt:message key="lecture.postComment"/>
          </button>
        </form>
      </sec:authorize>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
