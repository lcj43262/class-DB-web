<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>患者管理</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<div class="panel admin-panel">
    <div class="panel-head"><strong class="icon-reorder">患者信息</strong></div>
    <div class="padding border-bottom">
        <a class="button border-yellow" href="<%=request.getContextPath()%>/admin/patientAddView"><span class="icon-plus-square-o"></span>添加患者</a>
    </div>
    <table class="table table-hover text-center">
        <tr>
            <th>身份证号</th>
            <th>登录密码（密文）</th>
            <th>头像</th>
            <th>姓名</th>
            <th>电话</th>
            <th>邮箱</th>
            <th>账户余额</th>
            <th>操作</th>
        </tr>
    <c:forEach items="${patientList}" var="patient" varStatus="v">
        <tr>
            <td>${patient.idCardNumber}</td>
            <td>${patient.password}</td>
            <td><img src="<%=request.getContextPath()%>${patient.avatar}" width="100" height="100" alt="Patient Avatar"></td>
            <td>${patient.name}</td>
            <td>${patient.phone}</td>
            <td>${patient.email}</td>
            <td>${patient.balance}</td>
            <td>
                <div class="button-group">
                    <a type="button" class="button border-main" href="<%=request.getContextPath()%>/admin/patientEditView?id=${patient.patientId}"><span class="icon-edit"></span>修改</a>
                    <a class="button border-red" onclick="return confirm('确定要删除该患者吗？')" href="<%=request.getContextPath()%>/admin/patientDelete?id=${patient.patientId}"><span class="icon-trash-o"></span> 删除</a>
                </div>
            </td>
        </tr>
    </c:forEach>
    </table>
</div>
</body>
</html>
