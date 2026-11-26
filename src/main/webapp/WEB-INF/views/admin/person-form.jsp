<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="isDoctor" value="${param.personType == 'doctor'}" />
<c:set var="editing" value="${param.editing == 'true'}" />
<c:set var="person" value="${isDoctor ? doctor : patient}" />
<c:set var="personLabel" value="${isDoctor ? '医生' : '患者'}" />
<c:set var="routePrefix" value="${isDoctor ? 'doctor' : 'patient'}" />
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${editing ? '编辑' : '新增'}${personLabel} · 管理中心</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-workspace.css">
    <script src="${pageContext.request.contextPath}/js/admin-people.js" defer></script>
</head>
<body class="management-page">
<main class="directory-page directory-page--embedded people-page" data-admin-section="${isDoctor ? 'doctors' : 'patients'}">
    <header class="directory-heading"><h1 class="page-heading">${editing ? '编辑' : '新增'}${personLabel}</h1><p>请核对基本资料与账户信息后保存。</p></header>
    <div class="page-actions"><a href="${pageContext.request.contextPath}/admin/${routePrefix}Management">返回列表</a></div>
    <c:choose><c:when test="${editing and empty person}"><div class="empty-state"><h2>人员资料不存在</h2><p>请返回列表重新选择。</p></div></c:when><c:otherwise>
    <form id="person-form" class="people-form" method="post" enctype="multipart/form-data" action="${pageContext.request.contextPath}/admin/${routePrefix}${editing ? 'Edit' : 'Add'}">
        <c:if test="${editing}"><input type="hidden" name="id" value="<c:out value='${id}'/>"></c:if>
        <section class="people-form-section" aria-labelledby="person-basic-title"><h2 id="person-basic-title">基本资料</h2>
            <div class="settings-fields">
                <label class="field" for="person-name"><span class="field-label">姓名</span><input id="person-name" class="form-control" name="name" maxlength="64" value="<c:out value='${person.name}'/>" required></label>
                <label class="field" for="person-account"><span class="field-label">${isDoctor ? '医生工号' : '身份证号'}</span><input id="person-account" class="form-control" name="${isDoctor ? 'jobNumber' : 'idCardNumber'}" maxlength="${isDoctor ? 32 : 18}" value="<c:out value='${isDoctor ? person.jobNumber : person.idCardNumber}'/>" required></label>
                <label class="field" for="person-phone"><span class="field-label">联系电话</span><input id="person-phone" class="form-control" type="tel" name="phone" maxlength="32" value="<c:out value='${person.phone}'/>" required></label>
                <label class="field" for="person-email"><span class="field-label">电子邮箱</span><input id="person-email" class="form-control" type="email" name="email" maxlength="128" value="<c:out value='${person.email}'/>" required></label>
            </div>
            <div class="people-avatar-row"><div class="people-avatar"><span aria-hidden="true">${isDoctor ? '医' : '患'}</span><c:if test="${not empty person.avatar and person.avatar != '/images/avatar1.jpg' and person.avatar != '/images/avatar2.jpg'}"><c:url var="personPhoto" value="${person.avatar}" /></c:if><img id="person-avatar-preview" alt="当前头像" <c:choose><c:when test="${not empty personPhoto}">src="<c:out value='${personPhoto}'/>"</c:when><c:otherwise>hidden</c:otherwise></c:choose> onerror="this.hidden=true"></div><div class="people-upload"><label class="field-label" for="person-avatar">头像（可选）</label><input id="person-avatar" type="file" name="avatarFile" accept="image/jpeg,image/png,image/webp"><p class="directory-note">支持 JPG、PNG、WebP，最大 10 MB。${editing ? '不选择文件则保留当前头像。' : '不选择文件则使用默认头像。'}</p></div></div>
        </section>
        <c:if test="${isDoctor}"><section class="people-form-section" aria-labelledby="person-clinic-title"><h2 id="person-clinic-title">出诊资料</h2><div class="settings-fields">
            <label class="field" for="person-department"><span class="field-label">所属科室</span><select id="person-department" class="form-control" name="departmentId" required><option value="">请选择科室</option><c:forEach var="department" items="${peopleDepartments}"><option value="${department.departmentId}" <c:if test="${person.departmentId == department.departmentId}">selected</c:if>><c:out value="${department.departmentName}" /></option></c:forEach></select></label>
            <label class="field" for="person-title"><span class="field-label">医生职称</span><select id="person-title" class="form-control" name="professionalTitleId" required><option value="">请选择职称</option><c:forEach var="title" items="${peopleTitles}"><option value="${title.id}" <c:if test="${person.professionalTitleId == title.id}">selected</c:if>><c:out value="${title.titleName}" /></option></c:forEach></select></label>
            <label class="field" for="person-fee"><span class="field-label">挂号费（元）</span><input id="person-fee" class="form-control" type="number" name="registrationFee" min="0" step="0.01" value="<c:out value='${empty person.registrationFee ? 0 : person.registrationFee}'/>" required></label>
            <fmt:formatDate var="entryDate" value="${person.entryDate}" pattern="yyyy-MM-dd" /><label class="field" for="person-entry"><span class="field-label">入职日期</span><input id="person-entry" class="form-control" type="date" name="entryDate" value="${entryDate}" <c:choose><c:when test="${editing}">readonly</c:when><c:otherwise>required</c:otherwise></c:choose>></label>
        </div><label class="field" for="person-introduction"><span class="field-label">专业介绍</span><textarea id="person-introduction" class="form-control" name="introduction" rows="4"><c:out value="${person.introduction}" /></textarea></label></section></c:if>
        <section class="people-form-section" aria-labelledby="person-account-title"><h2 id="person-account-title">账户信息</h2>
            <div class="settings-fields"><label class="field" for="person-password"><span class="field-label">${editing ? '重设密码（可选）' : '初始密码'}</span><input id="person-password" class="form-control" type="password" name="password" autocomplete="new-password" aria-describedby="person-password-note" <c:if test="${not editing}">required</c:if>></label>
            <c:if test="${not isDoctor}"><label class="field" for="person-balance"><span class="field-label">账户余额（元）</span><input id="person-balance" class="form-control" name="balance" type="number" min="0" step="0.01" value="<c:out value='${empty person.balance ? 0 : person.balance}'/>" required></label></c:if></div>
            <p id="person-password-note" class="field-note">${editing ? '不修改密码请留空，系统保留原密码。' : '请设置该账号的首次登录密码。'}</p>
        </section>
        <p id="person-form-message" class="form-message" role="status" hidden></p>
        <div class="settings-actions"><button type="submit" class="button">保存${personLabel}资料</button><a class="reset-link" href="${pageContext.request.contextPath}/admin/${routePrefix}Management">取消并返回</a></div>
    </form>
    </c:otherwise></c:choose>
</main>
</body>
</html>
