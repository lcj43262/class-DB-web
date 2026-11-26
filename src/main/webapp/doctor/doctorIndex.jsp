<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>医生工作台 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-workspace.css">
    <script src="${pageContext.request.contextPath}/js/doctor-workspace.js" defer></script>
</head>
<body class="doctor-workspace">
<header class="workspace-header">
    <div class="workspace-brand"><a href="${pageContext.request.contextPath}/doctor/doctorIndex.jsp"><span class="brand-mark" aria-hidden="true"></span><span>门诊服务平台<small>医生工作台</small></span></a></div>
    <div class="workspace-account"><span><c:out value="${sessionScope.name}" default="医生" /></span><span class="workspace-role">医生</span><a href="${pageContext.request.contextPath}/logout">退出登录</a></div>
</header>
<div class="workspace-layout">
    <aside class="workspace-sidebar">
        <p class="workspace-nav-title">门诊业务</p>
        <nav aria-label="医生工作导航">
            <a href="${pageContext.request.contextPath}/appointmentList" target="right" data-service="appointments" aria-current="page"><span aria-hidden="true">01</span>患者预约</a>
            <a href="${pageContext.request.contextPath}/consultationList" target="right" data-service="consultations"><span aria-hidden="true">02</span>就诊记录</a>
            <a href="${pageContext.request.contextPath}/backend/doctorScheduleListServlet" target="right" data-service="schedules"><span aria-hidden="true">03</span>排班查询</a>
            <p class="workspace-nav-title">账户管理</p>
            <a href="${pageContext.request.contextPath}/backend/currentDoctorInfoServlet" target="right" data-service="profile"><span aria-hidden="true">04</span>个人信息</a>
            <a href="${pageContext.request.contextPath}/backend/GetCurrentDoctorPwdServlet" target="right" data-service="password"><span aria-hidden="true">05</span>修改密码</a>
        </nav>
        <p class="workspace-sidebar-note">出诊安排与预约状态<br>以系统实际记录为准。</p>
    </aside>
    <main class="workspace-main">
        <div class="workspace-location"><span>医生工作台</span><span aria-hidden="true">/</span><span id="workspace-section">患者预约</span></div>
        <div class="workspace-surface"><iframe id="doctor-frame" name="right" src="${pageContext.request.contextPath}/appointmentList" title="患者预约" class="service-frame"></iframe></div>
    </main>
</div>
</body>
</html>
