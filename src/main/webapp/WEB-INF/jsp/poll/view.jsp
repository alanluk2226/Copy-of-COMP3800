<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Poll – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>
    body { background: #f8f9fa; }
    .card { border: none; box-shadow: 0 2px 8px rgba(0,0,0,.08); }
    .option-label { cursor: pointer; transition: background .15s; }
    .option-label:hover { background: #e8f0fe; }
    .option-label.selected { background: #dbeafe; border-color: #0d6efd !important; }
    .vote-bar { height: 6px; border-radius: 3px; background: #0d6efd; transition: width .4s; }
    .comment-card { border-left: 3px solid #0d6efd; }
  </style>
</head>
<body>
<%@ include file="../navbar.jsp" %>
<div class="container py-4" style="max-width:800px">
  <nav aria-label="breadcrumb" class="mb-3">
    <ol class="breadcrumb">
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/"><fmt:message key="nav.home"/></a></li>
      <li class="breadcrumb-item active"><fmt:message key="common.poll"/></li>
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
      <div class="d-flex justify-content-between align-items-start mb-3">
        <h3 class="fw-bold mb-0">
          <i class="bi bi-question-circle me-2 text-success"></i>${poll.question}
        </h3>
        <sec:authorize access="hasRole('TEACHER')">
          <form action="${pageContext.request.contextPath}/teacher/polls/${poll.id}/delete"
                method="post" onsubmit="return confirm('Delete this poll?')">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button class="btn btn-sm btn-outline-danger ms-2">
              <i class="bi bi-trash me-1"></i><fmt:message key="poll.deletePoll"/>
            </button>
          </form>
        </sec:authorize>
      </div>

      <c:set var="totalVotes" value="0"/>
      <c:forEach var="opt" items="${poll.options}">
        <c:set var="totalVotes" value="${totalVotes + opt.voteCount}"/>
      </c:forEach>

      <sec:authorize access="isAuthenticated()">
        <form action="${pageContext.request.contextPath}/polls/${poll.id}/vote" method="post">
          <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
          <div class="mb-3">
            <c:forEach var="opt" items="${poll.options}">
              <c:set var="isSelected" value="${userVote != null && userVote.selectedOption.id == opt.id}"/>
              <label class="d-flex align-items-center border rounded p-3 mb-2 option-label ${isSelected ? 'selected' : ''}">
                <input type="radio" name="optionId" value="${opt.id}" class="form-check-input me-3 flex-shrink-0"
                       ${isSelected ? 'checked' : ''} required>
                <div class="flex-grow-1">
                  <div class="d-flex justify-content-between mb-1">
                    <span class="fw-semibold">${opt.optionText}</span>
                    <span class="badge bg-secondary">${opt.voteCount}</span>
                  </div>
                  <c:if test="${totalVotes > 0}">
                    <div class="bg-light rounded" style="height:6px">
                      <div class="vote-bar" style="width:${opt.voteCount * 100 / totalVotes}%"></div>
                    </div>
                  </c:if>
                </div>
              </label>
            </c:forEach>
          </div>
          <button type="submit" class="btn btn-success fw-semibold">
            <c:choose>
              <c:when test="${userVote != null}">
                <i class="bi bi-pencil me-1"></i><fmt:message key="poll.updateVote"/>
              </c:when>
              <c:otherwise>
                <i class="bi bi-check2-circle me-1"></i><fmt:message key="poll.vote"/>
              </c:otherwise>
            </c:choose>
          </button>
          <span class="text-muted small ms-3"><fmt:message key="poll.totalVotes"/>: ${totalVotes}</span>
        </form>
      </sec:authorize>

      <sec:authorize access="!isAuthenticated()">
        <div class="mb-3">
          <c:forEach var="opt" items="${poll.options}">
            <div class="border rounded p-3 mb-2">
              <div class="d-flex justify-content-between mb-1">
                <span class="fw-semibold">${opt.optionText}</span>
                <span class="badge bg-secondary">${opt.voteCount}</span>
              </div>
              <c:if test="${totalVotes > 0}">
                <div class="bg-light rounded" style="height:6px">
                  <div class="vote-bar" style="width:${opt.voteCount * 100 / totalVotes}%"></div>
                </div>
              </c:if>
            </div>
          </c:forEach>
        </div>
        <div class="alert alert-info py-2">
          <i class="bi bi-info-circle me-1"></i>
          <a href="${pageContext.request.contextPath}/login"><fmt:message key="nav.login"/></a> — <fmt:message key="poll.loginToVote"/>
        </div>
      </sec:authorize>
    </div>
  </div>

  <%-- Comments --%>
  <div class="card">
    <div class="card-header bg-white fw-semibold py-3">
      <i class="bi bi-chat-left-text me-2 text-primary"></i><fmt:message key="poll.comments"/>
      <span class="badge bg-primary ms-1">${comments.size()}</span>
    </div>
    <div class="card-body">
      <c:choose>
        <c:when test="${empty comments}">
          <p class="text-muted"><fmt:message key="poll.noComments"/></p>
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
                    <input type="hidden" name="pollId" value="${poll.id}"/>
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
        <form action="${pageContext.request.contextPath}/polls/${poll.id}/comments" method="post">
          <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
          <div class="mb-2">
            <textarea name="content" class="form-control" rows="3" required maxlength="1000"></textarea>
          </div>
          <button type="submit" class="btn btn-primary btn-sm">
            <i class="bi bi-send me-1"></i><fmt:message key="poll.postComment"/>
          </button>
        </form>
      </sec:authorize>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
