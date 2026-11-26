<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="isDoctor" value="${param.personType == 'doctor'}" />
<c:set var="personLabel" value="${isDoctor ? '医生' : '患者'}" />
<c:set var="people" value="${isDoctor ? doctorList : patientList}" />
<c:set var="routePrefix" value="${isDoctor ? 'doctor' : 'patient'}" />
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${personLabel}管理 · 管理中心</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-workspace.css">
    <script src="${pageContext.request.contextPath}/js/admin-people.js" defer></script>
</head>
<body class="management-page">
<main class="directory-page directory-page--embedded people-page" data-admin-section="${isDoctor ? 'doctors' : 'patients'}">
    <header class="directory-heading"><h1 class="page-heading">${personLabel}管理</h1><p>${isDoctor ? '维护医生资料、所属科室、职称与挂号费用。' : '维护患者登记资料、联系方式与账户信息。'}</p></header>
    <div class="page-actions"><a class="button" href="${pageContext.request.contextPath}/admin/${routePrefix}AddView">新增${personLabel}</a></div>
    <c:if test="${not empty peopleNotice}"><p class="people-notice" role="status"><c:out value="${peopleNotice}" /></p></c:if>
    <form method="get" action="${pageContext.request.contextPath}/admin/${routePrefix}Management" class="people-search">
        <label class="field" for="people-query"><span class="field-label">${isDoctor ? '姓名 / 工号 / 电话' : '姓名 / 身份证号 / 电话'}</span><input class="form-control" id="people-query" name="q" maxlength="100" placeholder="请输入查询内容" value="<c:out value='${param.q}'/>"></label>
        <c:if test="${isDoctor}"><label class="field" for="people-department"><span class="field-label">所属科室</span><select class="form-control" id="people-department" name="departmentId"><option value="0">全部科室</option><c:forEach var="department" items="${peopleDepartments}"><option value="${department.departmentId}" <c:if test="${param.departmentId == department.departmentId}">selected</c:if>><c:out value="${department.departmentName}" /></option></c:forEach></select></label></c:if>
        <div class="filter-actions"><button class="button" type="submit">查询</button><a class="reset-link" href="${pageContext.request.contextPath}/admin/${routePrefix}Management">重置</a></div>
    </form>
    <div class="result-bar"><h2>${personLabel}列表</h2><span class="result-count">当前 ${fn:length(people)} 条 / 共 ${peopleTotal} 条</span></div>
    <p class="people-scroll-hint">左右滑动查看完整表格。</p>
    <div class="people-table-wrap"><table class="portal-table people-table"><caption class="sr-only">${personLabel}资料列表</caption>
        <thead><tr><th scope="col">${personLabel}姓名</th><th scope="col">${isDoctor ? '工号' : '身份证号'}</th><c:if test="${isDoctor}"><th scope="col">科室 / 职称</th></c:if><th scope="col">联系方式</th><th scope="col">${isDoctor ? '挂号费' : '账户余额'}</th><th scope="col">操作</th></tr></thead>
        <tbody><c:forEach var="person" items="${people}"><c:set var="personId" value="${isDoctor ? person.doctorId : person.patientId}" />
            <tr><td><strong class="people-name"><c:out value="${person.name}" /></strong><c:if test="${isDoctor}"><details class="people-description"><summary>专业介绍</summary><p><c:out value="${person.introduction}" default="暂无介绍" /></p><p>入职日期：<fmt:formatDate value="${person.entryDate}" pattern="yyyy-MM-dd" /></p></details></c:if></td><td class="people-account"><c:out value="${isDoctor ? person.jobNumber : person.idCardNumber}" /></td>
            <c:if test="${isDoctor}"><td><c:out value="${peopleDepartmentNames[person.departmentId]}" default="未设置科室" /><small><c:out value="${peopleTitleNames[person.professionalTitleId]}" default="未设置职称" /></small></td></c:if>
            <td><c:out value="${person.phone}" default="暂无电话" /><small><c:out value="${person.email}" default="暂无邮箱" /></small></td><td class="people-amount"><fmt:formatNumber value="${isDoctor ? person.registrationFee : person.balance}" pattern="0.00" /><small>元</small></td>
            <td><div class="people-row-actions"><a href="${pageContext.request.contextPath}/admin/${routePrefix}EditView?id=${personId}">编辑</a><button type="button" class="people-delete" data-delete-url="${pageContext.request.contextPath}/admin/${routePrefix}Delete?id=${personId}" data-person-name="<c:out value='${person.name}'/>" data-person-account="<c:out value='${isDoctor ? person.jobNumber : person.idCardNumber}'/>">删除</button></div></td></tr>
        </c:forEach></tbody>
    </table></div>
    <c:if test="${empty people}"><div class="empty-state"><h2>暂无符合条件的${personLabel}</h2><p>请调整查询内容<c:if test="${isDoctor}">或所属科室</c:if>后重试。</p><a class="button button-secondary" href="${pageContext.request.contextPath}/admin/${routePrefix}Management">查看全部${personLabel}</a></div></c:if>
</main>
<dialog id="delete-person-dialog" class="people-dialog" aria-labelledby="delete-person-title">
    <h2 id="delete-person-title">确认删除${personLabel}</h2><p>请核对即将删除的人员：</p><dl><div><dt>姓名</dt><dd id="delete-person-name"></dd></div><div><dt>${isDoctor ? '工号' : '身份证号'}</dt><dd id="delete-person-account"></dd></div></dl><p class="delete-warning">删除后无法在本页面恢复。确认后将删除该${personLabel}资料。</p>
    <div class="dialog-actions"><button type="button" class="button button-secondary" id="cancel-person-delete">取消</button><button type="button" class="button people-danger-button" id="confirm-person-delete">确认删除</button></div>
</dialog>
</body>
</html>
