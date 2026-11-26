<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="com.hospital.model.entity.Patient" %>
<%@ page import="com.hospital.service.PatientService" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.model.entity.Doctor" %>
<%@ page import="com.hospital.service.DoctorService" %>




<%--
  Created by IntelliJ IDEA.
  User: admin
  Date: 2024/7/18
  Time: 14:02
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
    <title>就诊信息</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>

<%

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
%>
<form method="post" action="" id="listform">
    <div class="panel admin-panel">
        <div class="panel-head"><strong class="icon-reorder"> 就诊信息</strong> <a href="" style="float:right; display:none;">添加字段</a></div>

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
                    <th>咨询时间</th>
                    <th>是否挂号</th>
                    <th>是否住院</th>
                    <th width="310">医嘱</th>
                </tr>
                <volist name="list" id="vo">


                    <c:forEach var="consultation" items="${consultationList}" >
                        <tr>
                            <td style="text-align:left; padding-left:20px;"><input type="checkbox" name="id[]" value="" />
                                    ${consultation.consultationId}</td>
                            <td>${patientMap.get(consultation.patientId)}</td>
                            <td><font color="#00CC99">${dpctorMap.get(consultation.doctorId)}</font></td>
                            <td>${consultation.consultationTime}</td>
                            <td>
                                <c:if test="${consultation.isHospitalRegistered==1}">是</c:if>
                                <c:if test="${consultation.isHospitalRegistered==0}">否</c:if>

                            </td>
                            <td>
                                <c:if test="${consultation.isHospitalized==1}">是</c:if>
                                <c:if test="${consultation.isHospitalized==0}">否</c:if>
                            </td>
                            <td>${consultation.medicalAdviceCase}</td>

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
                                    <a href="<%=request.getContextPath()%>/consultationList?pageNum=${currentPage}" class="<c:if test="${pageInfo.pageNum eq currentPage}">current</c:if>">${currentPage}</a>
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
