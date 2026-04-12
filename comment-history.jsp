<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle}</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">

    <h2>${pageTitle}</h2>
    <a href="/" class="btn btn-secondary btn-sm mb-3">← Back to Home</a>

    <c:choose>
        <c:when test="${empty comments}">
            <div class="alert alert-info">You have not made any comments yet.</div>
        </c:when>
        <c:otherwise>
            <table class="table table-bordered table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>#</th>
                        <th>Comment</th>
                        <th>Posted On</th>
                        <th>Context</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="comment" items="${comments}" varStatus="status">
                        <tr>
                            <td>${status.count}</td>
                            <td><c:out value="${comment.content}" /></td>
                            <td>
                                <fmt:formatDate value="${comment.createdAt}"
                                               pattern="yyyy-MM-dd HH:mm" type="both" />
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty comment.lectureId}">
                                        <a href="/lectures/${comment.lectureId}">Lecture #${comment.lectureId}</a>
                                    </c:when>
                                    <c:when test="${not empty comment.pollId}">
                                        <a href="/polls/${comment.pollId}">Poll #${comment.pollId}</a>
                                    </c:when>
                                    <c:otherwise>—</c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

</div>
</body>
</html>
