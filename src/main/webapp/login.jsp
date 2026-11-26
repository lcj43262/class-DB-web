<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户登录 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
</head>
<body>
<c:set var="portalSection" value="login" />
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<main class="wrap">
    <div class="breadcrumb"><a href="${pageContext.request.contextPath}/patient/getDoctors">门诊服务</a><span>/</span>用户登录</div>
    <div class="login-layout">
        <section class="service-intro" aria-labelledby="service-title">
            <span class="section-kicker">就诊服务</span>
            <h1 id="service-title">预约挂号与就诊查询</h1>
            <p class="intro-description">登录后可查询医生出诊安排、预约门诊，查看个人就诊记录及账户信息。</p>
            <ol class="service-steps">
                <li><span class="step-number" aria-hidden="true">01</span><div><span class="step-title">查询科室与医生</span><span class="step-description">按科室、职称或医生姓名查找合适的门诊。</span></div></li>
                <li><span class="step-number" aria-hidden="true">02</span><div><span class="step-title">选择出诊时间</span><span class="step-description">查看排班、挂号费及可预约人数后提交预约。</span></div></li>
                <li><span class="step-number" aria-hidden="true">03</span><div><span class="step-title">查看就诊记录</span><span class="step-description">登录个人账户，查询历史就诊信息与医嘱。</span></div></li>
            </ol>
            <a class="intro-link" href="${pageContext.request.contextPath}/patient/getDoctors">暂不登录，先查询医生 →</a>
        </section>
        <section class="login-panel" aria-labelledby="login-title">
            <h2 id="login-title">用户登录</h2>
            <p class="login-lead">请选择身份，使用对应账号登录。</p>
            <c:if test="${param.requiredRole == 'patient'}"><p class="form-message" role="status">当前页面需要患者身份，请使用患者账号重新登录。</p></c:if>
            <c:if test="${param.registered == 'true'}"><p class="form-message success" role="status">注册已完成，请使用新账号登录。</p></c:if>
            <form id="login-form" action="${pageContext.request.contextPath}/login" method="post" data-context="${pageContext.request.contextPath}">
                <fieldset class="role-tabs">
                    <legend class="sr-only">登录身份</legend>
                    <label><input type="radio" name="identity" value="1" checked><span>患者</span></label>
                    <label><input type="radio" name="identity" value="2"><span>医生</span></label>
                    <label><input type="radio" name="identity" value="3"><span>管理员</span></label>
                </fieldset>
                <label class="field" for="username"><span class="field-label" id="account-label">身份证号</span>
                    <input class="form-control" id="username" name="username" type="text" placeholder="请输入身份证号" autocomplete="username" required maxlength="64">
                </label>
                <label class="field" for="password"><span class="field-label">登录密码</span>
                    <input class="form-control" id="password" name="password" type="password" placeholder="请输入登录密码" autocomplete="current-password" required>
                </label>
                <div class="field"><label class="field-label" for="captcha">验证码</label>
                    <div class="captcha-row">
                        <input class="form-control" id="captcha" name="code" type="text" placeholder="输入右侧验证码" inputmode="numeric" autocomplete="off" maxlength="4" pattern="[0-9]{4}" required aria-describedby="captcha-help">
                        <button class="captcha-button" id="refresh-captcha" type="button" aria-label="换一张验证码"><img id="captcha-image" src="${pageContext.request.contextPath}/backend/captServlet" alt="四位数字验证码" width="96" height="35"></button>
                    </div>
                </div>
                <p class="field-note" id="captcha-help">看不清？点击验证码图片刷新。</p>
                <p class="form-message" id="login-message" role="alert" aria-live="polite" hidden></p>
                <button class="button login-submit" id="login-submit" type="submit">登录</button>
                <p class="login-register">还没有账号？ <a href="${pageContext.request.contextPath}/register.jsp">注册账号</a></p>
            </form>
            <div class="login-notice">医生请使用工号登录，管理员请使用管理账号登录。请妥善保管账号，使用后及时退出。</div>
        </section>
    </div>
</main>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
<script src="${pageContext.request.contextPath}/js/portal-login.js" defer></script>
</body>
</html>
