<%--
  Created by IntelliJ IDEA.
  User: WXZ
  Date: 2024/7/16
  Time: 17:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
    <div class="panel-head"><strong><span class="icon-key"></span> 我的账户</strong></div>
    <div class="body-content">
        <form method="post" class="form-x" action="recharge">

            <div class="form-group">
                <div class="label">
                    <label for="sitename">姓名：</label>
                </div>
                <div class="field">
                    <input type="text" class="input w50"  size="50" value="${patientBack.name}" readonly/>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label for="sitename">身份证号：</label>
                </div>
                <div class="field">
                    <input type="text" name="idCardNumber" class="input w50" value="${patientBack.idCardNumber}" size="50" readonly/>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label for="sitename">账户余额：</label>
                </div>
                <div class="field">
                    <input type="text"  class="input w50" value="${patientBack.balance}" size="50" readonly/>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <input type="checkbox" class="in-checked" onchange="checkedChange(this)" style="margin-top: 0px">
                    <label for="sitename">我要充值：</label>
                </div>
                <div class="field">
                    <input type="text" name="amount" class="input w50 in-amount" placeholder="请输入充值金额" size="50" readonly/>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label></label>
                </div>
                <div class="field">
                    <button class="button bg-main" type="submit" style="width: 90px;margin-left: 65px"> 充值</button>
                </div>
            </div>

        </form>
    </div>
</div>

<!-- 充值结果提示框 -->
<div class="toast toast_fail" style="width: 280px;"></div>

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
        },1000)

    }


    // 点击需要充值的复选框,金额输入框的状态变化（只读模式+清空内容）
    function checkedChange(e){
        console.log('勾选我要充值')
        const amount = document.querySelector('.in-amount')
        if(e.checked===true){
            amount.readOnly= false
            amount.placeholder = '请输入充值金额'
        }
        else{
            amount.readOnly= true
            amount.placeholder = ''
        }
    }


    //点击充值
    const form = document.querySelector('.form-x')
    form.addEventListener('submit', function (e){
        e.preventDefault()
        const amount = document.querySelector('.in-amount')
        const regex = /^[0-9]+(\.[0-9]+)?$/;


        if(amount.value===''){
            showToast(false, "请输入充值金额！")
        }
        else if(regex.test(amount.value)){    //正则表达式检测：必须输入整数或小数
            // console.log('---------------------'+parseInt(amount.value.split('.'))[1])
            // console.log('---------------------'+parseInt(amount.value.split('.')[1].substr(2)
            if(Number(amount.value)==0){
                showToast(false,"无法充值0元！")
            }
            else if(Number(amount.value)>5000){
                showToast(false,"单笔充值金额不能超过5000元！")
            }
            else if(amount.value.split('.')[1]!=null&&parseInt(amount.value.split('.')[1].substr(2))>0){
                showToast(false,"金额只支持精确到分！")
            }
            else{
                showToast(true,"充值成功！！")
                setTimeout(function (){
                    //发送请求
                    form.submit()
                },1000)
            }

        }
        else{
            showToast(false,"请输入正确的金额！")
        }

    })

</script>
</body>
</html>
