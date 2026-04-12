<%--
  Reusable comment section fragment.
  Include this in lecture.jsp or poll.jsp like:
    <%@ include file="comments-section.jsp" %>

  Required model attributes set before including:
    - comments      : List<CommentDTO>
    - lectureId     : Long  (set to null if on a poll page)
    - pollId        : Long  (set to null if on a lecture page)
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<div class="mt-5">
    <h4>Comments</h4>

    <%-- Display existing comments --%>
    <c:choose>
        <c:when test="${empty comments}">
            <p class="text-muted">No comments yet. Be the first!</p>
        </c:when>
        <c:otherwise>
            <ul class="list-group mb-3">
                <c:forEach var="comment" items="${comments}">
                    <li class="list-group-item">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <strong><c:out value="${comment.authorUsername}" /></strong>
                                <span class="text-muted ms-2" style="font-size:0.85em">
                                    <fmt:formatDate value="${comment.createdAt}"
                                                   pattern="yyyy-MM-dd HH:mm" type="both" />
                                </span>
                                <p class="mb-0 mt-1"><c:out value="${comment.content}" /></p>
                            </div>

                            <%-- Delete button visible to teachers only --%>
                            <sec:authorize access="hasRole('TEACHER')">
                                <form method="post" action="/comments/${comment.id}/delete"
                                      onsubmit="return confirm('Delete this comment?')">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                    <c:if test="${not empty lectureId}">
                                        <input type="hidden" name="lectureId" value="${lectureId}" />
                                    </c:if>
                                    <c:if test="${not empty pollId}">
                                        <input type="hidden" name="pollId" value="${pollId}" />
                                    </c:if>
                                    <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                                </form>
                            </sec:authorize>
                        </div>
                    </li>
                </c:forEach>
            </ul>
        </c:otherwise>
    </c:choose>

    <%-- Add comment form — registered users only --%>
    <sec:authorize access="isAuthenticated()">
        <div class="card">
            <div class="card-body">
                <h6 class="card-title">Add a Comment</h6>
                <c:choose>
                    <c:when test="${not empty lectureId}">
                        <form method="post" action="/lectures/${lectureId}/comments">
                    </c:when>
                    <c:otherwise>
                        <form method="post" action="/polls/${pollId}/comments">
                    </c:otherwise>
                </c:choose>
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                    <div class="mb-2">
                        <textarea name="content" class="form-control" rows="3"
                                  placeholder="Write your comment..." required maxlength="1000"></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary btn-sm">Post Comment</button>
                </form>
            </div>
        </div>
    </sec:authorize>

    <sec:authorize access="!isAuthenticated()">
        <p class="text-muted"><a href="/login">Log in</a> to post a comment.</p>
    </sec:authorize>
</div>
