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
<body class="patient-portal">
<div class="utility-bar">
    <div class="wrap utility-inner">
        <span>门诊服务 · 出诊安排以科室实际排班为准</span>
        <div class="utility-links"><span><c:out value="${sessionScope.name}" default="患者" />，您好</span><a href="${pageContext.request.contextPath}/logout">退出登录</a></div>
    </div>
</div>
<header class="site-header patient-header">
    <div class="wrap header-inner">
        <a class="brand" href="${pageContext.request.contextPath}/patient/index.jsp"><span class="brand-mark" aria-hidden="true"></span><span><span class="brand-name">门诊服务平台</span><span class="brand-caption">预约挂号 / 就诊信息查询</span></span></a>
        <span class="patient-header-label">患者服务</span>
    </div>
    <nav class="patient-nav" aria-label="患者服务导航">
        <div class="wrap patient-nav-inner">
            <a href="${pageContext.request.contextPath}/patient/getDoctors" target="right" aria-current="page">医生查询</a>
            <a href="${pageContext.request.contextPath}/patient/getDoctorSchedules" target="right">预约挂号</a>
            <a href="${pageContext.request.contextPath}/patient/getConsultationList" target="right" data-service="history">就诊记录</a>
            <a href="${pageContext.request.contextPath}/patient/showBackAccount" target="right" data-service="account">我的账户</a>
            <a href="${pageContext.request.contextPath}/patient/showBackPatient" target="right" data-service="profile">个人资料</a>
            <a href="${pageContext.request.contextPath}/admin/announcementManagement?identity=patient" target="right" data-service="announcements">通知公告</a>
        </div>
    </nav>
</header>
<main class="wrap patient-main">
    <div class="breadcrumb">患者服务<span>/</span><span id="current-service">医生查询</span></div>
    <div class="patient-content">
        <iframe id="service-frame" name="right" src="${pageContext.request.contextPath}/patient/getDoctors" title="医生查询" class="service-frame"></iframe>
    </div>
    <noscript><p class="directory-note">请启用 JavaScript 以自动调整页面高度；也可<a href="${pageContext.request.contextPath}/patient/getDoctors">直接打开医生查询</a>。</p></noscript>
</main>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
</body>
</html>
