<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
  <div class="container">
    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/">
      <i class="bi bi-mortarboard-fill me-2"></i>OnlineCourse
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navMenu">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/">
            <i class="bi bi-house me-1"></i><fmt:message key="nav.home"/>
          </a>
        </li>
        <sec:authorize access="isAuthenticated()">
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/comments/history">
              <i class="bi bi-chat-left-text me-1"></i><fmt:message key="nav.myComments"/>
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/votes/history">
              <i class="bi bi-bar-chart me-1"></i><fmt:message key="nav.myVotes"/>
            </a>
          </li>
        </sec:authorize>
        <sec:authorize access="hasRole('TEACHER')">
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
              <i class="bi bi-gear me-1"></i><fmt:message key="nav.manage"/>
            </a>
            <ul class="dropdown-menu">
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/teacher/lectures/add">
                <i class="bi bi-plus-circle me-1"></i><fmt:message key="nav.addLecture"/></a></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/teacher/polls/add">
                <i class="bi bi-plus-circle me-1"></i><fmt:message key="nav.addPoll"/></a></li>
              <li><hr class="dropdown-divider"></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/teacher/users">
                <i class="bi bi-people me-1"></i><fmt:message key="nav.manageUsers"/></a></li>
            </ul>
          </li>
        </sec:authorize>
      </ul>
      <ul class="navbar-nav ms-auto align-items-center">
        <%-- Language toggle --%>
        <li class="nav-item me-2">
          <a class="btn btn-sm btn-outline-light"
             href="?lang=<c:choose><c:when test='${pageContext.response.locale.language == "zh"}'>en</c:when><c:otherwise>zh_TW</c:otherwise></c:choose>">
            <i class="bi bi-translate me-1"></i><fmt:message key="lang.switch"/>
          </a>
        </li>
        <sec:authorize access="isAuthenticated()">
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
              <i class="bi bi-person-circle me-1"></i><sec:authentication property="name"/>
            </a>
            <ul class="dropdown-menu dropdown-menu-end">
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/profile">
                <i class="bi bi-person me-1"></i><fmt:message key="nav.profile"/></a></li>
              <li><hr class="dropdown-divider"></li>
              <li>
                <form action="${pageContext.request.contextPath}/logout" method="post" class="px-3">
                  <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                  <button type="submit" class="btn btn-sm btn-outline-danger w-100">
                    <i class="bi bi-box-arrow-right me-1"></i><fmt:message key="nav.logout"/>
                  </button>
                </form>
              </li>
            </ul>
          </li>
        </sec:authorize>
        <sec:authorize access="!isAuthenticated()">
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/login">
              <i class="bi bi-box-arrow-in-right me-1"></i><fmt:message key="nav.login"/>
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/register">
              <i class="bi bi-person-plus me-1"></i><fmt:message key="nav.register"/>
            </a>
          </li>
        </sec:authorize>
      </ul>
    </div>
  </div>
</nav>
