<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html><html lang="zh-CN">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>修改密码 · 医生工作台</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css"><link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-workspace.css"><script src="${pageContext.request.contextPath}/js/doctor-account.js" defer></script></head>
<body class="doctor-page"><main class="directory-page directory-page--embedded clinical-page" data-doctor-service="password">
    <header class="directory-heading"><h1 class="page-heading">修改密码</h1><p>验证当前密码后设置新的登录密码。</p></header>
    <form id="doctor-account-form" class="doctor-account-form doctor-password-form" data-kind="password" data-saved="${doctorPasswordSaved == true}" method="post" action="${pageContext.request.contextPath}/backend/UpdateDoctorPwdServlet" enctype="multipart/form-data">
        <section class="doctor-account-section"><h2 class="section-heading">登录信息</h2><p class="doctor-account-label">医生工号：<c:out value="${doctorBack.jobNumber}" /></p>
            <label class="field" for="doctor-old-password"><span class="field-label">当前密码</span><input class="form-control" id="doctor-old-password" type="password" name="oldPassword" autocomplete="current-password" required></label><label class="field" for="doctor-new-password"><span class="field-label">新密码</span><input class="form-control" id="doctor-new-password" type="password" name="newPassword" autocomplete="new-password" required></label><label class="field" for="doctor-confirm-password"><span class="field-label">确认新密码</span><input class="form-control" id="doctor-confirm-password" type="password" name="newPassword2" autocomplete="new-password" required></label>
        </section>
        <p class="settings-message form-message ${doctorPasswordSaved == true ? 'success' : ''}" role="status" tabindex="-1" <c:if test="${doctorPasswordSaved != true and empty doctorAccountError}">hidden</c:if>><c:out value="${doctorPasswordSaved == true ? '登录密码已更新。下次登录请使用新密码。' : doctorAccountError}" /></p>
        <div class="settings-actions"><button class="button" type="submit">保存新密码</button><a class="reset-link" href="${pageContext.request.contextPath}/backend/GetCurrentDoctorPwdServlet">清空重填</a></div>
    </form>
</main></body></html>
