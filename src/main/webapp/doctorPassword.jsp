<%--
  Created by IntelliJ IDEA.
  User: Ludy
  Date: 2024/7/17
  Time: 16:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title></title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<div class="panel admin-panel">
    <div class="panel-head" id="add"><strong><span class="icon-pencil-square-o"></span>修改密码</strong></div>
    <div class="body-content">
        <form method="post" class="form-x" action="<%=request.getContextPath()%>/backend/UpdateDoctorPwdServlet" enctype="multipart/form-data">
            <input type="hidden" class="input w50 in-jobNumber" value="${doctorBack.jobNumber}" name="jobNumber"  />
        <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>请输入旧密码：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50 in-oldPassword"  name="oldPassword"  />
                    <%--                    <div class="tips"></div>--%>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>请输入新密码：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50 in-newPassword" name="newPassword" <%--readonly--%> />
                    <%--                    <div class="tips"></div>--%>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>请确认新密码：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50 in-newPassword2"name="newPassword2" <%--readonly--%> />
                    <%--                    <div class="tips"></div>--%>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>

            <%--<div class="form-group">
                <div class="label">
                    <label>需要修改密码?</label>
                </div>
                <div class="field">
                    <input type="checkbox" name="needChangePassword" class="in-needChange" onchange="checkedChange(this)" style="margin-top: 10px">
                </div>
            </div>--%>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label></label>
                </div>
                <div class="field">
                    <button class="button bg-main icon-check-square-o" type="submit"> 提交</button>
                </div>
            </div>
        </form>
    </div>
</div>

<!-- 修改结果提示框 -->
<div class="toast toast_fail" style="width: 280px;"></div>

<script src="<%=request.getContextPath()%>/js/axios.min.js"></script>

<script>

    //显示提示框，result为bool值成功或失败，message为提示信息
    function showToast(result ,message){
        const toast = document.querySelector('.toast')
        toast.innerHTML=message
        if(result===true){  //成功信息
            toast.classList.add('toast_success')
            toast.classList.remove('toast_fail')
        }
        else{ //失败信息
            toast.classList.add('toast_fail')
            toast.classList.remove('toast_success')
        }
        toast.style.top = "20px"
        setTimeout(()=>{
            toast.style.top = "-100px"
            // if(result===true){
            // }
        },1000)

    }

    //提交表单（点击提交）
    document.querySelector('.form-x').addEventListener('submit',function (e){
        console.log('提交表单')
        e.preventDefault()
        const formDOM = document.querySelector('.form-x')

        const oldPassword = document.querySelector('.in-oldPassword')
        const newPassword = document.querySelector('.in-newPassword')
        const newPassword2 = document.querySelector('.in-newPassword2')


        //校验密码不为空
        if(oldPassword.value===''||newPassword.value===''||newPassword2.value===''){
                console.log('密码框不能为空！')
                showToast(false,'密码框不能为空！')
                return
        }

        //校验两次密码一致性
        if(newPassword.value!==newPassword2.value){
            console.log('两次密码不一致！')
            showToast(false,'两次密码不一致！')
            return
        }

        //校验密码
        const jobNumber = document.querySelector('.in-jobNumber')
        console.log('校验密码，身份证是'+jobNumber)
        axios({
                url: "<%=request.getContextPath()%>/backend/checkPassword",
                method: 'post',
                params:{
                    jobNumber: jobNumber.value,
                    password: oldPassword.value
                }
            }).then(        //3. 调用then函数,利用回调接收结果
                result => {
                    console.log("结果："+result.data)
                    if(result.data===true){
                        //旧密码正确，提交表单
                        showToast(true, "修改成功！")
                        setTimeout(()=>{
                            formDOM.submit()
                        },1000)
                        console.log('4')
                    }else{
                        //旧密码错误
                        showToast(false, "旧密码错误！")
                    }

                }
        ).catch(	err => {console.log("校验密码请求错误！")})
        })

</script>
</body>
</html>
