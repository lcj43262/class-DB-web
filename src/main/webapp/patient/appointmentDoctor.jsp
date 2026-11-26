<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>预约挂号 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
    <script src="${pageContext.request.contextPath}/js/appointment-booking.js" defer></script>
</head>
<body>
<main class="directory-page directory-page--embedded schedule-page" data-context="${pageContext.request.contextPath}">
    <div class="wrap">
        <div class="directory-heading"><h1 class="page-heading">预约挂号</h1><p>查询出诊安排，选择合适的就诊时段。</p></div>
        <ol class="booking-steps" aria-label="预约流程"><li class="is-current"><span>1</span> 查询医生与时段</li><li><span>2</span> 确认预约与缴费方式</li><li><span>3</span> 按预约时间就诊</li></ol>
        <form class="directory-form" action="${pageContext.request.contextPath}/patient/getDoctorSchedules" method="get">
            <section class="filter-panel" aria-label="筛选出诊安排">
                <div class="filter-row schedule-filters">
                    <label class="field" for="schedule-name"><span class="field-label">医生姓名</span><input class="form-control" id="schedule-name" name="name" placeholder="请输入医生姓名" maxlength="64" value="<c:out value='${condition_name}'/>"></label>
                    <div class="field">
                        <label class="field-label" for="schedule-department">所属科室</label>
                        <select class="form-control" id="schedule-department" name="departmentId">
                            <option value="0">全部科室</option>
                            <c:forEach var="department" items="${scheduleDepartments}"><option value="${department.departmentId}" <c:if test="${condition_departmentId == department.departmentId}">selected</c:if>><c:out value="${department.departmentName}" /></option></c:forEach>
                        </select>
                    </div>
                    <label class="field" for="schedule-date"><span class="field-label">就诊日期</span><input class="form-control" id="schedule-date" type="date" name="date" value="<c:out value='${condition_date}'/>"></label>
                    <div class="filter-actions"><button class="button" type="submit" name="pageIndex" value="1">查询</button><a class="reset-link" href="${pageContext.request.contextPath}/patient/getDoctorSchedules">重置</a></div>
                </div>
                <details class="advanced-filters" <c:if test="${(not empty condition_titleId and condition_titleId != '0') or (not empty condition_minFee and condition_minFee != '-1') or (not empty condition_maxFee and condition_maxFee != '-1')}">open</c:if>>
                    <summary>更多筛选：医生职称 / 挂号费</summary>
                    <div class="advanced-row">
                        <div class="field">
                            <label class="field-label" for="schedule-title">医生职称</label>
                            <select class="form-control" id="schedule-title" name="professionalTitleId"><option value="0">全部职称</option><c:forEach var="title" items="${scheduleTitles}"><option value="${title.id}" <c:if test="${condition_titleId == title.id}">selected</c:if>><c:out value="${title.titleName}" /></option></c:forEach></select>
                        </div>
                        <label class="field" for="schedule-min-fee"><span class="field-label">最低挂号费（元）</span><input class="form-control" id="schedule-min-fee" type="number" min="0" step="0.01" name="minFee" placeholder="不限" value="<c:out value='${condition_minFee == "-1" ? "" : condition_minFee}'/>"></label>
                        <label class="field" for="schedule-max-fee"><span class="field-label">最高挂号费（元）</span><input class="form-control" id="schedule-max-fee" type="number" min="0" step="0.01" name="maxFee" placeholder="不限" value="<c:out value='${condition_maxFee == "-1" ? "" : condition_maxFee}'/>"></label>
                    </div>
                </details>
            </section>
            <div class="result-bar"><h2>出诊安排</h2><span class="result-count">共 <strong><c:out value="${totalScheduleCount}" default="0" /></strong> 个出诊时段</span></div>
            <div id="booking-feedback" class="booking-feedback" role="status" tabindex="-1" hidden></div>
            <jsp:useBean id="currentTime" class="java.util.Date" />
            <c:forEach var="schedule" items="${doctorScheduleList}">
                <c:set var="expired" value="${schedule.scheduledAt.time le currentTime.time}" />
                <article class="schedule-row">
                    <div class="schedule-time"><strong><fmt:formatDate value="${schedule.scheduledAt}" pattern="MM-dd" /></strong><span><fmt:formatDate value="${schedule.scheduledAt}" pattern="yyyy年 EEEE" /></span><span class="schedule-clock"><fmt:formatDate value="${schedule.scheduledAt}" pattern="HH:mm" /></span></div>
                    <div class="schedule-doctor">
                        <h2 class="doctor-name"><c:out value="${schedule.doctorName}" /><span class="doctor-title"><c:out value="${schedule.professionalTitleName}" /></span></h2>
                        <p class="doctor-department"><c:out value="${schedule.departmentName}" /></p>
                        <p class="schedule-remarks"><c:out value="${schedule.remarks}" default="暂无排班备注" /></p>
                        <details class="doctor-details"><summary>联系信息</summary><p>联系电话：<c:out value="${schedule.phone}" default="暂无" /></p></details>
                    </div>
                    <div class="schedule-availability">
                        <c:choose><c:when test="${expired}"><span class="slot-unavailable">时段已结束</span></c:when><c:when test="${schedule.availableSlots le 0}"><span class="slot-unavailable">号源已满</span></c:when><c:otherwise><span>剩余 <strong><c:out value="${schedule.availableSlots}" /></strong> 个号源</span></c:otherwise></c:choose>
                        <span class="schedule-fee"><fmt:formatNumber value="${schedule.registrationFee}" pattern="0.00" /><small> 元 / 次</small></span>
                    </div>
                    <div class="schedule-action">
                        <button class="button booking-trigger" type="button" data-schedule-id="${schedule.scheduleId}" data-doctor="<c:out value='${schedule.doctorName}'/>" data-department="<c:out value='${schedule.departmentName}'/>" data-time="<fmt:formatDate value='${schedule.scheduledAt}' pattern='yyyy-MM-dd HH:mm'/>" data-fee="${schedule.registrationFee}" <c:if test="${expired or schedule.availableSlots le 0}">disabled</c:if>><c:choose><c:when test="${expired}">已结束</c:when><c:when test="${schedule.availableSlots le 0}">已约满</c:when><c:otherwise>预约此时段</c:otherwise></c:choose></button>
                    </div>
                </article>
            </c:forEach>
            <c:if test="${empty doctorScheduleList}"><div class="empty-state"><h2>暂无符合条件的出诊安排</h2><p>请更换日期、科室或医生姓名后重试。</p><a class="button button-secondary" href="${pageContext.request.contextPath}/patient/getDoctorSchedules">查看全部排班</a></div></c:if>
            <c:if test="${pageNum > 0}">
                <nav class="pagination" aria-label="出诊安排分页">
                    <span class="page-status">第 <c:out value="${pageIndex}" /> / <c:out value="${pageNum}" /> 页</span>
                    <button class="page-button" type="submit" name="pageIndex" value="${pageIndex - 1}" <c:if test="${pageIndex <= 1}">disabled</c:if>>上一页</button>
                    <c:forEach var="number" items="${pageNumArr}"><button class="page-button" type="submit" name="pageIndex" value="${number}" <c:if test="${number == pageIndex}">aria-current="page"</c:if>>${number}</button></c:forEach>
                    <button class="page-button" type="submit" name="pageIndex" value="${pageIndex + 1}" <c:if test="${pageIndex >= pageNum}">disabled</c:if>>下一页</button>
                </nav>
            </c:if>
        </form>
        <aside class="booking-notice"><h2>预约须知</h2><p>预约前请核对医生、科室与就诊时间。选择窗口缴费的患者，请在就诊前完成缴费；选择账户余额缴费，请确保余额充足。出诊安排以科室实际排班为准。</p></aside>
        <noscript><p class="form-message">预约确认需要 JavaScript，请启用后重试。</p></noscript>
    </div>
