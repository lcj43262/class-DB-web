<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>个人资料 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <script src="${pageContext.request.contextPath}/js/patient-settings.js" defer></script>
</head>
<body>
<main class="directory-page directory-page--embedded" data-patient-service="profile">
    <div class="wrap">
        <div class="directory-heading"><h1 class="page-heading">个人资料</h1><p>维护联系方式与登录信息。</p></div>
        <form id="profile-form" class="settings-form profile-form" data-settings="profile" method="post" action="${pageContext.request.contextPath}/patient/modifyPatient" enctype="multipart/form-data" data-saved="${profileSaved == true}">
            <section class="settings-section" aria-labelledby="identity-title">
                <h2 class="section-heading" id="identity-title">基本信息</h2>
                <div class="profile-identity">
                    <div class="patient-avatar" aria-label="当前头像">
                        <span aria-hidden="true">患</span>
                        <c:if test="${not empty patientBack.avatar and patientBack.avatar != '/images/avatar1.jpg' and patientBack.avatar != '/images/avatar2.jpg'}"><c:url var="patientPhoto" value="${patientBack.avatar}" /></c:if>
                        <img id="profile-avatar" alt="患者头像" <c:choose><c:when test="${not empty patientPhoto}">src="<c:out value='${patientPhoto}'/>"</c:when><c:otherwise>hidden</c:otherwise></c:choose> onerror="this.hidden=true">
                    </div>
                    <div class="profile-upload"><label class="field-label" for="profile-file">更换头像</label><input id="profile-file" type="file" name="avatar" accept="image/jpeg,image/png,image/webp"><p class="directory-note">支持 JPG、PNG、WebP；未选择文件时保留当前头像。</p></div>
                </div>
                <div class="settings-fields">
                    <label class="field" for="profile-name"><span class="field-label">姓名</span><input class="form-control" id="profile-name" value="<c:out value='${patientBack.name}'/>" readonly></label>
                    <label class="field" for="profile-id"><span class="field-label">身份证号</span><input class="form-control" id="profile-id" name="idCardNumber" value="<c:out value='${patientBack.idCardNumber}'/>" readonly></label>
                </div>
                <p class="field-note">姓名和身份证号为注册信息，如需更正请联系管理员。</p>
            </section>
            <section class="settings-section" aria-labelledby="contact-title">
                <h2 class="section-heading" id="contact-title">联系方式</h2>
                <div class="settings-fields">
                    <label class="field" for="profile-phone"><span class="field-label">联系电话</span><input class="form-control" id="profile-phone" name="phone" type="tel" maxlength="32" autocomplete="tel" value="<c:out value='${patientBack.phone}'/>" required></label>
                    <label class="field" for="profile-email"><span class="field-label">电子邮箱</span><input class="form-control" id="profile-email" name="email" type="email" maxlength="128" autocomplete="email" value="<c:out value='${patientBack.email}'/>" required></label>
                </div>
            </section>
            <section class="settings-section" aria-labelledby="security-title">
                <h2 class="section-heading" id="security-title">登录密码</h2>
                <label class="checkbox-label"><input id="change-password" type="checkbox" name="needChangePassword" value="true" aria-controls="password-fields" aria-expanded="false">修改登录密码</label>
                <p class="directory-note">仅修改联系方式时，无需填写密码。</p>
                <fieldset id="password-fields" class="password-fields" hidden disabled>
                    <legend class="sr-only">修改登录密码</legend>
                    <label class="field" for="current-password"><span class="field-label">当前密码</span><input class="form-control" id="current-password" name="oldPassword" type="password" autocomplete="current-password" required></label>
                    <div class="settings-fields">
                        <label class="field" for="new-password"><span class="field-label">新密码</span><input class="form-control" id="new-password" name="newPassword" type="password" autocomplete="new-password" required></label>
                        <label class="field" for="repeat-password"><span class="field-label">确认新密码</span><input class="form-control" id="repeat-password" name="newPassword2" type="password" autocomplete="new-password" required></label>
                    </div>
                </fieldset>
                <noscript><p class="directory-note">修改密码及预览头像需启用 JavaScript。</p></noscript>
            </section>
            <div class="settings-message form-message ${profileSaved == true ? 'success' : ''}" role="status" tabindex="-1" <c:if test="${profileSaved != true}">hidden</c:if>><c:if test="${profileSaved == true}">个人资料已保存。</c:if></div>
            <div class="settings-actions"><button class="button" type="submit">保存资料</button><a class="reset-link" href="${pageContext.request.contextPath}/patient/showBackPatient">重新载入</a></div>
        </form>
    </div>
</main>
</body>
</html>
