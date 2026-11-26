<%--
  Created by IntelliJ IDEA.
  User: WXZ
  Date: 2024/7/16
  Time: 9:40
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>修改信息</title>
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

        <form method="post" class="form-x" action="<%=request.getContextPath()%>/patient/modifyPatient" enctype="multipart/form-data">
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>身份证号：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50 in-idCardNumber" value="${patientBack.idCardNumber}" name="idCardNumber" readonly />
                    <%--                    <div class="tips"></div>--%>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>姓名：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50" value="${patientBack.name}" name="name" readonly />
                    <%--                    <div class="tips"></div>--%>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group" style="display: flex">
                <div class="label" style="align-self: center">
                    <label>头像：</label>
                </div>
                <div class="field">
                    <img src="<%=request.getContextPath()%>${patientBack.avatar}" width="70px" style="width: 70px;">
                    <input type="file" class="button margin-left in-avatar" id="image1" name="avatar">
                    <%--                    <img src="<%=request.getContextPath()%>>${patientBack.avatar}" width="70px" height="93px">--%>
                    <%--                    <input type="file" name="avatar" class="input tips" style="width:25%; float:left;"  value=""  data-toggle="hover" data-place="right" data-image="" />--%>
                    <%--                    <input type="file" class="button bg-blue margin-left in-avatar" id="image1" value="+ 浏览上传">--%>
                </div>
            </div>

            <%--    ----------------------------------------------------------------------------------------------------------        --%>

            <div class="form-group">
                <div class="label">
                    <label>电话：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50 in-phone" name="phone" value="${patientBack.phone}" />
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>

            <div class="form-group">
                <div class="label">
                    <label>邮箱：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50 in-email" name="email" value="${patientBack.email}" />
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>


            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>请输入旧密码：</label>
                </div>
                <div class="field">
                    <input type="password" class="input w50 in-oldPassword"  name="oldPassword" readonly />
                    <%--                    <div class="tips"></div>--%>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>请输入新密码：</label>
                </div>
                <div class="field">
                    <input type="password" class="input w50 in-newPassword" name="newPassword" readonly />
                    <%--                    <div class="tips"></div>--%>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>
            <div class="form-group">
                <div class="label">
                    <label>请确认新密码：</label>
                </div>
                <div class="field">
                    <input type="password" class="input w50 in-newPassword2"name="newPassword2" readonly />
                    <%--                    <div class="tips"></div>--%>
                </div>
            </div>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>

            <div class="form-group">
                <div class="label">
                    <label>需要修改密码?</label>
                </div>
                <div class="field">
                    <input type="checkbox" name="needChangePassword" class="in-needChange" onchange="checkedChange(this)" style="margin-top: 10px">
                </div>
            </div>
<%--            需要修改密码<input type="checkbox" name="needChangePassword" class="in-needChange" onchange="checkedChange(this)">--%>
            <%--    ----------------------------------------------------------------------------------------------------------        --%>

            <div class="form-group">
                <div class="label">
                    <label></label>
                </div>
                <div class="field">
                    <button class="button bg-main icon-check-square-o" type="submit"> 确认修改</button>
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

   // 点击需要修改密码的复选框,密码输入框的状态变化（只读模式+清空内容）
    function checkedChange(e){
        console.log('修改密码选择')
        const oldPassword = document.querySelector('.in-oldPassword')
        const newPassword = document.querySelector('.in-newPassword')
        const newPassword2 = document.querySelector('.in-newPassword2')
        console.log(e.checked)
        if(e.checked===true){
            console.log("勾选")
            oldPassword.readOnly= false
            newPassword.readOnly= false
            newPassword2.readOnly = false
        }
        else{
            console.log("取消勾选")
            oldPassword.readOnly= true
            newPassword.readOnly= true
            newPassword2.readOnly = true

            oldPassword.value = ''
            newPassword.value = ''
            newPassword2.value = ''
        }
    }

    //提交表单（点击提交）
   document.querySelector('.form-x').addEventListener('submit',function (e){
       console.log('提交表单')
       e.preventDefault()
       const formDOM = document.querySelector('.form-x')

       const oldPassword = document.querySelector('.in-oldPassword')
       const newPassword = document.querySelector('.in-newPassword')
       const newPassword2 = document.querySelector('.in-newPassword2')
       const needChangePassword = document.querySelector('.in-needChange')
       const phone = document.querySelector('.in-phone')
       const email = document.querySelector('.in-email')
       const avatar = document.querySelector('.in-avatar')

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

       if(needChangePassword.checked){
           if(oldPassword.value===''||newPassword.value===''||newPassword2.value===''){
               console.log('密码框不能为空！')
               showToast(false,'密码框不能为空！')
               return
           }
       }
       //校验两次密码一致性
       if(newPassword.value!==newPassword2.value){
           console.log('两次密码不一致！')
           showToast(false,'两次密码不一致！')
           return
       }

       //校验密码
       if(needChangePassword.checked){
           const idCardNumber = document.querySelector('.in-idCardNumber')
           console.log('校验密码，身份证是'+idCardNumber)
           axios({
               url: "<%=request.getContextPath()%>/patient/checkPassword",
               method: 'post',
               params:{
                   idCardNumber: idCardNumber.value,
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
       }
       else{
           showToast(true, "修改成功！")
           setTimeout(()=>{
               formDOM.submit()
           },1000)
           setTimeout(()=>{
               window.location.href = '<%=request.getContextPath()%>/login.jsp'
           },2000)
       }




       //提交表单
       // showToast(true, "修改成功！")
       // e.submit()

   })
</script>
</body>
</html>
