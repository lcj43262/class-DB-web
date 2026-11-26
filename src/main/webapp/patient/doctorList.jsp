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
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>医生表单</title>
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
<form method="post" action="<%--<%=request.getContextPath()%>/patient/--%>getDoctors" id="listform" class="form">
    <div class="panel admin-panel">
        <div class="panel-head"><strong class="icon-reorder"> 医生列表</strong> <a href="" style="float:right; display:none;">添加字段</a></div>


        <%--    搜索栏     --%>
        <div class="padding border-bottom" >
            <ul class="search" style="padding-left:10px;">
                <%--    管理员身份可以添加医生     --%>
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
                <li style="margin: 3px 0 0 150px;">搜索：</li>
                <li>姓名
                    <input class="input in-name" type="text" name="name" placeholder="请输入姓名" value="${condition_name}" style="width: 110px;height: 37px;display: inline-block">



                    &nbsp;&nbsp;
                    所属科室
                    <select name="departmentId" class="input in-department"  style="width:100px; line-height:17px;display:inline-block">
                        <option value="0">不限</option>
                        <c:forEach
                                var="department"
                                items="${departmentList}"
                                begin="0"
                                end="<%=departmentList.size()%>"
                                step="1"
                                varStatus="status" >

                            <!--  渲染数据  -->
                            <option value="${department.departmentId}"
                                    <c:if test="${condition_departmentId==department.departmentId}">selected</c:if>
                            >
                                    ${department.departmentName}
                            </option>
                        </c:forEach>
                    </select>
                    &nbsp;&nbsp
                    职称
                    <select name="professionalTitleId" class="input in-profession" style="width:100px; line-height:17px;display:inline-block">
                        <option value="0">不限</option>
                        <c:forEach
                                var="profession"
                                items="${professionList}"
                                begin="0"
                                end="<%=professionalTitleList.size()%>"
                                step="1"
                                varStatus="status" >

                            <!--  渲染数据  -->
                            <option value="${profession.id}"
                                    <c:if test="${condition_titleId==profession.id}">selected</c:if>s
                            >${profession.titleName}</option>

                        </c:forEach>
                    </select>

<%--                    &nbsp;&nbsp;&nbsp;&nbsp;--%>
<%--                    挂号费区间--%>
<%--                    <input class="input in-minFee" type="text" name="minFee" placeholder="最低金额" style="width: 80px;height: 37px;display: inline-block;">--%>
<%--                    ---%>
<%--                    <input class="input in-maxFee" type="text" name="maxFee" placeholder="最高金额" style="width: 80px;height: 37px;display: inline-block;">--%>

                    &nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="text" placeholder="请输入医生工号精确搜索" value="${condition_jobNumber}" name="jobNumber" class="input in-jobNumber" style="width:250px; line-height:17px;display:inline-block" />
<%--                    <a href="<%=request.getContextPath()%>/patient/getDoctors" class="button border-main icon-search" > 搜索</a>--%>
                    &nbsp;&nbsp;   &nbsp;&nbsp;   &nbsp;&nbsp;
                    <div style="display: inline-block;cursor: pointer;" class="button border-main icon-search" > 搜索</div>
                </li>
            </ul>
        </div>

<!-----------------------------------------  表格 ----------------------------------------------------------->
        <div style="overflow: scroll">
        <table class="table table-hover text-center">
            <tr >
                <th style="text-align:left; padding-left:20px;">工号</th>
                <th style="width:65px;">姓名</th>
                <th>头像</th>
                <th style="width: 120px;">科室/头衔</th>
                <th style="width:80px;">挂号费</th>
                <th style="width:50px;">电话</th>
                <th style="width:20px;">邮箱</th>
                <th style="width:300px;">简介</th>
                <th>入职日期</th>
