<%--
  Created by IntelliJ IDEA.
  User: Ludy
  Date: 2024/7/14
  Time: 8:55
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="com.hospital.model.entity.Department" %>
<%@ page import="com.hospital.service.DepartmentService" %>
<%@ page import="com.hospital.model.entity.Doctor" %>
<%@ page import="com.hospital.service.DoctorService" %>
<%@ page import="java.util.*" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>排班管理</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<form method="post" action="" id="listform">
    <div class="panel admin-panel">
        <div class="panel-head"><strong class="icon-reorder"> 排班列表</strong> <a href="" style="float:right; display:none;">添加字段</a></div>


        <%--    搜索栏     --%>
<%--        <div class="padding border-bottom" >
            <ul class="search" style="padding-left:10px;">
                &lt;%&ndash;    管理员身份可以添加医生     &ndash;%&gt;
                <c:if test="${ pageContext.request.getSession(false).getAttribute('identity') == '3'}">
                    <li> <a class="button border-main icon-plus-square-o" href="add.html"> 添加医生</a> </li>
                </c:if>


                <%
                    //搜索栏的部门、头衔 数据
                    List<Department> departmentList = new DepartmentService().selectAll();
                    List<ProfessionalTitle> professionalTitleList = new ProfessionalTitleService().selectAll();
                    request.setAttribute("departmentList",departmentList);
                    request.setAttribute("professionList", professionalTitleList);


                %>
                <li>搜索：</li>
                <li>姓名
                    <input class="input" type="text" name="name" placeholder="请输入姓名" style="width: 110px;height: 37px;display: inline-block">



                    &nbsp;&nbsp;
                    所属科室
                    <select name="departmentId" class="input"  style="width:100px; line-height:17px;display:inline-block">
                        <option value="0" selected>不限</option>
                        <c:forEach
                                var="department"
                                items="${departmentList}"
                                begin="0"
                                end="<%=departmentList.size()%>"
                                step="1"
                                varStatus="status" >

                            <!--  渲染数据  -->
                            <option value="${department.departmentId}">${department.departmentName}</option>
                        </c:forEach>
                    </select>
                    &nbsp;&nbsp
                    职称
                    <select name="professionalTitleId" class="input"  style="width:100px; line-height:17px;display:inline-block">
                        <option value="0" selected>不限</option>
                        <c:forEach
                                var="profession"
                                items="${professionList}"
                                begin="0"
                                end="<%=professionalTitleList.size()%>"
                                step="1"
                                varStatus="status" >

                            <!--  渲染数据  -->
                            <option value="${profession.id}">${profession.titleName}</option>

                        </c:forEach>
                    </select>

                    &nbsp;&nbsp;&nbsp;&nbsp;
                    挂号费区间
                    <input class="input" type="text" name="minFee" placeholder="最低金额" style="width: 80px;height: 37px;display: inline-block;">
                    -
                    <input class="input" type="text" name="maxFee" placeholder="最高金额" style="width: 80px;height: 37px;display: inline-block;">

                    &nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="text" placeholder="请输入医生工号精确搜索" name="jobNumber" class="input" style="width:250px; line-height:17px;display:inline-block" />
                    <a href="javascript:void(0)" class="button border-main icon-search" onclick="search()" > 搜索</a>
                </li>
            </ul>
        </div>--%>

        <!-----------------------------------------  表格 ----------------------------------------------------------->
        <div style="overflow: scroll">
            <table class="table table-hover text-center">
                <tr >
                    <th >工号</th>
                    <th >姓名</th>
                    <th>头像</th>
                    <th >部门</th>
                    <th >值班日期</th>
                    <th >可接诊数</th>
                    <th >排班备注</th>
                </tr>
                <volist name="list" id="vo">
                    <%
                        //获取医生工号键值对Map<id,name>
                        Map<Integer, String> JobNumberMap = new HashMap<>();
                        List<Doctor> JobNumber = new DoctorService().selectAll();
                        for (Doctor doctor:JobNumber){
                            JobNumberMap.put(doctor.getDoctorId(),doctor.getJobNumber());
                        }
                        request.setAttribute("JobNumberMap", JobNumberMap);
                        //获取医生姓名键值对Map<id,name>
                        Map<Integer, String> NameMap = new HashMap<>();
                        List<Doctor> name = new DoctorService().selectAll();
                        for (Doctor doctor:name){
                            NameMap.put(doctor.getDoctorId(),doctor.getName());
                        }
                        request.setAttribute("NameMap", NameMap);

                        //获取医生头像键值对Map<id,name>
                        Map<Integer, String> AvatarMap = new HashMap<>();
                        List<Doctor> Avatar = new DoctorService().selectAll();
                        for (Doctor doctor:Avatar){
                            AvatarMap.put(doctor.getDoctorId(),doctor.getAvatar());
                        }
                        request.setAttribute("AvatarMap", AvatarMap);

                        //获取部门键值对Map<id,name>
                        Map<Integer, String> departmentMap = new HashMap<>();
                        List<Department> departments = new DepartmentService().selectAll();
                        for (Department department:departments){
                            departmentMap.put(department.getDepartmentId(),department.getDepartmentName());
                        }
                        request.setAttribute("departmentMap", departmentMap);

                    %>
                        <c:forEach
                                var="s"
                                items="${ScheduleList}"
                                varStatus="status" >
                            <tr>
                                    <td> ${JobNumberMap.get(s.doctorId)}</td>
                                    <td> ${NameMap.get(s.doctorId)}</td>
                                    <td> <img src="<%=request.getContextPath()%>${AvatarMap.get(s.doctorId)}" width="70" height="70" /></td>
                                    <td> ${departmentMap.get(s.departmentId)}</td>
                                    <td> ${s.date}</td>
                                    <td> ${s.visitCount}</td>
                                    <td> ${s.remarks}</td>
                            </tr>
                        </c:forEach>
                    <tr>
                        <td colspan="6">
                            <div class="pagelist">
                                <a href="<c:url value='/backend/doctorScheduleListServlet?pageNum=1'/>">首页</a>
                                <a href="<c:url value='/backend/doctorScheduleListServlet?pageNum=${pageInfo.pageNum - 1}'/>"
                                   <c:if test="${pageInfo.pageNum == 1}">style='pointer-events: none; color: #999; text-decoration: none;'</c:if>>
                                    上一页
                                </a>
                                <c:choose>
                                    <c:when test="${pageInfo.pages <= 3}">
                                        <c:set var="begin" value="1"/>
                                        <c:set var="end" value="${pageInfo.pages}"/>
                                    </c:when>
                                    <%--页数超过了3页--%>
                                    <c:otherwise>
                                        <c:set var="begin" value="${pageInfo.pageNum - 1}"/>
                                        <c:set var="end" value="${pageInfo.pageNum + 1}"/>
                                        <%--如果begin减1后为0,设置起始页为1,最大页为3--%>
                                        <c:if test="${begin -1 <= 0}">
                                            <c:set var="begin" value="1"/>
                                            <c:set var="end" value="3"/>
                                        </c:if>
                                        <%--如果end超过最大页,设置起始页=最大页-2--%>
                                        <c:if test="${end > pageInfo.pages}">
                                            <c:set var="begin" value="${pageInfo.pages - 2}"/>
                                            <c:set var="end" value="${pageInfo.pages}"/>
                                        </c:if>
                                    </c:otherwise>
                                </c:choose>
                                <c:forEach begin="${begin}" end="${end}" var="currentPage">
                                    <a href="<c:url value='/backend/doctorScheduleListServlet?pageNum=${currentPage}'/>"
                                       class="<c:if test='${pageInfo.pageNum eq currentPage}'>current</c:if>">
                                            ${currentPage}
                                    </a>
<%--
                                    <a href="<%=request.getContextPath()%>/backend/doctorScheduleListServlet?pageNum=${currentPage}" class="<c:if test="${pageInfo.pageNum eq currentPage}">current</c:if>">${currentPage}</a>
--%>
                                </c:forEach>
                                <a href="<c:url value='/backend/doctorScheduleListServlet?pageNum=${pageInfo.pageNum + 1}'/>"
                                   <c:if test="${pageInfo.pageNum >= pageInfo.pages}">style='pointer-events: none; color: #999; text-decoration: none;'</c:if>>
                                    下一页
                                </a>
                                <a href="<c:url value='/backend/doctorScheduleListServlet?pageNum=${pageInfo.pages}'/>">
                                    尾页
                                </a>
                            </div>
                        </td>
                        </td>
                    </tr>
                </volist>
            </table>
        </div>
    </div>
</form>

