<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="isChild" value="${param.level == '2'}" />
<!DOCTYPE html><html lang="zh-CN">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>新增科室 · 管理中心</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css"><link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-workspace.css"><script src="${pageContext.request.contextPath}/js/admin-configuration.js" defer></script></head>
<body class="management-page"><main class="directory-page directory-page--embedded people-page" data-admin-section="departments">
    <header class="directory-heading"><h1 class="page-heading">新增${isChild ? '二级' : '一级'}科室</h1><p>核对科室层级与所属关系后保存。</p></header>
    <div class="page-actions"><a href="${pageContext.request.contextPath}/rootDepartment">返回科室管理</a></div>
    <form class="people-form configuration-form" action="${pageContext.request.contextPath}/addDepartment" method="post">
        <input type="hidden" name="departmentLevel" value="${isChild ? 2 : 1}"><input type="hidden" name="departmentPid" value="0">
        <section class="people-form-section"><h2>科室资料</h2><div class="settings-fields">
            <label class="field" for="department-name"><span class="field-label">科室名称</span><input id="department-name" class="form-control" name="departmentName" maxlength="100" required></label>
            <c:if test="${isChild}"><label class="field" for="department-parent"><span class="field-label">上级科室</span><select id="department-parent" class="form-control" name="rootDepartmentId" required><option value="">请选择一级科室</option><c:forEach var="root" items="${rootDepartments}"><option value="${root.departmentId}" <c:if test="${param.departmentId == root.departmentId}">selected</c:if>><c:out value="${root.departmentName}" /></option></c:forEach></select></label></c:if>
        </div><label class="field" for="department-description"><span class="field-label">科室简介</span><textarea id="department-description" class="form-control" name="departmentDescription" rows="5" maxlength="255"></textarea></label></section>
        <p class="form-message configuration-message" role="status" hidden></p><div class="settings-actions"><button class="button" type="submit">保存科室</button><a class="reset-link" href="${pageContext.request.contextPath}/rootDepartment">取消并返回</a></div>
    </form>
</main></body></html>
