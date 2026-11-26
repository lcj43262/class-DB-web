<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>患者服务 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-workspace.css">
    <script src="${pageContext.request.contextPath}/js/patient-portal.js" defer></script>
</head>
<body class="patient-workspace">
<header class="workspace-header">
    <div class="workspace-brand"><a href="${pageContext.request.contextPath}/patient/index.jsp"><span class="brand-mark" aria-hidden="true"></span><span>门诊服务平台<small>患者服务</small></span></a></div>
    <div class="workspace-account"><span><c:out value="${sessionScope.name}" default="患者" /></span><span class="workspace-role">患者</span><a href="${pageContext.request.contextPath}/logout">退出登录</a></div>
</header>
<div class="workspace-layout">
    <aside class="workspace-sidebar">
        <p class="workspace-nav-title">门诊服务</p>
        <nav aria-label="患者服务导航">
            <a href="${pageContext.request.contextPath}/patient/getDoctors" target="right" aria-current="page">医生查询</a>
            <a href="${pageContext.request.contextPath}/patient/getDoctorSchedules" target="right">预约挂号</a>
            <a href="${pageContext.request.contextPath}/patient/getConsultationList" target="right" data-service="history">就诊记录</a>
            <p class="workspace-nav-title">个人中心</p>
            <a href="${pageContext.request.contextPath}/patient/showBackAccount" target="right" data-service="account">我的账户</a>
            <a href="${pageContext.request.contextPath}/patient/showBackPatient" target="right" data-service="profile">个人资料</a>
            <a href="${pageContext.request.contextPath}/admin/announcementManagement?identity=patient" target="right" data-service="announcements">通知公告</a>
        </nav>
        <p class="workspace-sidebar-note">预约、费用与就诊信息<br>以系统实际记录为准。</p>
    </aside>
    <main class="workspace-main">
        <div class="workspace-location"><span>患者服务</span><span aria-hidden="true">/</span><span id="current-service">医生查询</span></div>
        <div class="workspace-surface"><iframe id="service-frame" name="right" src="${pageContext.request.contextPath}/patient/getDoctors" title="医生查询" class="service-frame"></iframe></div>
        <noscript><p class="directory-note">请启用 JavaScript 以自动调整页面高度；也可<a href="${pageContext.request.contextPath}/patient/getDoctors">直接打开医生查询</a>。</p></noscript>
    </main>
</div>
</body>
</html>
