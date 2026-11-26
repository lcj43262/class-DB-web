<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>接诊与医嘱 · 医生工作台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-workspace.css">
    <script src="${pageContext.request.contextPath}/js/consultation-form.js" defer></script>
</head>
<body class="doctor-page">
<main class="directory-page directory-page--embedded clinical-page" data-doctor-service="appointments">
    <header class="directory-heading"><h1 class="page-heading">接诊与医嘱</h1><p>核对患者与预约信息，填写本次诊疗记录。</p></header>
    <div class="page-actions"><a class="clinical-action" href="${pageContext.request.contextPath}/appointmentList">返回预约列表</a></div>
    <c:choose>
        <c:when test="${not empty selectedAppointment and selectedAppointment.status == 'booked'}">
            <section class="consultation-context" aria-label="本次预约信息"><dl><div><dt>患者姓名</dt><dd><c:out value="${patientNames[selectedAppointment.patientId]}" /></dd></div><div><dt>接诊医生</dt><dd><c:out value="${displayDoctors[selectedAppointment.doctorId].name}" /></dd></div><div><dt>预约编号</dt><dd>#${selectedAppointment.appointmentId}</dd></div><div><dt>预约时间</dt><dd><fmt:formatDate value="${selectedAppointment.appointmentDate}" pattern="yyyy-MM-dd HH:mm" /></dd></div></dl></section>
            <form id="consultation-form" class="consultation-form" method="post" action="${pageContext.request.contextPath}/backend/updateConsultation">
                <input type="hidden" name="appointmentId" value="${selectedAppointment.appointmentId}">
                <input type="hidden" name="patientId" value="${selectedAppointment.patientId}">
                <input type="hidden" name="doctorId" value="${selectedAppointment.doctorId}">
                <h2 class="section-heading">就诊信息</h2>
                <div class="consultation-fields">
                    <label class="field" for="consultation-time"><span class="field-label">就诊时间</span><input id="consultation-time" class="form-control" type="datetime-local" name="consultationTime" value="${consultationTimeValue}" required></label>
                    <label class="field" for="registered"><span class="field-label">挂号情况</span><select id="registered" class="form-control" name="isHospitalRegistered"><option value="1">已挂号</option><option value="0">未挂号</option></select></label>
                    <label class="field" for="hospitalized"><span class="field-label">是否住院</span><select id="hospitalized" class="form-control" name="isHospitalized"><option value="0">否</option><option value="1">是</option></select></label>
                </div>
                <label class="field" for="medical-advice"><span class="field-label">医嘱 / 诊疗记录</span><textarea id="medical-advice" class="form-control medical-advice-input" name="medicalAdviceCase" rows="9" placeholder="请填写本次就诊情况、医嘱及复诊建议" aria-describedby="advice-note" required></textarea></label>
                <p class="field-note" id="advice-note">保存后将生成就诊记录，并将该预约标记为已接诊。提交前请核对内容。</p>
                <p id="consultation-message" class="form-message" role="status" hidden></p>
                <div class="settings-actions"><button class="button" type="submit">保存并完成接诊</button><a class="reset-link" href="${pageContext.request.contextPath}/appointmentList">返回列表</a></div>
            </form>
        </c:when>
        <c:otherwise><div class="empty-state"><h2>当前预约不可接诊</h2><p>预约可能已完成或取消，请返回列表核对。</p><a class="button button-secondary" href="${pageContext.request.contextPath}/appointmentList">返回预约列表</a></div></c:otherwise>
    </c:choose>
</main>
</body>
</html>
