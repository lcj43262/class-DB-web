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
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/doctor.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<form method="post" action="<%=request.getContextPath()%>/patient/getDoctors" id="listform" class="form">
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
               <%-- <li>搜索：</li>--%>
                <li>姓名
                    <input class="input in-name" type="text" name="name" placeholder="请输入姓名" style="width: 110px;height: 37px;display: inline-block">



                    &nbsp;&nbsp;
                    所属科室
                    <select name="departmentId" class="input in-department"  style="width:100px; line-height:17px;display:inline-block">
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
                    <select name="professionalTitleId" class="input in-profession"  style="width:100px; line-height:17px;display:inline-block">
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
                    <input class="input in-minFee" type="text" name="minFee" placeholder="最低金额" style="width: 80px;height: 37px;display: inline-block;">
                    -
                    <input class="input in-maxFee" type="text" name="maxFee" placeholder="最高金额" style="width: 80px;height: 37px;display: inline-block;">

                    &nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="text" placeholder="请输入医生工号精确搜索" name="jobNumber" class="input in-jobNumber" style="width:250px; line-height:17px;display:inline-block" />
<%--                    <a href="<%=request.getContextPath()%>/patient/getDoctors" class="button border-main icon-search" > 搜索</a>--%>
                    <div style="display: inline-block" class="button border-main icon-search" > 搜索</div>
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
                <th style="width: 120px;">部门/头衔</th>
                <th style="width:80px;">挂号费</th>
                <th>电话</th>
                <th>邮箱</th>
                <th style="width:300px;">简介</th>
                <th width="10%">入职日期</th>
                <th style="width: 130px">操作</th>
            </tr>
            <volist name="list" id="vo" >

            <div class="doctorListTable">
            <%--   医生信息获取   --%>

                <%

                    //页大小
                    int pageSize = 5;
                    //所有医生列表数据
//                    List<Doctor> doctorList = new DoctorService().selectWithPage(1,pageSize);
//                    request.setAttribute("doctorList", doctorList);

//                    //总记录数
//                    int totalNum = new DoctorService().getCount();
//                    //页面总数
//                    int pageNum = totalNum/pageSize;
//                    if(totalNum%pageSize>0){
//                        pageNum+=1;
//                    }
//                    Integer []pageNumArr = new Integer[pageNum];
//                    for (int i = 0;i<pageNum;i++) {
//                        pageNumArr[i] = i+1;
//                    }
//                    request.setAttribute("pageNum",pageNum);
//                    request.setAttribute("pageNumArr",pageNumArr);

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
                        <td> ${doctor.entryDate} </td>
                        <td><div class="button-group">
                            <a style="margin: 10px 0 10px 10px; border-radius: 5px;" class="button border-main" href="/add.html"><span class="icon-edit"></span> 修改</a>
                            <a style="margin: 10px 0 10px 10px;border-radius: 5px;" class="button border-red" href="javascript:void(0)" onclick="return del(1,1,1)"><span class="icon-trash-o"></span> 删除</a>
                        </div></td>
                    </tr>

                </c:forEach>

            </div>
            </volist>
        </table>


            <%--    页码管理    --%>
<%--            <c:set var="pageNum" value="${pageNum}"/>--%>

            <tr>
                <td colspan="10">
                    <div class="pagelist" >
                        <a href="#" onclick="prePage()">上一页</a>
                        <c:forEach var="page" items="${pageNumArr}" varStatus="status">
                            <a href="#" value="1" onclick="selectPage(this)" class="pageBtn">${page}</a>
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




