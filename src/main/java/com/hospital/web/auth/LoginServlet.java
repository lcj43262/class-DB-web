package com.hospital.web.auth;

import com.hospital.service.AuthenticationService;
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
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=utf-8");

        String username = request.getParameter("username");


        String rawPassword = request.getParameter("password");
        String passwordHash = rawPassword == null ? "" : DigestUtils.md5Hex(rawPassword);


        String roleCode = request.getParameter("identity");
        String captchaValue = request.getParameter("code");
        System.out.println("登录信息：["+username+"-"+passwordHash+"-"+roleCode+"-"+captchaValue+"]");


        PrintWriter writer = response.getWriter();



        //校验非空输入
        if(username == null || username.isEmpty() || rawPassword == null || rawPassword.isEmpty()
                || captchaValue == null || captchaValue.isEmpty() || !java.util.Arrays.asList("1", "2", "3").contains(roleCode)){
            writer.println("输入不能为空！");
            return;
        }

        //校验验证码
        HttpSession session = request.getSession();
        String expectedCaptcha = (String) session.getAttribute("valcode");
        if(expectedCaptcha == null || !expectedCaptcha.equals(captchaValue)){
            writer.println("验证码有误！");
            return;
        }

        //查询数据库校验密码
        AuthenticationService authenticationService = new AuthenticationService();


        boolean authenticated = authenticationService.login(username,passwordHash,roleCode);
        System.out.println("查询结果是："+authenticated);


        if(authenticated){   //登陆成功
            String name = authenticationService.getNameByUsername(roleCode,username);
            String avatar =  authenticationService.getAvatarByUsername(roleCode,username);
            session.setAttribute("identity", roleCode);
            session.setAttribute("username", username);
            session.setAttribute("name", name);
            session.setAttribute("avatar",avatar);
            System.out.println("4");
            //响应登录结果
            writer.println(true);
        }
        else{//登录失败
            writer.println("用户名或密码不正确！");
        }

    }
}
