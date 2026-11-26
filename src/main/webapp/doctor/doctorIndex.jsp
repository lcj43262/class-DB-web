<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>医生工作台 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <script src="${pageContext.request.contextPath}/js/doctor-workspace.js" defer></script>
</head>
<body class="service-portal">
<c:set var="portalRole" value="doctor" />
<%@ include file="/WEB-INF/views/common/service-header.jspf" %>
<main class="wrap portal-main">
    <div class="breadcrumb">医生工作台<span>/</span><span class="portal-current" id="workspace-section">患者预约</span></div>
    <div class="portal-content">
        <iframe id="doctor-frame" name="right" src="${pageContext.request.contextPath}/appointmentList" title="患者预约" class="service-frame" data-context="${pageContext.request.contextPath}"></iframe>
    </div>
    <noscript><p class="directory-note">请启用 JavaScript 以自动调整页面高度；也可<a href="${pageContext.request.contextPath}/appointmentList">直接打开患者预约</a>。</p></noscript>
</main>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
</body>
</html>
