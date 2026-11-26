<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <meta name="renderer" content="webkit">
  <title>管理员后台中心</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
  <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
</head>
<body style="background-color:#f2f9fd;">
<div class="header bg-main">
  <div class="logo margin-big-left fadein-top">
    <h1><img src="<%=request.getContextPath()%>/<%= request.getSession().getAttribute("avatar") %>" class="radius-circle rotate-hover" height="50" alt="" />管理员后台中心</h1>
<%--    <div class="head-l"><a class="button button-little bg-green" href="" target="_blank"><span class="icon-home"></span> 前台首页</a> &nbsp;&nbsp;<a href="##" class="button button-little bg-blue"><span class="icon-wrench"></span> 清除缓存</a> &nbsp;&nbsp; </div>--%>
  </div>
  <div class="logo margin-big-left fadein-top" style="display: inline-block; vertical-align: middle; margin-left: 20px;">
    当前时间：<span id="current-time" style="font-weight: bold;"></span>
  </div>
</div>
<div class="leftnav">
  <div class="leftnav-title"><strong><a href="<%=request.getContextPath()%>/admin/welcome.html" target="right"><span class="icon-list"></span>管理中心</strong></div>
  <ul style="display:block">
    <li><a href="<%=request.getContextPath()%>/admin/patientManagement" target="right"><span class="icon-caret-right"></span>患者管理</a></li>
    <li><a href="<%=request.getContextPath()%>/admin/doctorManagement" target="right"><span class="icon-caret-right"></span>医生管理</a></li>
    <li><a href="<%=request.getContextPath()%>/rootDepartment" target="right"><span class="icon-caret-right"></span>科室管理</a></li>
    <li><a href="<%=request.getContextPath()%>/admin/scheduleManagement" target="right"><span class="icon-caret-right"></span>排班管理</a></li>
    <li><a href="<%=request.getContextPath()%>/admin/announcementManagement" target="right"><span class="icon-caret-right"></span>公告管理</a></li>
    <li><a href="<%=request.getContextPath()%>/login.jsp"><span class="icon-power-off"></span> 退出登录 </a></li>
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
<script type="text/javascript">
  function displayCurrentTime() {
    var now = new Date();
    var hours = now.getHours();
    var minutes = now.getMinutes();
    var seconds = now.getSeconds();

    hours = hours < 10 ? '0' + hours : hours;
    minutes = minutes < 10 ? '0' + minutes : minutes;
    seconds = seconds < 10 ? '0' + seconds : seconds;

    var currentTime = hours + ':' + minutes + ':' + seconds;
    document.getElementById('current-time').innerText = currentTime;
    setTimeout(displayCurrentTime, 1000); // 每秒更新时间
  }

  window.onload = function() {
    displayCurrentTime();
  };
</script>
<div class="admin">
  <iframe scrolling="auto" rameborder="0" src="<%=request.getContextPath()%>/admin/welcome.html" name="right" width="100%" height="100%"></iframe>
</div>
</body>










