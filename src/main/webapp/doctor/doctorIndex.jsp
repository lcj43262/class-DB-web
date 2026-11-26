<%@ page import="com.hospital.model.entity.Doctor" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>医生主页</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>

</head>
<body style="background-color:#f2f9fd;">
<%--  顶部栏+三个按钮 --%>
    <div class="header bg-main" >
        <div class="logo margin-big-left fadein-top">
            <h1><img src="<%=request.getContextPath()%>/<%= request.getSession().getAttribute("avatar") %>" class="radius-circle rotate-hover" height="50" alt="" /><%= request.getSession().getAttribute("name") %></h1>
        </div>
        <div class="head-l"><a class="button button-little bg-green" href="" target="_blank"><span class="icon-home"></span> 前台首页</a> &nbsp;&nbsp;<a href="##" class="button button-little bg-blue"><span class="icon-wrench"></span> 清除缓存</a> &nbsp;&nbsp;<a class="button button-little bg-red" href="<%=request.getContextPath()%>/logout"><span class="icon-power-off"></span> 退出登录</a> </div>
    </div>
<%--    左侧菜单  --%>
    <div class="leftnav">
        <div class="leftnav-title"><strong><span class="icon-list"></span>菜单列表</strong></div>
        <h2><a href="<%=request.getContextPath()%>/appointmentList" target="right"><span class="icon-user"></span></span>患者预约列表</a></h2>
        <h2><a href="<%=request.getContextPath()%>/consultationList" target="right"><span class="icon-user"></span></span>就诊信息列表</a></h2>
        <h2><a href="<%=request.getContextPath()%>/backend/doctorScheduleListServlet" target="right"><span class="icon-user"></span></span>排班信息查询</a></h2>
<%--
        <h2><a href="<%=request.getContextPath()%>/" target="right"><span class="icon-user"></span></span>排班信息管理</a></h2>
--%>
        <h2><a href="<%=request.getContextPath()%>/backend/currentDoctorInfoServlet" target="right"><span class="icon-user"></span>个人信息管理</a></h2>
        <h2><a href="<%=request.getContextPath()%>/backend/GetCurrentDoctorPwdServlet"  target="right"><span class="icon-user"></span></span>修改账号密码</a></h2>

    </div>
<%--    内嵌网页 - 列表--%>
    <div class="admin" >
        <iframe scrolling="auto" rameborder="0" src="<%=request.getContextPath()%>/appointmentList" name="right" width="100%" height="100%"></iframe>
    </div>
</body>
</html>
