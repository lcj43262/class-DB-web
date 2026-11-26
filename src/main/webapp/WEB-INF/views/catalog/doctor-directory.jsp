<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>医生查询 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
</head>
<body>
<c:set var="embedded" value="${param.embedded == 'true'}" />
<c:set var="portalSection" value="doctors" />
<c:if test="${not embedded}"><%@ include file="/WEB-INF/views/common/header.jspf" %></c:if>
<main class="directory-page ${embedded ? 'directory-page--embedded' : ''}">
    <div class="wrap">
        <c:if test="${not embedded}"><div class="breadcrumb"><a href="${pageContext.request.contextPath}/patient/getDoctors">门诊服务</a><span>/</span>医生查询</div></c:if>
        <div class="directory-heading"><h1 class="page-heading">医生查询</h1><p>了解医生信息，按需选择出诊科室。</p></div>
        <form class="directory-form" action="${pageContext.request.contextPath}/patient/getDoctors" method="get">
            <section class="filter-panel" aria-label="筛选医生">
                <div class="filter-row">
                    <label class="field" for="doctor-name"><span class="field-label">医生姓名</span><input class="form-control" id="doctor-name" name="name" placeholder="请输入医生姓名" value="<c:out value='${condition_name}'/>" maxlength="64"></label>
                    <div class="field"><label class="field-label" for="department">所属科室</label><select class="form-control" id="department" name="departmentId">
                        <option value="0">全部科室</option>
                        <c:forEach var="department" items="${directoryDepartments}"><option value="${department.departmentId}" <c:if test="${condition_departmentId == department.departmentId}">selected</c:if>><c:out value="${department.departmentName}" /></option></c:forEach>
                    </select></div>
                    <div class="field"><label class="field-label" for="professional-title">医生职称</label><select class="form-control" id="professional-title" name="professionalTitleId">
                        <option value="0">全部职称</option>
                        <c:forEach var="title" items="${directoryTitles}"><option value="${title.id}" <c:if test="${condition_titleId == title.id}">selected</c:if>><c:out value="${title.titleName}" /></option></c:forEach>
                    </select></div>
                    <div class="filter-actions"><button class="button" type="submit" name="pageIndex" value="1">查询</button><a class="reset-link" href="${pageContext.request.contextPath}/patient/getDoctors">重置</a></div>
                </div>
                <details class="advanced-filters" <c:if test="${not empty condition_jobNumber or (not empty condition_minFee and condition_minFee != '-1') or (not empty condition_maxFee and condition_maxFee != '-1')}">open</c:if>>
                    <summary>更多筛选：挂号费 / 医生工号</summary>
                    <div class="advanced-row">
                        <label class="field" for="minimum-fee"><span class="field-label">最低挂号费（元）</span><input class="form-control" id="minimum-fee" name="minFee" type="number" min="0" step="0.01" placeholder="不限" value="<c:out value='${condition_minFee == "-1" ? "" : condition_minFee}'/>"></label>
                        <label class="field" for="maximum-fee"><span class="field-label">最高挂号费（元）</span><input class="form-control" id="maximum-fee" name="maxFee" type="number" min="0" step="0.01" placeholder="不限" value="<c:out value='${condition_maxFee == "-1" ? "" : condition_maxFee}'/>"></label>
                        <label class="field" for="job-number"><span class="field-label">医生工号</span><input class="form-control" id="job-number" name="jobNumber" placeholder="按工号精确查询" maxlength="64" value="<c:out value='${condition_jobNumber}'/>"></label>
                    </div>
                </details>
            </section>
            <div class="result-bar"><h2>医生列表</h2><span class="result-count">共找到 <strong><c:out value="${totalDoctorCount}" default="0" /></strong> 位医生</span></div>
            <c:forEach var="doctor" items="${doctorList}">
                <article class="doctor-row" aria-label="<c:out value='${doctor.name}'/>">
                    <c:set var="placeholderPortrait" value="${empty doctor.avatar or doctor.avatar == '/images/avatar1.jpg' or doctor.avatar == '/images/avatar2.jpg'}" />
                    <c:url var="doctorPhoto" value="${placeholderPortrait ? '/images/doctor-placeholder.svg' : doctor.avatar}" />
                    <img class="doctor-photo" src="<c:out value='${doctorPhoto}'/>" alt="<c:out value='${doctor.name}'/>的头像" width="88" height="112" loading="lazy" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/doctor-placeholder.svg'">
                    <div class="doctor-info">
                        <div class="doctor-name-line"><h2 class="doctor-name"><c:out value="${doctor.name}" /></h2><span class="doctor-title"><c:out value="${directoryTitleNames[doctor.professionalTitleId]}" default="职称待完善" /></span></div>
                        <p class="doctor-department"><c:out value="${directoryDepartmentNames[doctor.departmentId]}" default="科室待完善" /></p>
                        <p class="doctor-description"><strong>专业介绍：</strong><c:out value="${doctor.introduction}" default="暂无介绍" /></p>
                        <details class="doctor-details"><summary>更多信息</summary><p>医生工号：<c:out value="${doctor.jobNumber}" />　联系电话：<c:out value="${doctor.phone}" default="暂无" /><br>电子邮箱：<c:out value="${doctor.email}" default="暂无" /></p></details>
                    </div>
                    <div class="doctor-action"><p class="fee-label">挂号费</p><p class="doctor-fee"><c:out value="${doctor.registrationFee}" /><small>元</small></p>
                        <c:choose>
                            <c:when test="${sessionScope.identity == '1'}"><c:url var="scheduleUrl" value="/patient/getDoctorSchedules"><c:param name="name" value="${doctor.name}" /></c:url><a class="button" href="<c:out value='${scheduleUrl}'/>">查看出诊</a></c:when>
                            <c:otherwise><a class="button button-secondary" href="${pageContext.request.contextPath}/login.jsp" target="_top">登录后预约</a></c:otherwise>
                        </c:choose>
                    </div>
                </article>
            </c:forEach>
            <c:if test="${empty doctorList}"><div class="empty-state"><h2>暂无符合条件的医生</h2><p>请尝试其他姓名、科室或挂号费范围。</p><a class="button button-secondary" href="${pageContext.request.contextPath}/patient/getDoctors">查看全部医生</a></div></c:if>
            <c:if test="${pageNum > 0}"><nav class="pagination" aria-label="医生列表分页">
                <span class="page-status">第 <c:out value="${pageIndex}" /> / <c:out value="${pageNum}" /> 页</span>
                <button class="page-button" type="submit" name="pageIndex" value="${pageIndex - 1}" <c:if test="${pageIndex <= 1}">disabled</c:if>>上一页</button>
                <c:forEach var="number" items="${pageNumArr}"><button class="page-button" type="submit" name="pageIndex" value="${number}" <c:if test="${number == pageIndex}">aria-current="page"</c:if>>${number}</button></c:forEach>
                <button class="page-button" type="submit" name="pageIndex" value="${pageIndex + 1}" <c:if test="${pageIndex >= pageNum}">disabled</c:if>>下一页</button>
            </nav></c:if>
        </form>
        <p class="directory-note">温馨提示：出诊时间、号源及挂号费用以实际排班为准。<c:if test="${sessionScope.identity != '1'}">请先登录患者账号，再选择预约时段。</c:if></p>
    </div>
</main>
<c:if test="${not embedded}"><%@ include file="/WEB-INF/views/common/footer.jspf" %></c:if>
</body>
</html>
