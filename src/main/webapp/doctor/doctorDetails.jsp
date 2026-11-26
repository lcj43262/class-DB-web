<%--
  Created by IntelliJ IDEA.
  User: Ludy
  Date: 2024/7/15
  Time: 21:11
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
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/WXZ.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<div class="panel admin-panel">
    <div class="panel-head" id="add"><strong><span class="icon-pencil-square-o"></span>修改个人信息</strong></div>
    <div class="body-content">
        <form method="post" class="form-x" action="<%=request.getContextPath()%>/backend/updateDoctorDetailsServlet<%--${root}/backend/updateDoctorDetailsServlet--%>" enctype="multipart/form-data">

                 <%--只读信息--%>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>工号：</label>
                </div>
                <div class="field">
                    <input type="text" value="${doctorBack.jobNumber}" readonly class="input w50 " name="jobNumber"  />
                    <div class="tips"></div>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>真实名称：</label>
                </div>
                <div class="field">
                    <input type="text" value="${doctorBack.name}" readonly class="input w50"  name="name"  />
                    <div class="tips"></div>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
                <%--可修改信息--%>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group" style="display: flex">
                <div class="label" style="align-self: center">
                    <label>头像：</label>
                </div>
                <div class="field">
                    <input style="width:270px;background-color: #eeeeee;color: #000" type="file" name="image" class="button bg-blue margin-left in-avatar" id="image1" value="+ 浏览上传"  <%--style="float:left;"--%>>
                    <input type="hidden" value="${doctorBack.avatar}"  class="input w50"  name="avatar"  />
                    <c:if test="${not empty doctorBack.avatar}">
                        <img src="<%=request.getContextPath()%>/${doctorBack.avatar}" width="70px" style="width: 70px;">
                    </c:if>
                    <c:if test="${empty doctorBack.avatar}" >
                        <img src="${images}/y.jpg" width="70px" style="width: 70px;">
                    </c:if>
                </div>
            </div>

            <%--<div class="form-group" style="display: flex">
                <div class="label" style="align-self: center">
                    <label>头像：</label>
                </div>
                <div class="field">
                    <img src="<%=request.getContextPath()%>${doctorBack.avatar}" width="70px" style="width: 70px;">
                    <input type="file" class="button margin-left in-avatar" id="image1" name="avatar">
                </div>
            </div>--%>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>电话号码：</label>
                </div>
                <div class="field">
                    <input type="text" value="${doctorBack.phone}"  class="input w50 in-phone"  name="phone"  />
                    <div class="tips"></div>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>邮箱地址：</label>
                </div>
                <div class="field">
                    <input type="text" value="${doctorBack.email}"  class="input w50 in-email"  name="email"  />
                    <div class="tips"></div>
                </div>
            </div>

            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>个人描述：</label>
                </div>
                <div class="field">
                    <textarea class="input" name="introduction" style=" height:90px;">${doctorBack.introduction}</textarea>
                    <div class="tips"></div>
                </div>
            </div>

            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="field">
                    <button class="button bg-main icon-check-square-o" type="submit" style="margin-left:130px;"> 提交</button>
                </div>
            </div>
        </form>
    </div>
</div>

<!-- 修改结果提示框 -->
<div class="toast toast_fail" style="width: 280px;"></div>

<script src="<%=request.getContextPath()%>/js/axios.min.js"></script>
<script>
    //选择头像后回显
    const avatar = document.querySelector('.in-avatar')
    avatar.addEventListener('change',function (e){
        console.log('选择了头像')
        const file = e.target.files[0]; // 获取用户选择的文件
        if (file) {
            const reader = new FileReader(); // 创建一个FileReader实例
            reader.readAsDataURL(file); // 读取文件内容并以DataURL的形式表示
            reader.onload = function(e) {
                // 当文件读取完成后，执行这里的代码
                const img = document.querySelector('img');
                img.src = e.target.result; // 将图片显示在img标签中
                // img.style.display = 'block'; // 显示图片
            };
        }
    })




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

        const phone = document.querySelector('.in-phone')
        const email = document.querySelector('.in-email')

        //校验空
        if(phone.value===''){
            console.log('请输入电话号码！')
            showToast(false,'请输入电话号码！')
            return
        }else if(email.value===''){
            console.log('请输入邮箱！')
            showToast(false,'请输入邮箱！')
            return
        }
        showToast(true, "修改成功！")
        setTimeout(()=>{
            formDOM.submit()
        },1000)
        setTimeout(()=>{
            window.location.href = '../login.jsp'
        },2000)
    })
</script>
</body>
</html>
