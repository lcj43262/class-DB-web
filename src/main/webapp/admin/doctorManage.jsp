
<%@ page import="com.hospital.service.DepartmentService" %>
<%@ page import="com.hospital.model.entity.Department" %>
<%@ page import="com.hospital.model.entity.ProfessionalTitle" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.service.ProfessionalTitleService" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>医生管理</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>

<%
    //--------------------------------------------------------------------------------------------------
    //获取部门键值对Map<id,name>
    Map<Integer, String> departmentMap = new HashMap<>();
    List<Department> departments = new DepartmentService().selectAll();
    for (Department department:departments){
        departmentMap.put(department.getDepartmentId(),department.getDepartmentName());
    }
    request.setAttribute("departmentMap", departmentMap);

    //获取头衔键值对Map<id,name>
    Map<Integer, String> professionMap = new HashMap<>();
    List<ProfessionalTitle> professionalTitles = new ProfessionalTitleService().selectAll();
    for (ProfessionalTitle professionalTitle:professionalTitles){
        professionMap.put(professionalTitle.getId(),professionalTitle.getTitleName());
    }
    request.setAttribute("professionMap", professionMap);
    //--------------------------------------------------------------------------------------------------
%>

<div class="panel admin-panel">
    <div class="panel-head"><strong class="icon-reorder">医生信息</strong></div>
    <div class="padding border-bottom">
        <a class="button border-yellow" href="<%=request.getContextPath()%>/admin/doctorAddView"><span class="icon-plus-square-o"></span>添加医生</a>
    </div>
    <table class="table table-hover text-center">
        <tr>
            <th>工号</th>
            <th style="width: 10px !important;">登录密码（密文）</th>
            <th style="width: 80px !important;">姓名</th>
            <th>头像</th>
            <th>电话</th>
            <th>邮箱</th>
            <th>简介</th>
            <th>挂号费</th>
            <th style="width: 100px !important;">入职日期</th>
            <th style="width: 100px !important;">所属部门</th>
            <th style="width: 80px !important;">职称</th>
            <th style="width: 100px !important;">操作</th>

        </tr>
        <c:forEach items="${doctorList}" var="doctor" varStatus="v">
            <tr>
                <td>${doctor.jobNumber}</td>
                <td><div style="width: 70px;display: inline-block">${doctor.password}</div></td>

                <td>${doctor.name}</td>
                <td><img src="<%=request.getContextPath()%>${doctor.avatar}" width="70" height="90" alt="Doctor Avatar"></td>
                <td>${doctor.phone}</td>
                <td>${doctor.email}</td>
                <td><div style="width: 170px;display: inline-block">${doctor.introduction}</div> </td>
                <td>${doctor.registrationFee}</td>
                <td style="line-height: 28px;">
                    <fmt:formatDate value="${doctor.entryDate}" pattern="yyyy  MM/dd" /></td>
                <td>${departmentMap.get(doctor.departmentId)}</td>
                <td>${professionMap.get(doctor.professionalTitleId)}</td>
                <td>
                    <div class="button-group">
                        <a type="button" class="button border-main" href="<%=request.getContextPath()%>/admin/doctorEditView?id=${doctor.doctorId}"><span class="icon-edit"></span>修改</a>
                        <a style="margin-top: 10px;" class="button border-red" onclick="return confirm('确定要删除该医生吗？')" href="<%=request.getContextPath()%>/admin/doctorDelete?id=${doctor.doctorId}"><span class="icon-trash-o"></span>删除</a>

                    </div>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
