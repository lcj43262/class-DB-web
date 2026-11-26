<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="editing" value="${param.editing == 'true'}" /><jsp:useBean id="announcementNow" class="java.util.Date" />
<!DOCTYPE html><html lang="zh-CN">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>${editing ? '编辑' : '发布'}公告 · 管理中心</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css"><link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-workspace.css"><script src="${pageContext.request.contextPath}/js/admin-configuration.js" defer></script></head>
<body class="management-page"><main class="directory-page directory-page--embedded people-page" data-admin-section="announcements">
    <header class="directory-heading"><h1 class="page-heading">${editing ? '编辑' : '发布'}公告</h1><p>公告保存后将展示在患者端通知列表中。</p></header>
    <div class="page-actions"><a href="${pageContext.request.contextPath}/admin/announcementManagement">返回公告列表</a></div>
    <c:choose><c:when test="${editing and empty announcement}"><div class="empty-state"><h2>公告不存在</h2><p>请返回列表重新选择。</p></div></c:when><c:otherwise>
    <form class="people-form configuration-form" action="${pageContext.request.contextPath}/admin/announcement${editing ? 'Edit' : 'Add'}" method="post">
        <c:if test="${editing}"><input type="hidden" name="id" value="${announcement.announcementId}"></c:if><fmt:formatDate var="publicationTime" value="${editing ? announcement.creation_time : announcementNow}" pattern="yyyy-MM-dd HH:mm:ss" /><input type="hidden" name="create_time" value="${publicationTime}">
        <section class="people-form-section"><h2>公告内容</h2><label class="field" for="announcement-title"><span class="field-label">公告标题</span><input id="announcement-title" class="form-control" name="title" maxlength="255" value="<c:out value='${announcement.title}'/>" required></label><label class="field" for="announcement-content"><span class="field-label">公告正文</span><textarea id="announcement-content" class="form-control configuration-content" name="content" rows="12" required><c:out value="${announcement.content}" /></textarea></label><div class="settings-fields"><label class="field" for="announcement-creator"><span class="field-label">发布者</span><input id="announcement-creator" class="form-control" name="creator" maxlength="128" value="<c:out value='${editing ? announcement.creator : sessionScope.name}'/>" required></label><div class="field"><span class="field-label">发布时间</span><p class="configuration-readonly">${publicationTime}</p></div></div><p class="field-note">正文按纯文本发布，保留换行。${editing ? '本次编辑保留原发布时间。' : '发布前请核对标题、正文和发布者。'}</p></section>
        <p class="form-message configuration-message" role="status" hidden></p><div class="settings-actions"><button class="button" type="submit">${editing ? '保存修改' : '发布公告'}</button><a class="reset-link" href="${pageContext.request.contextPath}/admin/announcementManagement">取消并返回</a></div>
    </form></c:otherwise></c:choose>
</main></body></html>
