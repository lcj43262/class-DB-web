<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>公告详情 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
</head>
<body>
<main class="directory-page directory-page--embedded" data-patient-service="announcements">
    <div class="wrap">
        <div class="article-toolbar"><a href="${pageContext.request.contextPath}/admin/announcementManagement?identity=patient">← 返回公告列表</a><span>通知公告</span></div>
        <c:choose>
            <c:when test="${not empty announcement}">
                <article class="announcement-article">
                    <header><h1><c:out value="${announcement.title}" /></h1><p class="article-meta"><span>发布时间：<fmt:formatDate value="${announcement.creation_time}" pattern="yyyy-MM-dd HH:mm" /></span><span>发布者：<c:out value="${announcement.creator}" /></span></p></header>
                    <div class="article-content"><c:out value="${announcement.content}" /></div>
                </article>
            </c:when>
            <c:otherwise><div class="empty-state"><h1 class="page-heading">公告暂不可用</h1><p>该公告可能已被移除，请返回列表查看其他通知。</p></div></c:otherwise>
        </c:choose>
    </div>
</main>
</body>
</html>
