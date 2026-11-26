<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>就诊记录 · 门诊服务平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/portal.css">
</head>
<body>
<main class="directory-page directory-page--embedded" data-patient-service="history">
    <div class="wrap">
        <div class="directory-heading"><h1 class="page-heading">就诊记录</h1><p>查看历史就诊信息与医生建议。</p></div>
        <form action="${pageContext.request.contextPath}/patient/getConsultationList" method="get">
            <section class="filter-panel" aria-label="筛选就诊记录">
                <div class="filter-row history-filters">
                    <label class="field" for="history-doctor"><span class="field-label">医生姓名</span><input class="form-control" id="history-doctor" name="doctorName" maxlength="64" placeholder="请输入医生姓名" value="<c:out value='${param.doctorName}'/>"></label>
                    <label class="field" for="history-date"><span class="field-label">就诊日期</span><input class="form-control" id="history-date" type="date" name="date" value="<c:out value='${param.date}'/>"></label>
                    <div class="filter-actions"><button type="submit" class="button">查询</button><a class="reset-link" href="${pageContext.request.contextPath}/patient/getConsultationList">重置</a></div>
                </div>
            </section>
        </form>
        <div class="result-bar"><h2>就诊记录</h2><span class="result-count">共 <strong>${fn:length(consultationList)}</strong> 条记录</span></div>
        <c:forEach var="consultation" items="${consultationList}">
            <article class="history-record">
                <div class="history-record-heading">
                    <time><fmt:formatDate value="${consultation.consultedAt}" pattern="yyyy-MM-dd HH:mm" /></time>
                    <span class="record-status"><c:choose><c:when test="${consultation.isHospitalized == 1}">住院就诊</c:when><c:otherwise>门诊就诊</c:otherwise></c:choose></span>
                </div>
                <div class="history-record-info">
                    <div><h3><c:out value="${consultation.doctorName}" /><span class="doctor-title"><c:out value="${consultation.professionalTitleName}" /></span></h3><p class="doctor-department"><c:out value="${consultation.departmentName}" /></p></div>
                    <p class="record-fee">看诊费用 <strong><fmt:formatNumber value="${consultation.registrationFee}" pattern="0.00" /></strong> 元</p>
                </div>
                <div class="medical-advice"><h4>医嘱</h4><p><c:out value="${empty consultation.medicalAdviceCase ? '暂无医嘱记录' : consultation.medicalAdviceCase}" /></p></div>
            </article>
        </c:forEach>
        <c:if test="${empty consultationList}"><div class="empty-state"><h2>暂无符合条件的就诊记录</h2><p>可更换医生姓名或就诊日期，或查看全部记录。</p><a class="button button-secondary" href="${pageContext.request.contextPath}/patient/getConsultationList">查看全部记录</a></div></c:if>
        <p class="directory-note">此处展示已记录的就诊信息；待就诊预约不在本列表中。</p>
    </div>
</main>
</body>
</html>
