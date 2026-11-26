<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html><html lang="zh-CN">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>公告管理 · 管理中心</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css"><link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-workspace.css"><script src="${pageContext.request.contextPath}/js/admin-configuration.js" defer></script></head>
<body class="management-page"><main class="directory-page directory-page--embedded people-page" data-admin-section="announcements">
    <header class="directory-heading"><h1 class="page-heading">公告管理</h1><p>发布与维护患者端通知公告。</p></header>
    <div class="page-actions"><a class="button" href="${pageContext.request.contextPath}/admin/announcementAddView">发布公告</a></div>
    <c:if test="${not empty configurationNotice}"><p class="people-notice" role="status"><c:out value="${configurationNotice}" /></p></c:if>
    <div class="result-bar"><h2>公告列表</h2><span class="result-count">共 ${fn:length(announcementList)} 条公告</span></div><p class="people-scroll-hint">左右滑动查看完整表格。</p>
    <div class="people-table-wrap"><table class="portal-table people-table"><caption class="sr-only">公告管理列表</caption><thead><tr><th scope="col">公告标题</th><th scope="col">发布时间</th><th scope="col">发布者</th><th scope="col">操作</th></tr></thead><tbody>
        <c:forEach var="announcement" items="${announcementList}"><tr><td class="configuration-description"><a href="${pageContext.request.contextPath}/admin/announcementShowView?id=${announcement.announcementId}"><c:out value="${announcement.title}" /></a></td><td class="configuration-time"><fmt:formatDate value="${announcement.creation_time}" pattern="yyyy-MM-dd" /><small><fmt:formatDate value="${announcement.creation_time}" pattern="HH:mm" /></small></td><td><c:out value="${announcement.creator}" /></td><td><div class="people-row-actions"><a href="${pageContext.request.contextPath}/admin/announcementShowView?id=${announcement.announcementId}">查看</a><a href="${pageContext.request.contextPath}/admin/announcementEditView?id=${announcement.announcementId}">编辑</a><button type="button" class="people-delete" data-config-delete="${pageContext.request.contextPath}/admin/announcementDelete?id=${announcement.announcementId}" data-delete-name="<c:out value='${announcement.title}'/>">删除</button></div></td></tr></c:forEach>
    </tbody></table></div><c:if test="${empty announcementList}"><div class="empty-state"><h2>暂无公告</h2><p>通过上方入口发布服务通知。</p></div></c:if>
</main><%@ include file="/WEB-INF/views/admin/configuration-delete.jspf" %></body></html>
