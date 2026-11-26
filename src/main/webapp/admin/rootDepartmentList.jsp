<%--
  Created by IntelliJ IDEA.
  User: LvTing
  Date: 2024/7/17
  Time: 14:37
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="com.hospital.model.entity.Department" %>
<%@ page import="com.hospital.model.entity.ProfessionalTitle" %>
<%@ page import="com.hospital.service.DepartmentService" %>
<%@ page import="com.hospital.service.ProfessionalTitleService" %>
<%@ page import="com.hospital.model.entity.Doctor" %>
<%@ page import="com.hospital.service.DoctorService" %>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.Date" %>
<%@ page import="com.hospital.model.entity.Patient" %>
<%@ page import="com.hospital.service.PatientService" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <meta name="renderer" content="webkit">
  <title>一级科室表单</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
  <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
  <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<form method="post" action="" id="listform">
  <div class="panel admin-panel">
    <div class="panel-head"><strong class="icon-reorder"> 一级科室列表</strong> <a href="" style="float:right; display:none;">添加字段</a></div>



    <%--    搜索栏     --%>
    <div class="padding border-bottom" >
      <ul class="search" style="padding-left:10px;">
        <%--    管理员身份可以添加科室     --%>
        <c:if test="${ pageContext.request.getSession(false).getAttribute('identity') == '3'}">
          <li> <a  class="button border-main icon-plus-square-o" href="<%=request.getContextPath()%>/addDepartment.jsp?level=1"> 添加一级科室</a> </li>
        </c:if>

        <c:if test="${ pageContext.request.getSession(false).getAttribute('identity') == '3'}">
        <li> <a class="button border-main icon-plus-square-o" href="<%=request.getContextPath()%>/addDepartment.jsp?level=2&departmentId=<%=request.getParameter("departmentId")%>"> 添加二级科室</a> </li>
        </c:if>

      </ul>
    </div>



    <!-----------------------------------------  表格 ----------------------------------------------------------->
    <div style="overflow: scroll">
      <table class="table table-hover text-center">
        <tr >
          <th style="width:200px;">一级科室名</th>
          <th style="width: 400px;">科室简介</th>
          <th style="width: 130px">操作</th>
        </tr>
        <volist name="list" id="vo">
          <%--   科室信息获取   --%>
          <%
            //所有一级科室列表数据
            List<Department> rootDepartmentList = new DepartmentService().getRootDepartment();
            request.setAttribute("rootDepartment",rootDepartmentList);
          %>
          <c:forEach
                  var="rootDepartment"
                  items="${rootDepartmentList}"
                  varStatus="status" >
            <!--  渲染数据  -->
            <tr>
              <td style="width:200px ;">${rootDepartment.departmentName}</td>
              <td style="width: 400px">${rootDepartment.departmentDescription} </td>
              <td><div class="button-group">
                <a style="margin: 10px 0 10px 10px; border-radius: 5px;" class="button border-main" href="<%=request.getContextPath()%>/Department?departmentId=${rootDepartment.departmentId}"><span class="icon-edit"></span> 二级科室</a>
                <a style="margin: 10px 0 10px 10px;border-radius: 5px;" class="button border-red" href="<%=request.getContextPath()%>/deleteRootDepartment?rootDepartmentId=${rootDepartment.departmentId}" onclick="return del(1,1,1)"><span class="icon-trash-o"></span> 删除</a>
              </div></td>
            </tr>

          </c:forEach>


          <%--    页码管理    --%>
          <tr>
            <td colspan="10">
              <div class="pagelist" >
                <a href="">上一页</a>
                <span class="current">1</span>
                <a href="">2</a>
                <a href="">3</a>
                <a href="">下一页</a>
                <a href="">尾页</a>
              </div>
            </td>
          </tr>

        </volist>
      </table>
    </div>
  </div>
</form>
-------------${hadDeleted}---------------------



<script src="<%=request.getContextPath()%>/js/axios.min.js"></script>
<script type="text/javascript">

  console.log('删除结果：'+'${hadDeleted}')
  if('${hadDeleted}'==='no'){
    alert("删除失败！该一级科室下仍存在二级科室！")
  }


  let obj = {
    name: 'wxz',
    age: '18'
  }
  obj = JSON.stringify(obj)

  //获取医生列表
  function getDoctorListWithCondition(name,departmentId,professionalTitleId,minFee,maxFee,jobNumber, pageIndex, pageSize){
    console.log('查找医生列表...')


    axios({

      url: "<%=request.getContextPath()%>/backend/getDoctors",    //请求地址
      method: 'get',								  //请求方法（默认为GET）
      // params:{
      //     obj: '参数obj'
      // }
      date: {											//提交的数据（请求体里携带）
        obj
        //name,departmentId,professionalTitleId,minFee,maxFee,jobNumber, pageIndex, pageSize
      }
    }).then(        //3. 调用then函数,利用回调接收结果
            result => {
              console.log('请求结果；'+result.data)     //result.data是服务器传回的数据
            }
    ).catch(		//4. 调用catch函数,利用回调处理错误结果
            err => {
              console.log("错误信息："+err.response.data.message)
            }
    )


    /* axios({
         url: "<%=request.getContextPath()%>/login",    //请求地址
         method: 'post',								  //请求方法（默认为GET）
         params: {									  //请求参数（请求头里携带）
             username: 'hello ajax',
             password: '123456789',
             identity: '1'
         },
     }).then(        //3. 调用then函数,利用回调接收结果
         result => {

             console.log("------------ajax---------------")
             console.log("结果:"+result.data)
             if(result.data == true){
                 console.log("------------true---------------")
             }
             else{
                 console.log("------------false--------------")
             }
             // setTimeout(()=>{
             //     toast.style.top = "-100px"
             //     if(result.data == true){
             //         clear()
             //         if(identity === "1"){  //患者登录
             //             window.location.href = '/ggbond/patientIndex.jsp'
             //         }
             //         else if(identity === "2"){  //医生登录
             //             window.location.href = '/ggbond/index.jsp'
             //         }else if(identity === "3"){  //管理员登录
             //             window.location.href = '/ggbond/index.jsp'
             //         }
             //         window.location.href = '/ggbond/patientIndex.jsp'
             //     }
             // },1000)
         }
     )*/
    console.log("结束函数")

  }

  document.querySelector('.testaj').addEventListener('click', function (){
    console.log("点击了按钮...")
    getDoctorListWithCondition('name','departmentId','professionalTitleId','minFee','maxFee','jobNumber', 'pageIndex', 'pageSize')
  })




  //搜索
  function search(){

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
