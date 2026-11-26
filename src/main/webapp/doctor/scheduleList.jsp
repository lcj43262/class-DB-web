<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>排班查询 · 医生工作台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-workspace.css">
</head>
<body class="doctor-page">
<main class="directory-page directory-page--embedded clinical-page" data-doctor-service="schedules">
    <header class="directory-heading"><h1 class="page-heading">排班查询</h1><p>查看出诊时间、接诊名额及排班备注。</p></header>
    <div class="page-actions"><a class="button button-secondary" href="${pageContext.request.contextPath}/backend/doctorScheduleListServlet">刷新列表</a></div>
    <div class="result-bar"><h2>排班列表</h2><span class="result-count">共 ${pageInfo.total} 条排班</span></div>
    <div class="clinical-table-wrap"><table class="portal-table clinical-table schedule-table"><caption class="sr-only">医生排班列表</caption><thead><tr><th scope="col">出诊时间</th><th scope="col">医生 / 工号</th><th scope="col">科室</th><th scope="col">接诊名额</th><th scope="col">排班状态</th><th scope="col">备注</th></tr></thead><tbody>
        <c:forEach var="schedule" items="${ScheduleList}"><tr><td><fmt:formatDate value="${schedule.date}" pattern="yyyy-MM-dd" /><small class="cell-secondary"><fmt:formatDate value="${schedule.date}" pattern="EEEE HH:mm" /></small></td><td><span class="clinical-person"><c:out value="${displayDoctors[schedule.doctorId].name}" default="未关联医生" /></span><small class="cell-secondary"><c:out value="${displayDoctors[schedule.doctorId].jobNumber}" /></small></td><td><c:out value="${departmentNames[schedule.departmentId]}" default="未关联科室" /></td><td><strong class="schedule-capacity">${schedule.visitCount}</strong> 人</td><td><span class="clinical-status ${schedule.isAvailable == 1 ? 'status-complete' : ''}">${schedule.isAvailable == 1 ? '正常出诊' : '暂停出诊'}</span></td><td class="table-remarks"><c:out value="${schedule.remarks}" default="暂无备注" /></td></tr></c:forEach>
    </tbody></table></div>
    <c:if test="${empty ScheduleList}"><div class="empty-state"><h2>暂无排班信息</h2><p>管理员维护的排班信息将在此处展示。</p></div></c:if>
    <c:set var="listPath" value="/backend/doctorScheduleListServlet" /><%@ include file="/WEB-INF/views/common/doctor-pagination.jspf" %>
    <p class="directory-note">如需调整出诊时间或接诊名额，请联系排班管理员。</p>
</main>
</body>
</html>
