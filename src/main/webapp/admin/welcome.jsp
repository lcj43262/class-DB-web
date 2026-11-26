<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>管理首页 · 门诊服务平台</title>
    <link rel="stylesheet" href="../css/portal.css">
    <link rel="stylesheet" href="../css/admin-workspace.css">
</head>
<body class="management-page">
<main class="management-home" data-admin-section="home">
    <header class="management-page-heading"><p>后台管理</p><h1>管理首页</h1><p>维护人员资料、科室、出诊安排与服务通知。</p></header>
    <section class="management-entry-section" aria-labelledby="people-title">
        <h2 id="people-title">人员管理</h2>
        <div class="management-entry"><div><h3><a href="patientManagement">患者管理</a></h3><p>查看患者资料，新增或修改登记信息。</p></div><a class="entry-link" href="patientManagement" aria-label="进入患者管理">进入管理 <span aria-hidden="true">→</span></a></div>
        <div class="management-entry"><div><h3><a href="doctorManagement">医生管理</a></h3><p>维护医生工号、科室、职称及挂号费用。</p></div><a class="entry-link" href="doctorManagement" aria-label="进入医生管理">进入管理 <span aria-hidden="true">→</span></a></div>
    </section>
    <section class="management-entry-section" aria-labelledby="outpatient-title">
        <h2 id="outpatient-title">门诊配置</h2>
        <div class="management-entry"><div><h3><a href="../rootDepartment">科室管理</a></h3><p>维护一级科室与下属二级科室。</p></div><a class="entry-link" href="../rootDepartment" aria-label="进入科室管理">进入管理 <span aria-hidden="true">→</span></a></div>
        <div class="management-entry"><div><h3><a href="scheduleManagement">排班管理</a></h3><p>安排医生出诊时间、接诊名额与排班备注。</p></div><a class="entry-link" href="scheduleManagement" aria-label="进入排班管理">进入管理 <span aria-hidden="true">→</span></a></div>
    </section>
    <section class="management-entry-section" aria-labelledby="information-title">
        <h2 id="information-title">信息发布</h2>
        <div class="management-entry"><div><h3><a href="announcementManagement">公告管理</a></h3><p>发布、查看和维护患者端通知公告。</p></div><a class="entry-link" href="announcementManagement" aria-label="进入公告管理">进入管理 <span aria-hidden="true">→</span></a></div>
    </section>
    <aside class="management-guidance"><h2>维护提示</h2><p>新增医生前请先核对科室与职称；安排出诊时确认医生、日期及名额；发布公告前检查标题与正文。</p></aside>
</main>
</body>
</html>
