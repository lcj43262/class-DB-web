<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>管理首页 · 门诊服务平台</title>
    <link rel="stylesheet" href="../css/portal.css">
</head>
<body>
<main class="directory-page directory-page--embedded" data-admin-section="home">
    <header class="directory-heading"><h1 class="page-heading">管理首页</h1><p>人员资料、科室、排班与公告维护。</p></header>
    <div class="result-bar"><h2>管理项目</h2><span class="result-count">请选择需要维护的项目</span></div>
    <table class="portal-table">
        <caption class="sr-only">管理功能列表</caption>
        <thead><tr><th scope="col">项目</th><th scope="col">维护内容</th><th scope="col">操作</th></tr></thead>
        <tbody>
            <tr><td>患者管理</td><td>患者登记资料、联系方式与账户信息</td><td><a href="patientManagement">查看患者</a></td></tr>
            <tr><td>医生管理</td><td>医生工号、科室、职称及挂号费用</td><td><a href="doctorManagement">查看医生</a></td></tr>
            <tr><td>科室管理</td><td>一级科室及下属二级科室</td><td><a href="../rootDepartment">查看科室</a></td></tr>
            <tr><td>排班管理</td><td>医生出诊日期、开始时间与接诊名额</td><td><a href="scheduleManagement">查看排班</a></td></tr>
            <tr><td>公告管理</td><td>患者端通知公告</td><td><a href="announcementManagement">查看公告</a></td></tr>
        </tbody>
    </table>
</main>
</body>
</html>
