<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>患者预约 · 医生工作台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-workspace.css">
</head>
<body class="doctor-page">
<main class="directory-page directory-page--embedded clinical-page" data-doctor-service="appointments">
    <header class="directory-heading"><h1 class="page-heading">患者预约</h1><p>核对预约信息后进入接诊，完成医嘱录入。</p></header>
    <div class="page-actions"><a class="button button-secondary" href="${pageContext.request.contextPath}/appointmentList">刷新列表</a></div>
    <div class="result-bar"><h2>预约列表</h2><span class="result-count">共 ${pageInfo.total} 条预约</span></div>
    <div class="clinical-table-wrap"><table class="portal-table clinical-table">
        <caption class="sr-only">患者预约列表</caption>
        <thead><tr><th scope="col">预约编号</th><th scope="col">患者</th><th scope="col">接诊医生</th><th scope="col">预约时间</th><th scope="col">状态</th><th scope="col">操作</th></tr></thead>
        <tbody>
        <c:forEach var="appointment" items="${appointmentList}">
            <tr><td class="record-number">#${appointment.appointmentId}</td><td class="clinical-person"><c:out value="${patientNames[appointment.patientId]}" default="未关联患者" /></td><td><c:out value="${displayDoctors[appointment.doctorId].name}" default="未关联医生" /></td><td><fmt:formatDate value="${appointment.appointmentDate}" pattern="yyyy-MM-dd HH:mm" /></td>
                <td><c:choose><c:when test="${appointment.status == 'booked'}"><span class="clinical-status status-pending">待接诊</span></c:when><c:when test="${appointment.status == 'completed'}"><span class="clinical-status status-complete">已接诊</span></c:when><c:when test="${appointment.status == 'canceled'}"><span class="clinical-status">已取消</span></c:when><c:otherwise><span class="clinical-status"><c:out value="${appointment.status}" default="未标注" /></span></c:otherwise></c:choose></td>
                <td><c:choose><c:when test="${appointment.status == 'booked'}"><c:url var="consultationUrl" value="/backend/updateConsultationView"><c:param name="appointmentId" value="${appointment.appointmentId}" /><c:param name="patientId" value="${appointment.patientId}" /><c:param name="doctorId" value="${appointment.doctorId}" /></c:url><a class="clinical-action" href="<c:out value='${consultationUrl}'/>">进入接诊</a></c:when><c:otherwise><span class="clinical-muted">无需接诊</span></c:otherwise></c:choose></td>
            </tr>
        </c:forEach>
        </tbody>
    </table></div>
    <c:if test="${empty appointmentList}"><div class="empty-state"><h2>暂无预约记录</h2><p>患者提交的预约信息将在此处展示。</p></div></c:if>
    <c:set var="listPath" value="/appointmentList" /><%@ include file="/WEB-INF/views/common/doctor-pagination.jspf" %>
    <p class="directory-note">接诊前请核对患者、接诊医生与预约时间。</p>
</main>
</body>
</html>
