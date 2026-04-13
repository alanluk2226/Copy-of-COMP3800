<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><fmt:message key="register.title"/> – OnlineCourse</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <style>
    body { background: linear-gradient(135deg, #0d6efd 0%, #0a58ca 100%); min-height: 100vh; display: flex; align-items: center; }
    .card { border: none; border-radius: 1rem; box-shadow: 0 8px 32px rgba(0,0,0,.2); }
  </style>
</head>
<body>
<div class="container py-4">
  <div class="row justify-content-center">
    <div class="col-md-6 col-lg-5">
      <div class="text-end mb-2">
        <a class="btn btn-sm btn-outline-light"
           href="?lang=<c:choose><c:when test='${pageContext.response.locale.language == "zh"}'>en</c:when><c:otherwise>zh_TW</c:otherwise></c:choose>">
          <i class="bi bi-translate me-1"></i><fmt:message key="lang.switch"/>
        </a>
      </div>
      <div class="text-center mb-4">
        <i class="bi bi-mortarboard-fill text-white display-4"></i>
        <h2 class="text-white fw-bold mt-2">OnlineCourse</h2>
      </div>
      <div class="card p-4">
        <h4 class="card-title text-center mb-4 fw-bold"><fmt:message key="register.title"/></h4>
        <c:if test="${not empty error}">
          <div class="alert alert-danger py-2"><i class="bi bi-exclamation-circle me-1"></i>${error}</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/register" method="post">
          <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
          <div class="mb-3">
            <label class="form-label fw-semibold"><fmt:message key="register.username"/> <span class="text-danger">*</span></label>
            <div class="input-group">
              <span class="input-group-text"><i class="bi bi-at"></i></span>
              <input type="text" name="username" class="form-control" required minlength="3" maxlength="50">
            </div>
          </div>
          <div class="mb-3">
            <label class="form-label fw-semibold"><fmt:message key="register.fullName"/> <span class="text-danger">*</span></label>
            <div class="input-group">
              <span class="input-group-text"><i class="bi bi-person"></i></span>
              <input type="text" name="fullName" class="form-control" required>
            </div>
          </div>
          <div class="mb-3">
            <label class="form-label fw-semibold"><fmt:message key="register.email"/> <span class="text-danger">*</span></label>
            <div class="input-group">
              <span class="input-group-text"><i class="bi bi-envelope"></i></span>
              <input type="email" name="email" class="form-control" required>
            </div>
          </div>
          <div class="mb-3">
            <label class="form-label fw-semibold"><fmt:message key="register.phone"/> <span class="text-muted small">(<fmt:message key="register.optional"/>)</span></label>
            <div class="input-group">
              <span class="input-group-text"><i class="bi bi-telephone"></i></span>
              <input type="text" name="phone" class="form-control">
            </div>
          </div>
          <div class="mb-4">
            <label class="form-label fw-semibold"><fmt:message key="register.password"/> <span class="text-danger">*</span></label>
            <div class="input-group">
              <span class="input-group-text"><i class="bi bi-lock"></i></span>
              <input type="password" name="password" class="form-control" required minlength="6"
                     placeholder="<fmt:message key='register.minChars'/>">
            </div>
          </div>
          <button type="submit" class="btn btn-primary w-100 fw-semibold">
            <i class="bi bi-person-plus me-1"></i><fmt:message key="register.button"/>
          </button>
        </form>
        <hr class="my-3">
        <p class="text-center mb-0 small">
          <a href="${pageContext.request.contextPath}/login" class="fw-semibold">
            <fmt:message key="register.haveAccount"/>
          </a>
        </p>
      </div>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
