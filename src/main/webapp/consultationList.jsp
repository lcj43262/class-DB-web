<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>就诊记录 · 医生工作台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-workspace.css">
</head>
<body class="doctor-page">
<main class="directory-page directory-page--embedded clinical-page" data-doctor-service="consultations">
    <header class="directory-heading"><h1 class="page-heading">就诊记录</h1><p>查阅已登记的就诊信息及医嘱。</p></header>
    <div class="page-actions"><a class="button button-secondary" href="${pageContext.request.contextPath}/consultationList">刷新列表</a></div>
    <div class="result-bar"><h2>就诊信息</h2><span class="result-count">共 ${pageInfo.total} 条记录</span></div>
    <c:forEach var="consultation" items="${consultationList}">
        <article class="history-record">
            <div class="history-record-heading"><span class="record-number">记录 #${consultation.consultationId}</span><time><fmt:formatDate value="${consultation.consultationTime}" pattern="yyyy-MM-dd HH:mm" /></time></div>
            <div class="clinical-record-summary"><h3><c:out value="${patientNames[consultation.patientId]}" default="未关联患者" /></h3><span>接诊医生：<c:out value="${displayDoctors[consultation.doctorId].name}" default="未关联医生" /></span><span>挂号：<c:choose><c:when test="${consultation.isHospitalRegistered == 1}">已挂号</c:when><c:otherwise>未挂号</c:otherwise></c:choose></span><span>住院：<c:choose><c:when test="${consultation.isHospitalized == 1}">是</c:when><c:otherwise>否</c:otherwise></c:choose></span></div>
            <div class="medical-advice"><h4>医嘱 / 诊疗记录</h4><p><c:out value="${empty consultation.medicalAdviceCase ? '暂无医嘱内容' : consultation.medicalAdviceCase}" /></p></div>
        </article>
    </c:forEach>
    <c:if test="${empty consultationList}"><div class="empty-state"><h2>暂无就诊记录</h2><p>完成接诊后，诊疗信息将在此处展示。</p></div></c:if>
    <c:set var="listPath" value="/consultationList" /><%@ include file="/WEB-INF/views/common/doctor-pagination.jspf" %>
</main>
</body>
</html>
