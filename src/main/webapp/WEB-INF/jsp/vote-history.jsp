<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><fmt:message key="voteHistory.title"/> – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>body { background: #f8f9fa; }</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container py-4">
  <h2 class="fw-bold mb-4">
    <i class="bi bi-bar-chart me-2 text-success"></i><fmt:message key="voteHistory.title"/>
  </h2>

  <c:choose>
    <c:when test="${empty votes}">
      <div class="alert alert-light text-center py-5">
        <i class="bi bi-clipboard-x display-5 text-muted d-block mb-2"></i>
        <fmt:message key="voteHistory.noVotes"/>
      </div>
    </c:when>
    <c:otherwise>
      <div class="row g-3">
        <c:forEach var="vote" items="${votes}">
          <div class="col-md-6">
            <div class="card h-100">
              <div class="card-body">
                <h6 class="fw-semibold text-muted mb-2">
                  <i class="bi bi-question-circle me-1 text-success"></i>
                  <a href="${pageContext.request.contextPath}/polls/${vote.poll.id}" class="text-decoration-none text-dark">
                    ${vote.poll.question}
                  </a>
                </h6>
                <div class="d-flex align-items-center">
                  <i class="bi bi-check2-circle text-success me-2 fs-5"></i>
                  <span class="badge bg-success-subtle text-success border border-success-subtle fs-6 px-3 py-2">
                    ${vote.selectedOption.optionText}
                  </span>
                </div>
              </div>
              <div class="card-footer bg-transparent">
                <a href="${pageContext.request.contextPath}/polls/${vote.poll.id}" class="btn btn-sm btn-outline-success">
                  <i class="bi bi-pencil me-1"></i><fmt:message key="voteHistory.changeVote"/>
                </a>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
