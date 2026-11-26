<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="com.hospital.model.entity.Patient" %>
<%@ page import="com.hospital.service.PatientService" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.model.entity.Doctor" %>
<%@ page import="com.hospital.service.DoctorService" %><%--
  Created by IntelliJ IDEA.
  User: admin
  Date: 2024/7/17
  Time: 15:53
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>接诊患者信息</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>

<%
    //--------------------------------------------------------------------------------------------------
    //获取患者键值对Map<id,name>
    Map<Integer, String> patientMap = new HashMap<>();
    List<Patient> patients = new PatientService().selectAll();
    for (Patient patient:patients){
        patientMap.put(patient.getPatientId(),patient.getName());
    }
    request.setAttribute("patientMap", patientMap);


    Map<Integer, String> dpctorMap = new HashMap<>();
    List<Doctor> doctors = new DoctorService().selectAll();
    for (Doctor doctor:doctors){
        dpctorMap.put(doctor.getDoctorId(),doctor.getName());
    }
    request.setAttribute("dpctorMap", dpctorMap);


    Map<String,String > statusMap = new HashMap<>();
    statusMap.put("booked","已预约");
    statusMap.put("completed","已完成");
    statusMap.put("canceled","已取消");
    request.setAttribute("statusMap", statusMap);


    //获取头衔键值对Map<id,name>
//    Map<Integer, String> professionMap = new HashMap<>();
//    List<ProfessionalTitle> professionalTitles = new ProfessionalTitleService().selectAll();
//    for (ProfessionalTitle professionalTitle:professionalTitles){
//        professionMap.put(professionalTitle.getId(),professionalTitle.getTitleName());
//    }
//    request.setAttribute("professionMap", professionMap);
    //--------------------------------------------------------------------------------------------------
%>

<form method="post" action="" id="listform">
    <div class="panel admin-panel">
        <div class="panel-head"><strong class="icon-reorder"> 患者预约列表</strong> <a href="" style="float:right; display:none;">添加字段</a></div>

        <div class="padding border-bottom">
            <ul class="search" style="padding-left:10px;">

                <li>搜索：</li>

                <li>
                    <input type="text" placeholder="请输入搜索关键字" name="keywords" class="input" style="width:250px; line-height:17px;display:inline-block" />
                    <a href="javascript:void(0)" class="button border-main icon-search" onclick="changesearch()" > 搜索</a></li>
            </ul>
        </div>

        <div style="overflow: scroll">
            <table class="table table-hover text-center">
                <tr>
                    <th width="100" style="text-align:left; padding-left:20px;">ID</th>
                    <th width="10%">患者姓名</th>
                    <th>医生姓名</th>
                    <th>预约日期</th>
                    <th>状态</th>
                    <th width="310">操作</th>
                </tr>
                <volist name="list" id="vo">

                        <c:forEach var="appointments" items="${appointmentList}" >
                            <tr>
                                <td style="text-align:left; padding-left:20px;"><input type="checkbox" name="id[]" value="" />
                                        ${appointments.appointmentId}</td>
                                <td>${patientMap.get(appointments.patientId)}</td>
                                <td><font color="#00CC99">${dpctorMap.get(appointments.doctorId)}</font></td>
                                <td>${appointments.appointmentDate}</td>
                                <td
                                        <c:if test="${appointments.status=='completed'}">style="color: #00aa00"</c:if>
                                >${statusMap.get(appointments.status)}</td>
                                <td>
                                    <div class="button-group">
                                        <a style="width:120px;
                                            <c:if test="${appointments.status=='completed'}">border: 2px solid grey;color: grey;</c:if>
                                        " class="button border-main" href="<%=request.getContextPath()%>/backend/updateConsultationView?appointmentId=${appointments.appointmentId}&patientId=${appointments.patientId}&doctorId=${appointments.doctorId}">
                                            <span class="icon-edit"></span>

                                            <c:if test="${appointments.status=='booked'}">接诊此患者</c:if>
                                            <c:if test="${appointments.status=='completed'}">已接诊</c:if>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>


                        <tr>
                            <td colspan="8">
                                <div class="pagelist">


                                    <c:choose>
                                        <c:when test="${pageInfo.pages <= 6}">
                                            <c:set var="begin" value="1"/>
                                            <c:set var="end" value="${pageInfo.pages}"/>
                                        </c:when>
                                        <%--页数超过了6页--%>
                                        <c:otherwise>
                                            <c:set var="begin" value="${pageInfo.pageNum - 1}"/>
                                            <c:set var="end" value="${pageInfo.pageNum + 3}"/>
                                            <%--如果begin减1后为0,设置起始页为1,最大页为6--%>
                                            <c:if test="${begin -1 <= 0}">
                                                <c:set var="begin" value="1"/>
                                                <c:set var="end" value="6"/>
                                            </c:if>
                                            <%--如果end超过最大页,设置起始页=最大页-5--%>
                                            <c:if test="${end > pageInfo.pages}">
                                                <c:set var="begin" value="${pageInfo.pages - 5}"/>
                                                <c:set var="end" value="${pageInfo.pages}"/>
                                            </c:if>
                                        </c:otherwise>
                                    </c:choose>
                                    <c:forEach begin="${begin}" end="${end}" var="currentPage">
                                        <a href="<%=request.getContextPath()%>/appointmentList?pageNum=${currentPage}" class="<c:if test="${pageInfo.pageNum eq currentPage}">current</c:if>">${currentPage}</a>
                                    </c:forEach>

                                </div>
                            </td>
                        </tr>

                </volist>
            </table>



        </div>
    </div>
