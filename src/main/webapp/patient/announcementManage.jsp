<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>通知公告 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
</head>
<body>
<main class="directory-page directory-page--embedded" data-patient-service="announcements">
    <div class="wrap">
        <div class="directory-heading"><h1 class="page-heading">通知公告</h1><p>了解门诊服务与系统通知。</p></div>
        <div class="result-bar"><h2>公告列表</h2><span class="result-count">共 <strong>${fn:length(announcementList)}</strong> 条公告</span></div>
        <ul class="announcement-list">
            <c:forEach var="announcement" items="${announcementList}">
                <c:url var="detailUrl" value="/admin/announcementShowView"><c:param name="id" value="${announcement.announcementId}" /></c:url>
                <li><div><a class="announcement-title" href="<c:out value='${detailUrl}'/>"><c:out value="${announcement.title}" /></a><p>发布者：<c:out value="${announcement.creator}" /></p></div><time><fmt:formatDate value="${announcement.creation_time}" pattern="yyyy-MM-dd" /></time><a class="announcement-read" href="<c:out value='${detailUrl}'/>" aria-label="查看公告：<c:out value='${announcement.title}'/>">查看<span aria-hidden="true"> →</span></a></li>
            </c:forEach>
        </ul>
        <c:if test="${empty announcementList}"><div class="empty-state"><h2>暂无通知公告</h2><p>新的门诊服务通知将在此处发布。</p></div></c:if>
    </div>
</main>
</body>
</html>
