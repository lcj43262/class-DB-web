<%@ page import="com.hospital.model.entity.Patient" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>医院首页</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
</head>
<body style="background-color:#f2f9fd;">

<div class="header bg-main" >
    <%--<div class="logo margin-big-left fadein-top">
        <h1><img src="<%=request.getContextPath()%>/<%= request.getSession().getAttribute("avatar") %>" class="radius-circle rotate-hover" height="50" alt="" /><%= request.getSession().getAttribute("name") %></h1>
    </div>--%>
        <div class="head-l"><a class="button button-little bg-green" href="" target="_blank"><span class="icon-home"></span> 前台首页</a> &nbsp;&nbsp;<a href="##" class="button button-little bg-blue"><span class="icon-wrench"></span> 清除缓存</a> &nbsp;&nbsp;
            <a class="button button-little bg-red" href="login.jsp"><span class="icon-power-off"></span> 登录</a> <a class="button button-little bg-red" href="register.jsp"><span class="icon-power-off"></span> 注册</a> </div>
</div>


<%--    左侧菜单  --%>
<div class="leftnav">
    <div class="leftnav-title"><strong><span class="icon-list"></span>菜单列表</strong></div>
    <h2><span class="icon-user"></span>信息查询</h2>
    <ul style="display:block">
        <li><a href="<%=request.getContextPath()%>/patient/getDoctors" target="right"><span class="icon-caret-right"></span>医生列表</a></li>
        <li><a href="login.jsp" target="_top"><span class="icon-caret-right"></span>修改个人信息</a></li>
        <li><a href="login.jsp" target="_top"><span class="icon-caret-right"></span>我的账户</a></li>
    </ul>
    <h2><span class="icon-pencil-square-o"></span>就诊预约</h2>
    <ul>
        <li><a href="login.jsp" target="_top"><span class="icon-caret-right"></span>预约</a></li>
        <li><a href="login.jsp" target="_top"><span class="icon-caret-right"></span>就诊记录</a></li>
    </ul>
</div>

<script type="text/javascript">
    $(function(){
        $(".leftnav h2").click(function(){
            $(this).next().slideToggle(200);
            $(this).toggleClass("on");
        })
        $(".leftnav ul li a").click(function(){
            $("#a_leader_txt").text($(this).text());
            $(".leftnav ul li a").removeClass("on");
            $(this).addClass("on");
        })
    });
</script>


<%--    内嵌网页 - 列表--%>
<div class="admin" >
    <iframe scrolling="auto" rameborder="0" src="<%=request.getContextPath()%>/patient/getDoctors" name="right" width="100%" height="100%"></iframe>
</div>

</body>
</html>
