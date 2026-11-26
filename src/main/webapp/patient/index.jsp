<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>患者服务 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <script src="${pageContext.request.contextPath}/js/patient-portal.js" defer></script>
</head>
<body class="service-portal">
<c:set var="portalRole" value="patient" />
<%@ include file="/WEB-INF/views/common/service-header.jspf" %>
<main class="wrap portal-main">
    <div class="breadcrumb">患者服务<span>/</span><span class="portal-current" id="current-service">医生查询</span></div>
    <div class="portal-content">
        <iframe id="service-frame" name="right" src="${pageContext.request.contextPath}/patient/getDoctors" title="医生查询" class="service-frame" data-context="${pageContext.request.contextPath}"></iframe>
    </div>
    <noscript><p class="directory-note">请启用 JavaScript 以自动调整页面高度；也可<a href="${pageContext.request.contextPath}/patient/getDoctors">直接打开医生查询</a>。</p></noscript>
</main>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
</body>
</html>