</form>

<script type="text/javascript">

    //搜索
    function changesearch(){

    }

    //单个删除
    function del(id,mid,iscid){
        if(confirm("您确定要删除吗?")){

        }
    }

    //全选
    $("#checkall").click(function(){
        $("input[name='id[]']").each(function(){
            if (this.checked) {
                this.checked = false;
            }
            else {
                this.checked = true;
            }
        });
    })

    //批量删除
    function DelSelect(){
        var Checkbox=false;
        $("input[name='id[]']").each(function(){
            if (this.checked==true) {
                Checkbox=true;
            }
        });
        if (Checkbox){
            var t=confirm("您确认要删除选中的内容吗？");
            if (t==false) return false;
            $("#listform").submit();
        }
        else{
            alert("请选择您要删除的内容!");
            return false;
        }
    }

    //批量排序
    function sorts(){
        var Checkbox=false;
        $("input[name='id[]']").each(function(){
            if (this.checked==true) {
                Checkbox=true;
            }
        });
        if (Checkbox){

            $("#listform").submit();
        }
        else{
            alert("请选择要操作的内容!");
            return false;
        }
    }


    //批量首页显示
    function changeishome(o){
        var Checkbox=false;
        $("input[name='id[]']").each(function(){
            if (this.checked==true) {
                Checkbox=true;
            }
        });
        if (Checkbox){

            $("#listform").submit();
        }
        else{
            alert("请选择要操作的内容!");

            return false;
        }
    }

    //批量推荐
    function changeisvouch(o){
        var Checkbox=false;
        $("input[name='id[]']").each(function(){
            if (this.checked==true) {
                Checkbox=true;
            }
        });
        if (Checkbox){


            $("#listform").submit();
        }
        else{
            alert("请选择要操作的内容!");

            return false;
        }
    }

    //批量置顶
    function changeistop(o){
        var Checkbox=false;
        $("input[name='id[]']").each(function(){
            if (this.checked==true) {
                Checkbox=true;
            }
        });
        if (Checkbox){

            $("#listform").submit();
        }
        else{
            alert("请选择要操作的内容!");

            return false;
        }
    }


    //批量移动
    function changecate(o){
        var Checkbox=false;
        $("input[name='id[]']").each(function(){
            if (this.checked==true) {
                Checkbox=true;
            }
        });
        if (Checkbox){

            $("#listform").submit();
        }
        else{
            alert("请选择要操作的内容!");

            return false;
        }
    }

    //批量复制
    function changecopy(o){
        var Checkbox=false;
        $("input[name='id[]']").each(function(){
            if (this.checked==true) {
                Checkbox=true;
            }
        });
        if (Checkbox){
            var i = 0;
            $("input[name='id[]']").each(function(){
                if (this.checked==true) {
                    i++;
                }
            });
            if(i>1){
                alert("只能选择一条信息!");
                $(o).find("option:first").prop("selected","selected");
            }else{

                $("#listform").submit();
            }
        }
        else{
            alert("请选择要复制的内容!");
            $(o).find("option:first").prop("selected","selected");
            return false;
        }
    }

</script>
</body>
</html>
