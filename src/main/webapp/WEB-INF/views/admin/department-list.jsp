<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="childLevel" value="${param.childLevel == 'true'}" /><c:set var="departments" value="${childLevel ? sonDepartment : rootDepartmentList}" />
<!DOCTYPE html>
<html lang="zh-CN">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>科室管理 · 管理中心</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css"><link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-workspace.css"><script src="${pageContext.request.contextPath}/js/admin-configuration.js" defer></script></head>
<body class="management-page">
<main class="directory-page directory-page--embedded people-page" data-admin-section="departments">
    <header class="directory-heading"><h1 class="page-heading">${childLevel ? '二级科室' : '科室管理'}</h1><p><c:choose><c:when test="${childLevel}">上级科室：<c:out value="${parentDepartment.departmentName}" /></c:when><c:otherwise>维护一级科室与下属二级科室。</c:otherwise></c:choose></p></header>
    <div class="page-actions"><a class="button" href="${pageContext.request.contextPath}/addDepartment.jsp?level=${childLevel ? 2 : 1}<c:if test='${childLevel}'>&amp;departmentId=${departmentId}</c:if>">新增${childLevel ? '二级' : '一级'}科室</a></div>
    <c:if test="${childLevel}"><p class="configuration-back"><a href="${pageContext.request.contextPath}/rootDepartment">返回一级科室</a></p></c:if>
    <c:if test="${not empty configurationNotice}"><p class="people-notice" role="status"><c:out value="${configurationNotice}" /></p></c:if>
    <c:if test="${hadDeleted == 'yes'}"><p class="people-notice" role="status">一级科室已删除。</p></c:if>
    <c:if test="${hadDeleted == 'no'}"><p class="configuration-error" role="alert">该科室仍有下属二级科室，未执行删除。请先处理下属科室。</p></c:if>
    <div class="result-bar"><h2>${childLevel ? '二级' : '一级'}科室列表</h2><span class="result-count">共 ${fn:length(departments)} 个科室</span></div>
    <div class="people-table-wrap"><table class="portal-table people-table configuration-table"><caption class="sr-only">科室列表</caption><thead><tr><th scope="col">科室名称</th><th scope="col">科室简介</th><th scope="col">操作</th></tr></thead><tbody>
    <c:forEach var="department" items="${departments}"><tr><td><strong class="people-name"><c:out value="${department.departmentName}" /></strong></td><td class="configuration-description"><c:out value="${department.departmentDescription}" default="暂无简介" /></td><td><div class="people-row-actions"><c:if test="${not childLevel}"><a href="${pageContext.request.contextPath}/Department?departmentId=${department.departmentId}">管理二级科室</a></c:if><button type="button" class="people-delete" data-config-delete="${pageContext.request.contextPath}/${childLevel ? 'deleteDepartment?departmentId=' : 'deleteRootDepartment?rootDepartmentId='}${department.departmentId}<c:if test='${childLevel}'>&amp;departmentPid=${departmentId}</c:if>" data-delete-name="<c:out value='${department.departmentName}'/>">删除</button></div></td></tr></c:forEach>
    </tbody></table></div>
    <c:if test="${empty departments}"><div class="empty-state"><h2>暂无${childLevel ? '二级' : '一级'}科室</h2><p>通过上方新增入口登记科室信息。</p></div></c:if>
    <p class="directory-note">一级科室下仍有二级科室时不能删除。科室关联的医生与排班资料请在调整前核对。</p>
</main>
<%@ include file="/WEB-INF/views/admin/configuration-delete.jspf" %>
</body></html>
