<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Upload Course Materials</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">

    <h2>Upload Course Materials — Lecture #${lectureId}</h2>
    <a href="/lectures/${lectureId}" class="btn btn-secondary btn-sm mb-3">← Back to Lecture</a>

    <%-- Flash messages --%>
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">${successMessage}</div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">${errorMessage}</div>
    </c:if>

    <%-- Batch upload form — enctype multipart is required --%>
    <div class="card mb-4">
        <div class="card-header">Upload Files</div>
        <div class="card-body">
            <form method="post"
                  action="/lectures/${lectureId}/files/upload"
                  enctype="multipart/form-data">
                <%-- CSRF token for Spring Security --%>
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <div class="mb-3">
                    <label for="files" class="form-label">
                        Select files (hold Ctrl/Cmd to select multiple)
                    </label>
                    <input type="file" id="files" name="files"
                           class="form-control" multiple required />
                    <div class="form-text">Accepted: PDF, PPT, PPTX, DOC, DOCX, ZIP, etc.</div>
                </div>

                <button type="submit" class="btn btn-primary">Upload</button>
            </form>
        </div>
    </div>

    <%-- List of already uploaded files --%>
    <h4>Uploaded Files</h4>
    <c:choose>
        <c:when test="${empty existingFiles}">
            <p class="text-muted">No files uploaded yet.</p>
        </c:when>
        <c:otherwise>
            <table class="table table-bordered">
                <thead class="table-secondary">
                    <tr>
                        <th>File Name</th>
                        <th>Uploaded At</th>
                        <th>Uploaded By</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="file" items="${existingFiles}">
                        <tr>
                            <td><c:out value="${file.fileName}" /></td>
                            <td>
                                <fmt:formatDate value="${file.uploadedAt}"
                                               pattern="yyyy-MM-dd HH:mm" type="both" />
                            </td>
                            <td><c:out value="${file.uploadedBy.username}" /></td>
                            <td>
                                <a href="/files/${file.id}/download"
                                   class="btn btn-sm btn-outline-primary">Download</a>

                                <form method="post" action="/files/${file.id}/delete"
                                      style="display:inline"
                                      onsubmit="return confirm('Delete this file?')">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                    <input type="hidden" name="lectureId" value="${lectureId}" />
                                    <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                                </form>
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
