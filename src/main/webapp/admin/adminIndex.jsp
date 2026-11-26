<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>管理中心 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-workspace.css">
    <script src="${pageContext.request.contextPath}/js/admin-workspace.js" defer></script>
</head>
<body class="admin-workspace">
<header class="management-header">
    <a class="management-brand" href="${pageContext.request.contextPath}/admin/adminIndex.jsp"><span class="brand-mark" aria-hidden="true"></span><span>门诊服务平台<small>管理中心</small></span></a>
    <div class="management-account"><span><c:out value="${sessionScope.name}" default="管理员" /></span><span class="management-role">管理员</span><a href="${pageContext.request.contextPath}/logout">退出登录</a></div>
</header>
<div class="management-layout">
    <aside class="management-sidebar">
        <nav aria-label="管理员导航">
            <a href="${pageContext.request.contextPath}/admin/welcome.jsp" target="right" data-section="home" aria-current="page">管理首页</a>
            <p class="management-group">人员管理</p>
            <a href="${pageContext.request.contextPath}/admin/patientManagement" target="right" data-section="patients">患者管理</a>
            <a href="${pageContext.request.contextPath}/admin/doctorManagement" target="right" data-section="doctors">医生管理</a>
            <p class="management-group">门诊配置</p>
            <a href="${pageContext.request.contextPath}/rootDepartment" target="right" data-section="departments">科室管理</a>
            <a href="${pageContext.request.contextPath}/admin/scheduleManagement" target="right" data-section="schedules">排班管理</a>
            <p class="management-group">信息发布</p>
            <a href="${pageContext.request.contextPath}/admin/announcementManagement" target="right" data-section="announcements">公告管理</a>
        </nav>
        <p class="management-sidebar-note">维护基础资料与门诊安排<br>请核对信息后保存。</p>
    </aside>
    <main class="management-main">
        <div class="management-location" aria-label="当前位置"><a href="${pageContext.request.contextPath}/admin/welcome.jsp" target="right">管理中心</a><span aria-hidden="true">/</span><span id="management-section">管理首页</span><span id="management-detail" hidden></span></div>
        <div class="management-surface"><iframe id="management-frame" name="right" src="${pageContext.request.contextPath}/admin/welcome.jsp" title="管理首页" class="management-frame" data-context="${pageContext.request.contextPath}"></iframe></div>
    </main>
</div>
</body>
</html>
