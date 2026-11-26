<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>管理中心 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <script src="${pageContext.request.contextPath}/js/admin-workspace.js" defer></script>
</head>
<body class="service-portal">
<c:set var="portalRole" value="admin" />
<%@ include file="/WEB-INF/views/common/service-header.jspf" %>
<main class="wrap portal-main">
    <div class="breadcrumb">管理中心<span>/</span><span class="portal-current" id="management-section">管理首页</span><span id="management-detail" hidden></span></div>
    <div class="portal-content">
        <iframe id="management-frame" name="right" src="${pageContext.request.contextPath}/admin/welcome.jsp" title="管理首页" class="service-frame" data-context="${pageContext.request.contextPath}"></iframe>
    </div>
    <noscript><p class="directory-note">请启用 JavaScript 以自动调整页面高度；也可<a href="${pageContext.request.contextPath}/admin/welcome.jsp">直接打开管理首页</a>。</p></noscript>
</main>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
</body>
</html>
