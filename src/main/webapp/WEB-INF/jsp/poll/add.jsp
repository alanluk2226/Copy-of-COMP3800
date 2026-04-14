<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><fmt:message key="poll.createNew"/> – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>body { background: #f8f9fa; }</style>
</head>
<body>
<%@ include file="../navbar.jsp" %>
<div class="container py-4" style="max-width:700px">
  <nav aria-label="breadcrumb" class="mb-3">
    <ol class="breadcrumb">
      <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/"><fmt:message key="nav.home"/></a></li>
      <li class="breadcrumb-item active"><fmt:message key="poll.addNew"/></li>
    </ol>
  </nav>

  <div class="card p-4">
    <h3 class="fw-bold mb-4"><i class="bi bi-plus-circle me-2 text-success"></i><fmt:message key="poll.createNew"/></h3>
    <form action="${pageContext.request.contextPath}/teacher/polls/add" method="post">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

      <div class="mb-4">
        <label class="form-label fw-semibold"><fmt:message key="poll.question"/> <span class="text-danger">*</span></label>
        <input type="text" name="question" class="form-control" required>
      </div>

      <p class="fw-semibold mb-2"><fmt:message key="poll.answerOptions"/></p>
      <c:forEach begin="1" end="5" varStatus="i">
        <div class="mb-3">
          <label class="form-label text-muted small"><fmt:message key="poll.option"/> ${i.index}</label>
          <input type="text" name="option${i.index}" class="form-control" required>
        </div>
      </c:forEach>

      <button type="submit" class="btn btn-success mt-2">
        <i class="bi bi-save me-1"></i><fmt:message key="poll.createPoll"/>
      </button>
      <a href="${pageContext.request.contextPath}/" class="btn btn-outline-secondary ms-2">
        <fmt:message key="admin.cancel"/>
      </a>
    </form>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
