<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>公告信息</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<div class="panel admin-panel">
    <div class="panel-head"><strong class="icon-reorder">公告信息</strong></div>
<%--    <div class="padding border-bottom">--%>
<%--        <a class="button border-yellow" href="<%=request.getContextPath()%>/admin/announcementAddView"><span class="icon-plus-square-o"></span>添加公告</a>--%>
<%--    </div>--%>
    <table class="table table-hover text-center">
        <tr>
            <th>公告标题</th>
            <th>发布时间</th>
            <th>发布者</th>

        </tr>
        <c:forEach items="${announcementList}" var="announcement" varStatus="v">
            <tr>
                <td>${announcement.title}</td>
                <td>${announcement.creation_time}</td>
                <td>${announcement.creator}</td>
                <td>
                    <div class="button-group">
                        <a type="button" class="button border-main" href="<%=request.getContextPath()%>/admin/announcementShowView?id=${announcement.announcementId}"><span class="icon-edit"></span>查看</a>
                    </div>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
