<%--
  Created by IntelliJ IDEA.
  User: WXZ
  Date: 2024/7/8
  Time: 15:50
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>登录</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/WXZ.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<div class="bg"></div>
<div class="container">
    <div class="line bouncein">
        <div class="xs6 xm4 xs3-move xm4-move">
            <div style="height:150px;"></div>
            <div class="media media-y margin-big-bottom">
            </div>
            <form action="<%=request.getContextPath()%>/login" method="post">
                <div class="panel loginbox">
                    <div class="text-center margin-big padding-big-top"><h1>登录</h1></div>
                    <div class="panel-body" style="padding:30px; padding-bottom:10px; padding-top:10px;">

                        <%--   账号输入框  --%>
                        <div class="form-group">
                            <div class="field field-icon-right">
                                <input type="text" class="input input-big in-username" name="username" placeholder="登录账号" data-validate="required:请填写账号" />
                                <span class="icon icon-user margin-small"></span>
                            </div>
                        </div>

                        <%--   密码输入框  --%>
                        <div class="form-group">
                            <div class="field field-icon-right">
                                <input type="password" class="input input-big in-password" name="password" placeholder="登录密码" data-validate="required:请填写密码" />
                                <span class="icon icon-key margin-small"></span>
                            </div>
                        </div>
                        <%--   验证码输入框  --%>
                        <div class="form-group">
                            <div class="field">
                                <input type="text" class="input input-big in-code" name="code" placeholder="填写右侧的验证码" data-validate="required:请填写右侧的验证码" />
                                <img src="<%=request.getContextPath()%>/backend/captServlet" alt="" width="100" height="32" class="passcode" style="height:43px;cursor:pointer;" onclick="this.src=this.src+'?'">

                            </div>
                        </div>

                        <%--  身份选择   --%>
                        <div class="form-group2">
                            <div class="select in-identity">
                                <span class="radio"><input type="radio" value="1" name="identity" checked />我是患者</span>
                                <span class="radio"><input type="radio" value="2" name="identity"  />我是医生</span>
                                <span class="radio"><input type="radio" value="3" name="identity"  />我是管理员</span>
                            </div>
                        </div>

                        <%--  注册按钮 --%>
                        <div style="margin: 20px auto -15px;width: 150px;">
                            <a href="<%=request.getContextPath()%>/register.jsp" class="register">没有账号？立即注册</a>
                        </div>

                    </div>
                    <%--   登录按钮  --%>
                    <div style="padding:30px;"><input type="submit" class="button button-block bg-main text-big input-big" value="登录"></div>
                </div>
            </form>
        </div>
    </div>
</div>


<!-- 登录结果提示框 -->
<div class="toast" style="width: 280px;"></div>


<script src="<%=request.getContextPath()%>/js/axios.min.js"></script>
<script>
    //清空输入内容
    function clear(){
        document.querySelector('.in-username').value = ''
        document.querySelector('.in-password').value = ''
        document.querySelector('.in-code').value = ''
    }

    document.querySelector('.register').addEventListener('click', clear)

    //登录
    function login() {
        console.log("登录按钮事件绑定")
        const form = document.querySelector('form')
        form.addEventListener('submit', function (e) {
            e.preventDefault()
            const username = document.querySelector('.in-username').value
            const password = document.querySelector('.in-password').value
            const code = document.querySelector('.in-code').value
            // console.log("登录...")
            // console.log("用户名："+username)
            // console.log("密码："+password)

            let identity
            const identities = document.getElementsByName('identity')
            for(const iden of identities){
                if(iden.checked){
                    identity = iden.value
                    break;
                }
            }
            axios({
                url: "<%=request.getContextPath()%>/login",    //请求地址
                method: 'post',								  //请求方法（默认为GET）
                params: {									  //请求参数（请求头里携带）
                    username,
                    password,
                    identity,
                    code
                },
            }).then(        //3. 调用then函数,利用回调接收结果.true表示登陆成功，否则结果为失败原因（弹窗显示）
                result => {
                    const toast = document.querySelector('.toast')
                    console.log("结果:"+result.data)
                    if(result.data == true){
                        console.log("登录成功：")
                        toast.innerHTML="登录成功！"
                        toast.classList.add('toast_success')
                        toast.classList.remove('toast_fail')
                    }
                    else{
                        console.log("登录失败"+result.data)
                        toast.innerHTML=result.data
                        toast.classList.add('toast_fail')
                        toast.classList.remove('toast_success')
                    }
                    toast.style.top = "20px"
                    setTimeout(()=>{
                        toast.style.top = "-100px"
                        if(result.data == true){
                            clear()
                            if(identity === "1"){  //患者登录
                                window.location.href = '<%=request.getContextPath()%>/patient/index.jsp'
                            }
                            else if(identity === "2"){  //医生登录
                                window.location.href = 'doctor/doctorIndex.jsp'
                            }else if(identity === "3"){  //管理员登录
                                console.log('glydl')
                                window.location.href = 'admin/adminIndex.jsp'
                            }
                        }
                    },1000)
                }
            )


        })
    }

    login()
</script>
</body>
</html>