</main>
<dialog id="booking-dialog" class="booking-dialog" aria-labelledby="booking-title">
    <form id="booking-confirmation">
        <div class="dialog-heading"><h2 id="booking-title">确认预约</h2><button type="button" class="dialog-close" aria-label="关闭预约确认">×</button></div>
        <p class="dialog-lead">请核对以下信息，并选择缴费方式。</p>
        <dl class="booking-summary"><div><dt>就诊医生</dt><dd id="booking-doctor"></dd></div><div><dt>就诊科室</dt><dd id="booking-department"></dd></div><div><dt>就诊时间</dt><dd id="booking-time"></dd></div><div><dt>挂号费用</dt><dd id="booking-fee"></dd></div></dl>
        <fieldset class="payment-options"><legend>缴费方式</legend><label><input type="radio" name="payment" value="counter" checked><span>窗口缴费<small>预约成功后，前往医院窗口缴费。</small></span></label><label><input type="radio" name="payment" value="balance"><span>账户余额<small>从本系统账户余额扣除挂号费用。</small></span></label></fieldset>
        <p id="booking-error" class="form-message" role="alert" hidden></p>
        <div class="dialog-actions"><button type="button" class="button button-secondary dialog-close">返回</button><button id="booking-submit" type="submit" class="button">确认预约</button></div>
    </form>
</dialog>
</body>
</html>
