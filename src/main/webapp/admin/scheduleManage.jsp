
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="com.hospital.model.entity.Doctor" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.service.DoctorService" %>
<%@ page import="com.hospital.model.entity.Department" %>
<%@ page import="com.hospital.service.DepartmentService" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>排版管理</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>


<%
    //--------------------------------------------------------------------------------------------------
    //获取医生id-姓名键值对Map<id,name>
    Map<Integer, String> doctorMap = new HashMap<>();
    List<Doctor> doctors = new DoctorService().selectAll();
    for (Doctor doctor:doctors){
        doctorMap.put(doctor.getDoctorId(),doctor.getName());
    }
    request.setAttribute("doctorMap", doctorMap);

    //获取部门键值对Map<id,name>
    Map<Integer, String> departmentMap = new HashMap<>();
    List<Department> departments = new DepartmentService().selectAll();
    for (Department department:departments){
        departmentMap.put(department.getDepartmentId(),department.getDepartmentName());
    }
    request.setAttribute("departmentMap", departmentMap);

    //--------------------------------------------------------------------------------------------------
%>

<div class="panel admin-panel">
    <div class="panel-head"><strong class="icon-reorder">排班信息</strong></div>
    <div class="padding border-bottom">
        <a class="button border-yellow" href="<%=request.getContextPath()%>/admin/scheduleAddView"><span class="icon-plus-square-o"></span>添加排班</a>
    </div>
    <table class="table table-hover text-center">
        <tr>

            <th>医生姓名</th>
            <th>所属部门</th>
            <th>排班日期</th>
            <th>挂号量</th>
            <th>排班备注</th>
            <th>操作</th>
        </tr>
        <c:forEach items="${scheduleList}" var="schedule" varStatus="v">
            <tr>
                <td>${doctorMap.get(schedule.doctorId)}</td>
                <td>${departmentMap.get(schedule.departmentId)}</td>
                <td>${schedule.date}</td>
                <td>${schedule.visitCount}</td>
                <td>${schedule.remarks}</td>

                <td>
                    <div class="button-group">
                        <a type="button" class="button border-main" href="<%=request.getContextPath()%>/admin/scheduleEditView?id=${schedule.scheduleId}"><span class="icon-edit"></span>修改</a>
                        <a class="button border-red" onclick="return confirm('确定要删除该排班吗？')" href="<%=request.getContextPath()%>/admin/scheduleDelete?id=${schedule.scheduleId}"><span class="icon-trash-o"></span> 删除</a>
                    </div>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
