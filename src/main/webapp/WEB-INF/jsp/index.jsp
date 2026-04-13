<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${courseName}</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>
    body { background: #f8f9fa; }
    .hero { background: linear-gradient(135deg, #0d6efd 0%, #0a58ca 100%); color: white; padding: 3rem 0; }
    .card { border: none; box-shadow: 0 2px 8px rgba(0,0,0,.08); transition: transform .2s; }
    .card:hover { transform: translateY(-2px); box-shadow: 0 4px 16px rgba(0,0,0,.12); }
    .section-title { font-weight: 700; color: #0d6efd; border-left: 4px solid #0d6efd; padding-left: .75rem; }
  </style>
</head>
<body>
<%@ include file="navbar.jsp" %>

<div class="hero">
  <div class="container">
    <h1 class="display-5 fw-bold"><i class="bi bi-mortarboard-fill me-2"></i>${courseName}</h1>
    <p class="lead mt-2 mb-0" style="max-width:700px"><fmt:message key="index.courseDescription"/></p>
  </div>
</div>

<div class="container py-4">
  <c:if test="${not empty success}">
    <div class="alert alert-success alert-dismissible fade show">
      <i class="bi bi-check-circle me-2"></i>${success}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>
  <c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show">
      <i class="bi bi-exclamation-circle me-2"></i>${error}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <div class="row g-4">
    <%-- Lectures --%>
    <div class="col-lg-7">
      <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="section-title mb-0"><i class="bi bi-book me-2"></i><fmt:message key="index.lectures"/></h3>
        <sec:authorize access="hasRole('TEACHER')">
          <a href="${pageContext.request.contextPath}/teacher/lectures/add" class="btn btn-sm btn-primary">
            <i class="bi bi-plus-lg me-1"></i><fmt:message key="nav.addLecture"/>
          </a>
        </sec:authorize>
      </div>
      <c:choose>
        <c:when test="${empty lectures}">
          <div class="alert alert-light text-center py-4">
            <i class="bi bi-inbox display-6 text-muted d-block mb-2"></i>
            <fmt:message key="index.noLectures"/>
          </div>
        </c:when>
        <c:otherwise>
          <c:forEach var="lecture" items="${lectures}" varStatus="st">
            <div class="card mb-3">
              <div class="card-body">
                <div class="d-flex justify-content-between align-items-start">
                  <div>
                    <span class="badge bg-primary me-2"><fmt:message key="common.lecture"/> ${st.count}</span>
                    <sec:authorize access="isAuthenticated()">
                      <a href="${pageContext.request.contextPath}/lectures/${lecture.id}" class="fw-semibold text-decoration-none fs-6">
                        ${lecture.title}
                      </a>
                    </sec:authorize>
                    <sec:authorize access="!isAuthenticated()">
                      <span class="fw-semibold fs-6 text-muted">
                        <i class="bi bi-lock me-1"></i>${lecture.title}
                      </span>
                    </sec:authorize>
                    <p class="text-muted small mt-1 mb-0">${lecture.summary}</p>
                  </div>
                  <sec:authorize access="hasRole('TEACHER')">
                    <div class="d-flex gap-1 ms-2 flex-shrink-0">
                      <a href="${pageContext.request.contextPath}/teacher/lectures/${lecture.id}/edit"
                         class="btn btn-sm btn-outline-secondary">
                        <i class="bi bi-pencil"></i>
                      </a>
                      <form action="${pageContext.request.contextPath}/teacher/lectures/${lecture.id}/delete" method="post"
                            onsubmit="return confirm('Delete this lecture?')">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                        <button class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                      </form>
                    </div>
                  </sec:authorize>
                </div>
              </div>
            </div>
          </c:forEach>
        </c:otherwise>
      </c:choose>
    </div>

    <%-- Polls --%>
    <div class="col-lg-5">
      <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="section-title mb-0"><i class="bi bi-bar-chart-line me-2"></i><fmt:message key="index.polls"/></h3>
        <sec:authorize access="hasRole('TEACHER')">
          <a href="${pageContext.request.contextPath}/teacher/polls/add" class="btn btn-sm btn-success">
            <i class="bi bi-plus-lg me-1"></i><fmt:message key="nav.addPoll"/>
          </a>
        </sec:authorize>
      </div>
      <c:choose>
        <c:when test="${empty polls}">
          <div class="alert alert-light text-center py-4">
            <i class="bi bi-clipboard-x display-6 text-muted d-block mb-2"></i>
            <fmt:message key="index.noPolls"/>
          </div>
        </c:when>
        <c:otherwise>
          <c:forEach var="poll" items="${polls}">
            <div class="card mb-3">
              <div class="card-body">
                <div class="d-flex justify-content-between align-items-start">
                  <div class="flex-grow-1">
                    <sec:authorize access="isAuthenticated()">
                      <a href="${pageContext.request.contextPath}/polls/${poll.id}" class="fw-semibold text-decoration-none">
                        <i class="bi bi-question-circle me-1 text-success"></i>${poll.question}
                      </a>
                    </sec:authorize>
                    <sec:authorize access="!isAuthenticated()">
                      <span class="fw-semibold text-muted">
                        <i class="bi bi-lock me-1"></i>${poll.question}
                      </span>
                    </sec:authorize>
                    <div class="mt-1">
                      <span class="badge bg-success-subtle text-success border border-success-subtle">
                        ${poll.options.size()} options
                      </span>
                    </div>
                  </div>
                  <sec:authorize access="hasRole('TEACHER')">
                    <form action="${pageContext.request.contextPath}/teacher/polls/${poll.id}/delete" method="post"
                          onsubmit="return confirm('Delete this poll?')" class="ms-2">
                      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                      <button class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                    </form>
                  </sec:authorize>
                </div>
              </div>
            </div>
          </c:forEach>
        </c:otherwise>
      </c:choose>
    </div>
  </div>

  <sec:authorize access="!isAuthenticated()">
    <div class="alert alert-info mt-3">
      <i class="bi bi-info-circle me-2"></i>
      <a href="${pageContext.request.contextPath}/login"><fmt:message key="nav.login"/></a> /
      <a href="${pageContext.request.contextPath}/register"><fmt:message key="nav.register"/></a>
      — <fmt:message key="index.loginPrompt"/>
    </div>
  </sec:authorize>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
