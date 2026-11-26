package com.hospital.web.filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

//@WebFilter(value = "/*")
public class LoginFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {

    }

    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain filterChain) throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) servletRequest;
        HttpServletResponse response = (HttpServletResponse) servletResponse;

        System.out.println("*****************************************");
        System.out.println("url: "+request.getRequestURI());
        System.out.println("session: "+request.getSession().getAttribute("username"));

        if(request.getRequestURI().contains("login")||request.getRequestURI().contains("register")
                ||request.getRequestURI().contains("css")||request.getRequestURI().contains("js")
                ||request.getRequestURI().contains("captServlet")
        ){
            System.out.println("\n\n\n\n\n-------------------------------\n登录、注册页面，直接放行\n---------------\n\n\n\n\n");

            System.out.println("*****************************************");
            filterChain.doFilter(servletRequest, servletResponse);
            return;
        }

        HttpSession session = request.getSession();
        if(session.getAttribute("username")!=null){
            //登录过，放行
            System.out.println("\n\n\n\n\n-------------------------------\n登录过，放行\n---------------\n\n\n\n\n");

            System.out.println("*****************************************");
            filterChain.doFilter(servletRequest,servletResponse);
        }
        else{
            //未登录，跳转到登录界面
            System.out.println("\n\n\n\n\n-------------------------------\n未登录，拦截\n---------------\n\n\n\n\n");

            System.out.println("*****************************************");
            response.sendRedirect(request.getContextPath()+"/login.jsp");
        }
    }

    @Override
    public void destroy() {

    }
}