<%--                <th style="width: 130px">操作</th>--%>
            </tr>
            <volist name="list" id="vo" >

            <div class="doctorListTable">
            <%--   医生信息获取   --%>

                <%
                    int pageSize = 5;//页大小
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

                <c:forEach var="doctor" items="${doctorList}">
                    <tr>
                        <td style="text-align:center; padding-left:10px;">${doctor.jobNumber}</td>
                        <td>${doctor.name} </td>
                        <td><img src="<%=request.getContextPath()%>${doctor.avatar}"  width="70" height="93" /></td>

                        <td> ${departmentMap.get(doctor.departmentId)} </br> ${professionMap.get(doctor.professionalTitleId)} </td>

                        <td>${doctor.registrationFee}</td>
                            <%--                    <font color="#00CC99">首页</font>--%>
                        <td>${doctor.phone}</td>
                        <td>${doctor.email}</td>
                        <td style="border: 2px solid #eee5e5;"> &nbsp;&nbsp;&nbsp;&nbsp;  ${doctor.introduction}</td>

                        <td style="width: 150px;"> ${doctor.entryDate} </td>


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
                        <c:forEach var="page" items="${pageNumArr}" varStatus="status">
                            <a href="#" value="1" onclick="selectPage(this)" class="pageBtn
                                <c:if test="${page==pageIndex}">
                                    activePage
                                </c:if>
                            ">${page}</a>
                        </c:forEach>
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


<!-- 注册结果提示框 -->
<div class="toast toast_fail" style="width: 280px;"></div>

<script src="<%=request.getContextPath()%>/js/jquery-1.8.3.min.js"></script>
<script src="<%=request.getContextPath()%>/js/axios.min.js"></script>
<script type="text/javascript">

    //显示提示框
    function showToast(result, message){
        const toast = document.querySelector('.toast')

        if(result == true){
            console.log(message+": 恭喜您注册成功！")
            toast.innerHTML=message+": 恭喜您注册成功！"
            toast.classList.add('toast_success')
            toast.classList.remove('toast_fail')
        }
        else{
            console.log(message)
            toast.innerHTML = message
            toast.classList.add('toast_fail')
            toast.classList.remove('toast_success')
        }
        toast.style.top = "20px"
        setTimeout(()=>{
            toast.style.top = "-100px"
            if(result === true){
                form.submit()
            }
        },1000)
    }

    //提交表单
    function submitForm(){
        document.querySelector('.form').submit()
    }

    //点击搜索
    document.querySelector('.icon-search').addEventListener('click', function (){
        //页码为第一页
        document.querySelector('.currentPageIndex').value=1
        submitForm()
    })
    //点击页码
    //点击页码
    const current = parseInt(document.querySelector('.currentPageIndex').value)  //当前页码的数字
    function selectPage(e){
        document.querySelector('.currentPageIndex').value=e.innerHTML
        submitForm()
    }
    function prePage(){
        if(current>1){
            document.querySelector('.currentPageIndex').value=current-1
            submitForm()
        }
        else {
            showToast(false,"当前已经是第一页")
        }
    }
    function nextPage(){
        console.log('点击下一页！')
        const current = parseInt(document.querySelector('.currentPageIndex').value)
        if(current<${pageNum}){
            console.log('成功跳转！')
            document.querySelector('.currentPageIndex').value=current+1
            submitForm()
        }
        else {
            console.log('不能跳转...！')
            showToast(false,"当前已经是最后一页")
        }
    }
    function lastPage(){
        if(current<${pageNum}){
            document.querySelector('.currentPageIndex').value=${pageNum}
                submitForm()
        }
        else {
            showToast(false,"当前已经是最后一页")
        }
    }

    <%--function selectPage(e){--%>
    <%--    document.querySelector('.currentPageIndex').value=e.innerHTML--%>
    <%--    submitForm()--%>
    <%--}--%>
    <%--function prePage(){--%>
    <%--    const current = parseInt(document.querySelector('.currentPageIndex').value)--%>
    <%--    if(current>1){--%>
    <%--        document.querySelector('.currentPageIndex').value=current-1--%>
    <%--        submitForm()--%>
    <%--    }--%>
    <%--}--%>
    <%--function nextPage(){--%>
    <%--    const current = parseInt(document.querySelector('.currentPageIndex').value)--%>
    <%--    if(current<${pageNum}){--%>
    <%--        document.querySelector('.currentPageIndex').value=current+1--%>
    <%--        submitForm()--%>
    <%--    }--%>
    <%--}--%>
    <%--function lastPage(){--%>
    <%--    document.querySelector('.currentPageIndex').value=${pageNum}--%>
    <%--    submitForm()--%>
    <%--}--%>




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