<script src="<%=request.getContextPath()%>/js/jquery-1.8.3.min.js"></script>
<script src="<%=request.getContextPath()%>/js/axios.min.js"></script>
<script type="text/javascript">


    //当前页码按钮变蓝显示
    const pageBtns = document.querySelectorAll('.pageBtn')
    const currentPageIndex = document.querySelector('.currentPageIndex').value
    for(let i = 0;i<pageBtns.length;i++){
        if(pageBtns[i].innerHTML==currentPageIndex){
            pageBtns[i].classList.add('activePage')
        }
        else {
            pageBtns[i].classList.remove('activePage')
        }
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

    function selectPage(e){
        document.querySelector('.currentPageIndex').value=e.innerHTML
        submitForm()
    }
    function prePage(){
        const current = parseInt(document.querySelector('.currentPageIndex').value)
        if(current>1){
            document.querySelector('.currentPageIndex').value=current-1
            submitForm()
        }
    }
    function nextPage(){
        const current = parseInt(document.querySelector('.currentPageIndex').value)
        if(current<${pageNum}){
            document.querySelector('.currentPageIndex').value=current+1
            submitForm()
        }
    }
    function lastPage(){
        document.querySelector('.currentPageIndex').value=${pageNum}
        submitForm()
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





    // let obj = {
    //     name: 'wxz',
    //     age: '18'
    // }
    // obj = JSON.stringify(obj)

    //获取医生列表函数（含条件）
    <%--function getDoctorListWithCondition(pageIndex, pageSize){--%>
    <%--    console.log('查找医生列表...')--%>
    <%--    const name = document.querySelector('.in-name').value--%>
    <%--    const departmentId = document.querySelector('.in-department').value--%>
    <%--    const professionalTitleId = document.querySelector('.in-profession').value--%>
    <%--    const minFee = document.querySelector('.in-minFee').value--%>
    <%--    const maxFee = document.querySelector('.in-maxFee').value--%>
    <%--    const jobNumber = document.querySelector('.in-jobNumber').value--%>


    <%--    let dataList--%>
    <%--    function test(){--%>
    <%--        console.log(`***:${xxx}`)--%>
    <%--        console.log(`---:${test}`)--%>
    <%--        console.log(`-----: ${strTest}`)--%>
    <%--        //渲染医生--%>
    <%--        const doctorListBOM = document.querySelector('.table-hover');--%>
    <%--        console.log('--------------------------------x-------------------------------------------')--%>
    <%--        // doctorListBOM.style="background-color:pink;"--%>
    <%--        console.log(doctorListBOM.innerHTML)--%>
    <%--        console.log('---------------------------------x------------------------------------------')--%>
    <%--        // doctorListBOM.innerHTML = '';--%>
    <%--        for (let i = 0; i < dataList.length; i++) {--%>
    <%--            // for (let i = 0; i < result.data.length; i++) {--%>
    <%--            console.log('----------------------'+i+'------------------------------')--%>
    <%--            console.log(dataList[i].jobNumber)--%>
    <%--            console.log(dataList[i].name)--%>
    <%--            console.log(dataList[i].avatar)--%>
    <%--            console.log(dataList[i].registrationFee)--%>
    <%--            console.log(dataList[i].phone)--%>
    <%--            console.log(dataList[i].email)--%>
    <%--            console.log(dataList[i].introduction)--%>
    <%--            console.log(dataList[i].entryDate)--%>
    <%--            console.log('----------------------------------------------------')--%>
    <%--            const namexx = 'wxz'--%>
    <%--            doctorListBOM.innerHTML+=`--%>
    <%--                <tr>--%>
    <%--                    <td style="text-align:center; padding-left:10px;">${dataList[i].jobNumber}</td>--%>
    <%--                    <td>${namexx} </td>--%>
    <%--                    <td><img src="<%=request.getContextPath()%>${dataList[i].avatar}" width="70" height="70" /></td>--%>

    <%--                    <td> 1 </br> 2 </td>--%>

    <%--                    <td>${dataList[i].registrationFee}</td>--%>
    <%--                        &lt;%&ndash;                    <font color="#00CC99">首页</font>&ndash;%&gt;--%>
    <%--                    <td>${dataList[i].phone}</td>--%>
    <%--                    <td>${dataList[i].email}</td>--%>
    <%--                    <td style="border: 2px solid #eee5e5;"> &nbsp;&nbsp;&nbsp;&nbsp;  ${dataList[i].introduction}</td>--%>
    <%--                    <td> ${dataList[i].entryDate} </td>--%>
    <%--                    <td><div class="button-group">--%>
    <%--                        <a style="margin: 10px 0 10px 10px; border-radius: 5px;" class="button border-main" href="add.html"><span class="icon-edit"></span> 修改</a>--%>
    <%--                        <a style="margin: 10px 0 10px 10px;border-radius: 5px;" class="button border-red" href="javascript:void(0)" onclick="return del(1,1,1)"><span class="icon-trash-o"></span> 删除</a>--%>
    <%--                    </div></td>--%>
    <%--                </tr>--%>
    <%--                `--%>
    <%--        }--%>

    <%--    }--%>
    <%--    axios({--%>

    <%--        url: "<%=request.getContextPath()%>/getDoctors",    //请求地址--%>
    <%--        method: 'get',								  //请求方法（默认为GET）--%>
    <%--        params:{--%>
    <%--            name,departmentId,professionalTitleId,minFee,maxFee,jobNumber,pageIndex,pageSize--%>
    <%--        },--%>
    <%--        dataType : "json",--%>


    <%--    })--%>
    <%--        // .then(response=>response.json())--%>
    <%--        .then(        //3. 调用then函数,利用回调接收结果--%>
    <%--        result => {--%>
    <%--            dataList = result.data--%>
    <%--            test()--%>
    <%--            return--%>
    <%--            console.log('请求结果result.data[0]:' + result.data[1].name)--%>
    <%--            console.log('---------------------------------------------------------------------------')--%>
    <%--            //渲染医生--%>
    <%--            const doctorListBOM = document.querySelector('.table-hover');--%>
    <%--            console.log('--------------------------------x-------------------------------------------')--%>
    <%--            // doctorListBOM.style="background-color:pink;"--%>
    <%--            console.log(doctorListBOM.innerHTML)--%>
    <%--            console.log('---------------------------------x------------------------------------------')--%>
    <%--            // doctorListBOM.innerHTML = '';--%>
    <%--            for (let i = 0; i < result.data.length; i++) {--%>
    <%--                // for (let i = 0; i < result.data.length; i++) {--%>
    <%--                console.log('----------------------'+i+'------------------------------')--%>
    <%--                console.log(result.data[i].jobNumber)--%>
    <%--                console.log(result.data[i].name)--%>
    <%--                console.log(result.data[i].avatar)--%>
    <%--                console.log(result.data[i].registrationFee)--%>
    <%--                console.log(result.data[i].phone)--%>
    <%--                console.log(result.data[i].email)--%>
    <%--                console.log(result.data[i].introduction)--%>
    <%--                console.log(result.data[i].entryDate)--%>
    <%--                console.log('----------------------------------------------------')--%>
    <%--                const namexx = 'wxz'--%>
    <%--                doctorListBOM.innerHTML+=`--%>
    <%--                <tr>--%>
    <%--                    <td style="text-align:center; padding-left:10px;">${result.data[i].jobNumber}</td>--%>
    <%--                    <td>${namexx} </td>--%>
    <%--                    <td><img src="<%=request.getContextPath()%>${result.data[i].avatar}" width="70" height="70" /></td>--%>

    <%--                    <td> 1 </br> 2 </td>--%>

    <%--                    <td>${result.data[i].registrationFee}</td>--%>
    <%--                        &lt;%&ndash;                    <font color="#00CC99">首页</font>&ndash;%&gt;--%>
    <%--                    <td>${result.data[i].phone}</td>--%>
    <%--                    <td>${result.data[i].email}</td>--%>
    <%--                    <td style="border: 2px solid #eee5e5;"> &nbsp;&nbsp;&nbsp;&nbsp;  ${result.data[i].introduction}</td>--%>
    <%--                    <td> ${result.data[i].entryDate} </td>--%>
    <%--                    <td><div class="button-group">--%>
    <%--                        <a style="margin: 10px 0 10px 10px; border-radius: 5px;" class="button border-main" href="add.html"><span class="icon-edit"></span> 修改</a>--%>
    <%--                        <a style="margin: 10px 0 10px 10px;border-radius: 5px;" class="button border-red" href="javascript:void(0)" onclick="return del(1,1,1)"><span class="icon-trash-o"></span> 删除</a>--%>
    <%--                    </div></td>--%>
    <%--                </tr>--%>
    <%--                `--%>
    <%--            }--%>


    <%--        }--%>
    <%--     ).catch(		//4. 调用catch函数,利用回调处理错误结果--%>
    <%--        err => {--%>
    <%--            console.log("错误信息：")--%>
    <%--            console.log(err)--%>
    <%--            // err.response.data.message--%>
    <%--        }--%>
    <%--    )--%>


    <%--    console.log("结束请求函数")--%>

    <%--}--%>

</script>

</body>
</html>
