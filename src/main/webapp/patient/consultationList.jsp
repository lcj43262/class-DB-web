<%@ page import="com.hospital.model.entity.Department" %>
<%@ page import="com.hospital.model.entity.ProfessionalTitle" %>
<%@ page import="com.hospital.service.DepartmentService" %>
<%@ page import="com.hospital.service.ProfessionalTitleService" %>
<%@ page import="com.hospital.model.entity.Doctor" %>
<%@ page import="com.hospital.service.DoctorService" %>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.Date" %><%--
  Created by IntelliJ IDEA.
  User: WXZ
  Date: 2024/7/12
  Time: 15:23
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>就诊记录</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/WXZ.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
    <style>
        .activePage {
            background-color: #0099ff !important;
            color: #fff;
        }
    </style>
</head>
<body>
<form method="get" action="<%=request.getContextPath()%>/patient/getConsultationList" id="listform" class="form">
    <div class="panel admin-panel">
        <div class="panel-head"><strong class="icon-reorder"> 就诊记录</strong> </div>
        <%--    搜索栏     --%>
        <div class="padding border-bottom" >
            <ul class="search" style="padding-left:10px;">
                <%
                    //搜索栏的部门、头衔 数据
                    List<Department> departmentList = new DepartmentService().selectAll();
                    List<ProfessionalTitle> professionalTitleList = new ProfessionalTitleService().selectAll();
                    request.setAttribute("departmentList",departmentList);
                    request.setAttribute("professionList", professionalTitleList);
                %>
                <li style="margin: 3px 0 0 200px">搜索：</li>
                <li style="margin-left:30px">姓名:
                    <input class="input in-name" type="text" name="doctorName" placeholder="请输入医生姓名" style="margin-right:30px;width: 130px;height: 37px;display: inline-block">

                    &nbsp;&nbsp;&nbsp;&nbsp;日期：
                    <input type="date"  name="date" class="input in-jobNumber" value="${condition_date}" style="width:150px; line-height:17px;display:inline-block" />
                    <button style="display: inline-block;cursor: pointer;" type="submit" class="button border-main icon-search" > 搜索</button>
                </li>
            </ul>
        </div>

        <!-----------------------------------------  表格 ----------------------------------------------------------->
        <!-----------------------------------------  表格 ----------------------------------------------------------->
        <!-----------------------------------------  表格 ----------------------------------------------------------->
        <!-----------------------------------------  表格 ----------------------------------------------------------->
        <div style="overflow: scroll">
            <table class="table table-hover text-center" style="border: 2px solid rgba(239,239,239,0.82);">
                <tr >
                    <th style="width:80px;">医生姓名</th>
                    <th style="width:80px;">科室/职称</th>
                    <th style="width:80px;">看诊费用</th>
                    <th style="width:180px;">看诊时间</th>
                    <th style="width:80px;">是否住院</th>
                    <th style="width:300px;"> 医嘱 </th>
                </tr>
                <volist name="list" id="vo" >
                    <div class="doctorListTable">
                        <c:forEach var="consultation" items="${consultationList}">
                            <tr>
                                <td>${consultation.doctorName}</td>
                                <td style="line-height: 28px;"> ${consultation.departmentName} </br> ${consultation.professionalTitleName} </td>
                                <td>${consultation.registrationFee} </td>
                                <td><fmt:formatDate value="${consultation.consultedAt}" pattern="yyyy年MM月dd日   HH:mm:ss" /></td>

<%--                                <td>${consultation.consultedAt}</td>--%>
                                <td>

                                <c:if test="${consultation.isHospitalized==1}">是</c:if>
                                <c:if test="${consultation.isHospitalized==0}">否</c:if>

                                </td>
                                <td style="border: 2px solid #eee5e5;">${consultation.medicalAdviceCase}</td>
                            </tr>
                        </c:forEach>
                    </div>
                </volist>
            </table>


            <%--    页码管理    --%>

            <tr>
                <td colspan="10">
                    <div class="pagelist" >
                        <a href="#" onclick="prePage()">上一页</a>
<%--                        <c:forEach var="page" items="${pageNumArr}" varStatus="status">--%>
                            <a href="#" value="1" onclick="selectPage(this)" class="pageBtn activePage">1</a>
<%--                        </c:forEach>--%>
                        <a href="#" onclick="nextPage()">下一页</a>
                        <a href="#" onclick="lastPage()">尾页</a>

                        <%--    隐藏输入框存储当前页码    --%>
                        <input type="hidden" name="pageIndex" value="${pageIndex}" class="currentPageIndex" style="background-color: pink;">
                    </div>
                </td>
            </tr>

            <%--            <div class="testaj" style="width: 100px; height: 60px; background-color: red;">发送按钮</div>--%>
        </div>
    </div>
</form>

<!-- 结果提示框 -->
<div class="toast toast_fail" style="width: 280px;"></div>

<script src="<%=request.getContextPath()%>/js/jquery-1.8.3.min.js"></script>
<script src="<%=request.getContextPath()%>/js/axios.min.js"></script>
<script type="text/javascript">

    //显示提示框
    function showToast(result, message){
        const toast = document.querySelector('.toast')
        toast.innerHTML = message
        if(result == true){
            toast.classList.add('toast_success')
            toast.classList.remove('toast_fail')
        }
        else{
            toast.classList.add('toast_fail')
            toast.classList.remove('toast_success')
        }
        toast.style.top = "20px"
        setTimeout(()=>{
            toast.style.top = "-100px"
        },1000)
    }


    //点击页码
    const current = parseInt(document.querySelector('.currentPageIndex').value)  //当前页码的数字
    function selectPage(e){
        document.querySelector('.currentPageIndex').value=e.innerHTML
        submitForm()
    }
    function prePage(){
        showToast(false,"当前已经是第一页")
        // if(current>1){
        //     document.querySelector('.currentPageIndex').value=current-1
        //     submitForm()
        // }
        // else {
        //     showToast(false,"当前已经是第一页")
        // }
    }
    function nextPage(){
        showToast(false,"当前已经是最后一页")
        <%--console.log('点击下一页！')--%>
        <%--const current = parseInt(document.querySelector('.currentPageIndex').value)--%>
        <%--if(current<${pageNum}){--%>
        <%--    console.log('成功跳转！')--%>
        <%--    document.querySelector('.currentPageIndex').value=current+1--%>
        <%--    submitForm()--%>
        <%--}--%>
        <%--else {--%>
        <%--    console.log('不能跳转...！')--%>
        <%--    showToast(false,"当前已经是最后一页")--%>
        <%--}--%>
    }
    function lastPage(){
        showToast(false,"当前已经是最后一页")
        <%--if(current<${pageNum}){--%>
        <%--    document.querySelector('.currentPageIndex').value=${pageNum}--%>
        <%--        submitForm()--%>
        <%--}--%>
        <%--else {--%>
        <%--    showToast(false,"当前已经是最后一页")--%>
        <%--}--%>
    }



</script>

</body>
</html>
