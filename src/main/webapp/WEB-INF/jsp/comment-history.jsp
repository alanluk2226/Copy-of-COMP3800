<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><fmt:message key="commentHistory.title"/> – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>body { background: #f8f9fa; }</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container py-4">
  <h2 class="fw-bold mb-4">
    <i class="bi bi-chat-left-text me-2 text-primary"></i><fmt:message key="commentHistory.title"/>
  </h2>

  <c:choose>
    <c:when test="${empty comments}">
      <div class="alert alert-light text-center py-5">
        <i class="bi bi-chat-x display-5 text-muted d-block mb-2"></i>
        <fmt:message key="commentHistory.noComments"/>
      </div>
    </c:when>
    <c:otherwise>
      <div class="card">
        <div class="table-responsive">
          <table class="table table-hover mb-0">
            <thead class="table-light">
              <tr>
                <th>#</th>
                <th><fmt:message key="commentHistory.comment"/></th>
                <th><fmt:message key="commentHistory.postedOn"/></th>
                <th><fmt:message key="commentHistory.context"/></th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="comment" items="${comments}" varStatus="st">
                <tr>
                  <td class="text-muted">${st.count}</td>
                  <td>${comment.content}</td>
                  <td>${comment.createdAt}</td>
                  <td>
                    <c:choose>
                      <c:when test="${not empty comment.lectureId}">
                        <a href="${pageContext.request.contextPath}/lectures/${comment.lectureId}" class="badge bg-primary text-decoration-none">
                          <i class="bi bi-book me-1"></i><fmt:message key="common.lecture"/> #${comment.lectureId}
                        </a>
                      </c:when>
                      <c:when test="${not empty comment.pollId}">
                        <a href="${pageContext.request.contextPath}/polls/${comment.pollId}" class="badge bg-success text-decoration-none">
                          <i class="bi bi-bar-chart me-1"></i><fmt:message key="common.poll"/> #${comment.pollId}
                        </a>
                      </c:when>
                      <c:otherwise><span class="text-muted">—</span></c:otherwise>
                    </c:choose>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </div>
    </c:otherwise>
  </c:choose>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
