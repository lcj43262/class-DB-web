package com.ggbond.servlet;

import com.ggbond.service.LoginService;
//import com.sun.javaws.IconUtil;
import org.apache.commons.codec.digest.DigestUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
// *********************************************************************************
// 登录处理,可实现三种身份登录
// identity代表身份，字符串"1"、"2"、"3" 分别代表患者、医生、管理员
// *********************************************************************************
@WebServlet(value = {"/login"})
public class Login extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=utf-8");

        String username = req.getParameter("username");


        String rawPassword = req.getParameter("password");
        String password = rawPassword == null ? "" : DigestUtils.md5Hex(rawPassword);


        String identity = req.getParameter("identity");
        String code = req.getParameter("code");
        System.out.println("登录信息：["+username+"-"+password+"-"+identity+"-"+code+"]");


        PrintWriter printWriter = resp.getWriter();



        //校验非空输入
        if(username == null || username.isEmpty() || rawPassword == null || rawPassword.isEmpty()
                || code == null || code.isEmpty() || !java.util.Arrays.asList("1", "2", "3").contains(identity)){
            printWriter.println("输入不能为空！");
            return;
        }

        //校验验证码
        HttpSession session = req.getSession();
        String sessionCode = (String) session.getAttribute("valcode");
        if(sessionCode == null || !sessionCode.equals(code)){
            printWriter.println("验证码有误！");
            return;
        }

        //查询数据库校验密码
        LoginService loginService = new LoginService();


        boolean loginFlag = loginService.login(username,password,identity);
        System.out.println("查询结果是："+loginFlag);


        if(loginFlag){   //登陆成功
            String name = loginService.getNameByUsername(identity,username);
            String avatar =  loginService.getAvatarByUsername(identity,username);
            session.setAttribute("identity", identity);
            session.setAttribute("username", username);
            session.setAttribute("name", name);
            session.setAttribute("avatar",avatar);
            System.out.println("4");
            //响应登录结果
            printWriter.println(true);
        }
        else{//登录失败
            printWriter.println("用户名或密码不正确！");
        }

    }
}
