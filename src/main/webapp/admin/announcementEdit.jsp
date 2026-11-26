<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Date" %>
<%
    // 获取当前时间戳
    long currentTimestamp = System.currentTimeMillis();

    // 将时间戳转换为 java.sql.Date 对象
    Date currentDate = new Date(currentTimestamp);

    out.println("当前日期是：" + currentDate);
%>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>修改公告</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<div class="panel admin-panel">
    <div class="panel-head"><strong><span class="icon-pencil-square-o"></span>修改公告</strong></div>
    <div class="body-content">
        <form method="post" class="form-x" action="<%=request.getContextPath()%>/admin/announcementAdd" enctype="multipart/form-data">

            <!-- 隐藏的时间输入表单 -->
            <input type="hidden" name="create_time" value="<%= new java.sql.Timestamp(System.currentTimeMillis()) %>" />
            <input type="hidden" name="id" value="${id}"/>

            <div class="form-group">
                <div class="label">
                    <label>公告标题：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="title" value="${announcement.title}" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label>公告内容：</label>
                </div>
                <div class="field">
                    <textarea class="input" name="content" placeholder="${announcement.content}"></textarea>
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label>公告发布者：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="creator" value="${announcement.creator}" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label></label>
                </div>
                <div class="field">
                    <button class="button bg-main icon-check-square-o" type="submit"> 提交</button>
                </div>
            </div>
        </form>
    </div>
</div>
</body>
</html>