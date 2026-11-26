<%@ page import="com.hospital.model.entity.Patient" %><%--
  Created by IntelliJ IDEA.
  User: WXZ
  Date: 2024/7/12
  Time: 13:31
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>后台管理中心</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
</head>
<body style="background-color:#f2f9fd;">

<%--  顶部栏+三个按钮 --%>
    <div class="header bg-main" >
        <div class="logo margin-big-left fadein-top">
            <h1><img src="<%=request.getContextPath()%>/<%= request.getSession().getAttribute("avatar") %>" class="radius-circle rotate-hover" height="50" alt="" /><%= request.getSession().getAttribute("name") %></h1>
        </div>

        <div class="head-l">
            <a style="margin-left: 14px" class="button button-little bg-red" href="login.html"><span class="icon-power-off"></span> 退出登录</a>
        </div>

    </div>


<%--    左侧菜单  --%>
    <div class="leftnav">
        <div class="leftnav-title"><strong><span class="icon-list"></span>菜单列表</strong></div>
        <%--    --------------------------------------------------------------------------------------------------------    --%>
        <h2><span class="icon-user"></span>信息查询</h2>
        <ul style="display:block">
            <li><a href="getDoctors<%--getDoctors--%>" target="right"><span class="icon-caret-right"></span>医生列表</a></li>
            <li><a href="showBackPatient" target="right"><span class="icon-caret-right"></span>修改个人信息</a></li>
            <li><a href="showBackAccount" target="right"><span class="icon-caret-right"></span>我的账户</a></li>
            <li><a href="pass.html" target="right"><span class="icon-caret-right"></span>公告信息</a></li>
            <li><a href="page.html" target="right"><span class="icon-caret-right"></span>联系管理员</a></li>
        </ul>
        <%--    --------------------------------------------------------------------------------------------------------    --%>
        <h2><span class="icon-pencil-square-o"></span>就诊预约</h2>
        <ul>
            <li><a href="getDoctorSchedules" target="right"><span class="icon-caret-right"></span>我要预约</a></li>
            <li><a href="cate.html" target="right"><span class="icon-caret-right"></span>预约记录</a></li>
            <li><a href="getConsultationList" target="right"><span class="icon-caret-right"></span>就诊记录</a></li>
        </ul>
        <%--    --------------------------------------------------------------------------------------------------------    --%>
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

<%--    <ul class="bread" style="background-color: red;">--%>
<%--        <li><a href="{:U('Index/info')}" target="right" class="icon-home"> 首页</a></li>--%>
<%--        <li><a href="##" id="a_leader_txt">网站信息</a></li>--%>
<%--        <li><b>当前语言：</b><span style="color:red;">中文</php></span>--%>
<%--            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;切换语言：<a href="##">中文</a> &nbsp;&nbsp;<a href="##">英文</a> </li>--%>
<%--    </ul>--%>

<%--    内嵌网页 - 列表--%>
    <div class="admin" >
<%--        <iframe scrolling="auto" rameborder="0" src="doctorList.jsp" name="right" width="100%" height="100%"></iframe>--%>
        <iframe scrolling="auto" rameborder="0" src="getConsultationList" name="right" width="100%" height="100%"></iframe>
    </div>

<%--    <div style="text-align:center;background-color: red;">--%>
<%--        <p>来源:<a href="http://www.mycodes.net/" target="_blank">源码之家</a></p>--%>
<%--    </div>--%>
</body>
</html>
