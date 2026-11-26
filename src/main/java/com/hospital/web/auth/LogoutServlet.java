package com.hospital.web.auth;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false); // 获取当前会话，如果会话不存在则不创建新会话

        if (session != null) {
            session.invalidate(); // 使当前会话失效
        }

        response.sendRedirect(request.getContextPath() + "/index.jsp"); // 重定向到网站的根路径或其他适当的页面
    }
}

