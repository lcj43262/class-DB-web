package com.ggbond.servlet.admin;

import com.ggbond.pojo.Announcement;
import com.ggbond.service.AnnouncementManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/announcementManagement")
public class AnnouncementManagementServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        List<Announcement> announcementList = new AnnouncementManageService().selectAll();
        req.setAttribute("announcementList", announcementList);


        String identity = req.getParameter("identity");
        if(identity==null)
            req.getRequestDispatcher("/admin/announcementManage.jsp").forward(req,resp);
        else
            req.getRequestDispatcher("/patient/announcementManage.jsp").forward(req,resp);



    }
}
