<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>我的账户 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <script src="${pageContext.request.contextPath}/js/patient-settings.js" defer></script>
</head>
<body>
<main class="directory-page directory-page--embedded" data-patient-service="account">
    <div class="wrap">
        <div class="directory-heading"><h1 class="page-heading">我的账户</h1><p>查询账户余额，办理账户充值。</p></div>
        <div class="settings-layout">
            <section class="account-overview" aria-labelledby="balance-title">
                <h2 id="balance-title">账户余额</h2>
                <p class="account-balance"><span id="account-balance"><fmt:formatNumber value="${patientBack.balance}" pattern="0.00" /></span><small>元</small></p>
                <p class="balance-description">可用于本系统预约挂号时的账户余额缴费。</p>
                <dl class="identity-summary"><div><dt>账户姓名</dt><dd><c:out value="${patientBack.name}" /></dd></div><div><dt>身份证号</dt><dd><c:out value="${patientBack.idCardNumber}" /></dd></div></dl>
            </section>
            <section class="settings-section" aria-labelledby="recharge-title">
                <h2 class="section-heading" id="recharge-title">账户充值</h2>
                <p class="section-description">充值金额将计入当前患者账户。</p>
                <form id="account-form" class="settings-form" data-settings="account" method="post" action="${pageContext.request.contextPath}/patient/recharge" data-saved="${accountSaved == true}">
                    <label class="field" for="recharge-amount"><span class="field-label">充值金额（元）</span><input class="form-control" id="recharge-amount" name="amount" type="number" min="0.01" max="5000" step="0.01" placeholder="请输入充值金额" inputmode="decimal" aria-describedby="recharge-help" required></label>
                    <p class="field-note" id="recharge-help">单笔 0.01～5000 元，金额精确到分。</p>
                    <div class="settings-message form-message ${accountSaved == true ? 'success' : ''}" role="status" tabindex="-1" <c:if test="${accountSaved != true}">hidden</c:if>><c:if test="${accountSaved == true}">充值成功，账户余额已更新。</c:if></div>
                    <button class="button" type="submit">确认充值</button>
                </form>
                <p class="settings-note">充值用于系统内余额记账，当前未接入银行卡或第三方支付。</p>
            </section>
        </div>
    </div>
</main>
</body>
</html>
