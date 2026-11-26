<%@ page import="java.util.List" %>
<%@ page import="com.hospital.model.entity.Department" %>
<%@ page import="com.hospital.service.DepartmentService" %>
<%@ page import="com.hospital.model.entity.ProfessionalTitle" %>
<%@ page import="com.hospital.service.ProfessionalTitleService" %>


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>注册</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/WXZ.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>


<div class="panel admin-panel margin-top">
    <div class="panel-head" id="add"><strong><span class="icon-pencil-square-o"></span>用户注册</strong></div>
    <div class="body-content">
        <form action="<%=request.getContextPath()%>/register" method="post"  enctype="multipart/form-data" class="form-x doctor">
<%------------------------------------------------------------------------------------------------------------%>
            <div class="form-group">
                <div class="label">
                    <label>身份：</label>
                </div>
                <div class="field">
                    <select class="input w50 in-identity" name="identity">
                        <option selected >我是医生</option>
                        <option >我是患者</option>
                    </select>
                </div>
            </div>
<%------------------------------------------------医生：工号    患者：身份证--------------------------------------------------------%>
            <div class="form-group">
                <div class="label">
                    <label class="job_number_label">工号：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50 in-jobNumber" name="jobNumber" value="" />
                </div>
            </div>
    <%------------------------------------------------------------------------------------------------------------%>
            <div class="form-group">
                <div class="label">
                    <label>密码：</label>
                </div>
                <div class="field">
                    <input type="password" class="input in-password" name="password" value=""/>
                </div>
            </div>
    <%------------------------------------------------------------------------------------------------------------%>
            <div class="form-group">
                <div class="label">
                    <label>确认密码：</label>
                </div>
                <div class="field">
                    <input type="password" class="input in-password2" name="password2" value=""/>
                </div>
            </div>
    <%------------------------------------------------------------------------------------------------------------%>
            <div class="form-group">
                <div class="label">
                    <label>姓名：</label>
                </div>
                <div class="field">
                    <input type="text" class="input in-name" name="name" value=""/>
                </div>
            </div>
    <%------------------------------------------------------------------------------------------------------------%>
            <div class="form-group">
                <div class="label">
                    <label>头像：</label>
                </div>
                <div class="field">
                    <input type="file" class="in-photo" name="photo" />
                </div>
            </div>
    <%------------------------------------------------------------------------------------------------------------%>
            <div class="form-group">
                <div class="label">
                    <label>电话号码：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50 in-phone" name="phone" value="" />
                </div>
            </div>
    <%------------------------------------------------------------------------------------------------------------%>
            <div class="form-group">
                <div class="label">
                    <label>邮箱：</label>
                </div>
                <div class="field">
                    <input type="text" class="input in-email" name="email" value=""/>
                </div>
            </div>
    <%-------------------------------------------- 医生独有的表单 ------------------------------------------------------%>
    <%-------------------------------------------- 医生独有的表单 ------------------------------------------------------%>
    <%-------------------------------------------- 医生独有的表单 ------------------------------------------------------%>
            <div class="doctorUnique">
                <div class="form-group">
                    <div class="label">
                        <label>个人简介：</label>
                    </div>
                    <div class="field">
                        <input type="text" class="input in-introduction" name="introduction" value=""/>
                    </div>
                </div>
                <%------------------------------------------------------------------------------------------------------------%>
                <div class="form-group">
                    <div class="label">
                        <label>挂号费：</label>
                    </div>
                    <div class="field">
                        <input type="text" class="input in-fee" name="fee" value=""/>
                    </div>
                </div>
                <%------------------------------------------------------------------------------------------------------------%>
                <div class="form-group">
                    <div class="label">
                        <label>入职日期：</label>
                    </div>
                    <div class="field">
                        <input type="date" class="input w50 in-date" name="date" value="2000-01-01"/>
                    </div>
                </div>
                <%------------------------------------------------------------------------------------------------------------%>
                <%
                    List<Department> departmentList = new DepartmentService().selectAll();
                    List<ProfessionalTitle> professionalTitleList = new ProfessionalTitleService().selectAll();
                    request.setAttribute("departmentList",departmentList);
                    request.setAttribute("professionList", professionalTitleList);
                %>

                <div class="form-group">
                    <div class="label">
                        <label>所属科室：</label>
                    </div>
                    <div class="field">
                        <select class="input w50 in-department" name="department">

                            <c:forEach
                                    var="department"
                                    items="${departmentList}"
                                    begin="0"
                                    end="<%=departmentList.size()%>"
                                    step="1"
                                    varStatus="status" >

                                <!--  渲染数据  -->
                                <option>${department.departmentName}</option>

                            </c:forEach>

                        </select>
                    </div>
                </div>
                <%------------------------------------------------------------------------------------------------------------%>
                <div class="form-group">
                    <div class="label">
                        <label>职称：</label>
                    </div>
                    <div class="field">
                        <select class="input w50 in-title" name="title">

                            <c:forEach
                                    var="profession"
                                    items="${professionList}"
                                    begin="0"
                                    end="<%=professionalTitleList.size()%>"
                                    step="1"
                                    varStatus="status" >

                                <!--  渲染数据  -->
                                <option>${profession.titleName}</option>

                            </c:forEach>

                        </select>
                    </div>
                </div>
            </div>
    <%-------------------------------------------- 医生独有的表单 ------------------------------------------------------%>
    <%-------------------------------------------- 医生独有的表单 ------------------------------------------------------%>
    <%-------------------------------------------- 医生独有的表单 ------------------------------------------------------%>
            <div class="form-group">
                <div class="label">
                    <label></label>
                </div>
                <div class="field">
                    <button class="button bg-main icon-check-square-o" type="submit"> 提交</button>
                </div>
            </div>
    <%------------------------------------------------------------------------------------------------------------%>

        </form>
    </div>
