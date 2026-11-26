<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="editing" value="${param.editing == 'true'}" />
<!DOCTYPE html><html lang="zh-CN">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>${editing ? '编辑' : '新增'}排班 · 管理中心</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css"><link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-workspace.css"><script src="${pageContext.request.contextPath}/js/admin-configuration.js" defer></script></head>
<body class="management-page"><main class="directory-page directory-page--embedded people-page" data-admin-section="schedules">
    <header class="directory-heading"><h1 class="page-heading">${editing ? '编辑' : '新增'}排班</h1><p>核对医生与出诊时间后保存。</p></header>
    <div class="page-actions"><a href="${pageContext.request.contextPath}/admin/scheduleManagement">返回排班列表</a></div>
    <c:choose><c:when test="${editing and empty schedule}"><div class="empty-state"><h2>排班不存在</h2><p>请返回列表重新选择。</p></div></c:when><c:otherwise>
    <form class="people-form configuration-form" action="${pageContext.request.contextPath}/admin/schedule${editing ? 'Edit' : 'Add'}" method="post">
        <c:if test="${editing}"><input type="hidden" name="id" value="${schedule.scheduleId}"></c:if>
        <section class="people-form-section"><h2>出诊安排</h2>
            <c:choose><c:when test="${editing}"><dl class="configuration-summary"><div><dt>接诊医生</dt><dd><c:out value="${scheduleDoctorNames[schedule.doctorId].name}" />（<c:out value="${scheduleDoctorNames[schedule.doctorId].jobNumber}" />）</dd></div><div><dt>出诊科室</dt><dd><c:out value="${peopleDepartmentNames[schedule.departmentId]}" /></dd></div></dl></c:when><c:otherwise><label class="field" for="schedule-doctor"><span class="field-label">接诊医生</span><select id="schedule-doctor" name="jobNumber" class="form-control" required><option value="">请选择医生</option><c:forEach var="doctor" items="${scheduleDoctors}"><option value="<c:out value='${doctor.jobNumber}'/>"><c:out value="${doctor.name}" /> · <c:out value="${doctor.jobNumber}" /> · <c:out value="${peopleDepartmentNames[doctor.departmentId]}" /></option></c:forEach></select></label></c:otherwise></c:choose>
            <fmt:formatDate var="scheduleDate" value="${schedule.date}" pattern="yyyy-MM-dd" /><fmt:formatDate var="scheduleTime" value="${schedule.date}" pattern="HH:mm" />
            <div class="settings-fields"><label class="field" for="schedule-date"><span class="field-label">出诊日期</span><input id="schedule-date" type="date" class="form-control" name="date" value="${scheduleDate}" required></label><label class="field" for="schedule-time"><span class="field-label">开始时间</span><input id="schedule-time" type="time" class="form-control" name="startTime" value="${scheduleTime}" required></label><label class="field" for="schedule-capacity"><span class="field-label">接诊名额（人）</span><input id="schedule-capacity" type="number" class="form-control" name="visitCount" min="0" step="1" value="${editing ? schedule.visitCount : 20}" required></label></div>
            <label class="field" for="schedule-remarks"><span class="field-label">排班备注</span><textarea id="schedule-remarks" class="form-control" name="remark" rows="4" maxlength="255" <c:if test="${editing}">readonly</c:if>><c:out value="${schedule.remarks}" /></textarea></label>
            <c:if test="${editing}"><p class="field-note">当前编辑支持调整日期、时间和名额，医生、科室及备注保持原记录。</p></c:if>
        </section><p class="form-message configuration-message" role="status" hidden></p><div class="settings-actions"><button type="submit" class="button">保存排班</button><a class="reset-link" href="${pageContext.request.contextPath}/admin/scheduleManagement">取消并返回</a></div>
    </form></c:otherwise></c:choose>
</main></body></html>