</div>

<!-- 注册结果提示框 -->
<div class="toast toast_fail" style="width: 280px;"></div>



<script src="<%=request.getContextPath()%>/js/axios.min.js"></script>
<script>
    //清空表单内容
    function clear(){
        document.querySelector('.in-introduction').value = ""
        document.querySelector('.in-fee').value = ""
        document.querySelector('.in-jobNumber').value = ""
        document.querySelector('.in-password').value = ""
        document.querySelector('.in-password2').value = ""
    }

    //身份变化 -> 表单结构跟着变
    const identity = document.querySelector('.in-identity')
    const jobNumberLabel = document.querySelector('.job_number_label')
    const doctorUnique = document.querySelector('.doctorUnique')


    identity.addEventListener('change', function () {
        clear()
        if(identity.value==="我是患者"){
            jobNumberLabel.innerHTML = "身份证号:"
            doctorUnique.style.display = 'none'
        }
        else{
            jobNumberLabel.innerHTML = "工号:"
            doctorUnique.style.display = 'block'
        }
    })


    //注册结果提示框。result代表成功或失败；
    // message为提示信息。成功时传入  患者/医生+name ； 失败传入失败原因
    const form = document.querySelector('form')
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



    //注册校验逻辑处理
    function register() {

        let form = document.querySelector('form');
        form.addEventListener('submit', function (e) {
            e.preventDefault()
            //非空判断
            //let haveNull = false
            if (document.querySelector('.in-jobNumber').value === "") {
                showToast(false, "请输入工号")
                return
            } else if (document.querySelector('.in-password').value === "") {
                showToast(false, "请输入密码")
                return
            } else if (document.querySelector('.in-password2').value === "") {
                showToast(false, "请输入确认密码")
                return

            } else if (document.querySelector('.in-name').value === "") {
                showToast(false, "请输入姓名")
                console.log("请输入姓名！")
                return

            } else if (document.querySelector('.in-photo').value === "") {
                showToast(false, "请选择一张头像")
                return

            } else if (document.querySelector('.in-phone').value === "") {
                showToast(false, "请输入电话号码")
                return

            } else if (document.querySelector('.in-email').value === "") {
                showToast(false, "请输入邮箱")
                return

            } else if (document.querySelector('.in-fee').value === "" && document.querySelector('.in-identity').value === "我是医生") {
                showToast(false, "请输入挂号费")
                return

            }

            //密码一致性
            if(document.querySelector('.in-password').value !== document.querySelector('.in-password2').value){
                // e.preventDefault()
                //弹窗
                showToast(false, "密码不一致，请重新输入！")
                return
            }

            //校验用户是否存在
            const jobNumber = document.querySelector('.in-jobNumber')
            const identity = document.querySelector('.in-identity')
            console.log('校验密码，身份证是'+jobNumber)
            axios({
                url: "<%=request.getContextPath()%>/backend/checkUserExist",
                method: 'post',
                params:{
                    jobNumber: jobNumber.value,
                    identity: identity.value,
                }
            }).then(        //3. 调用then函数,利用回调接收结果
                result => {
                    console.log("结果："+result.data)
                    if(result.data===false){
                        showToast(false, "用户已存在！")
                        console.log("用户已存在！")
                        return
                    }else{
                        //注册成功
                        showToast(true, document.querySelector('.in-name').value)
                        form.submit();
                    }
                }
            ).catch(	err => {console.log("系统错误！")})

            }
        )
    }


    register()




</script>
</body>
</html>
