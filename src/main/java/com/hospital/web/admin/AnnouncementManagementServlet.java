package com.hospital.web.admin;

import com.hospital.model.entity.Announcement;
import com.hospital.service.AnnouncementManagementService;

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
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Announcement> announcementList = new AnnouncementManagementService().selectAll();
        request.setAttribute("announcementList", announcementList);
        if (request.getParameter("identity") == null) {
            com.hospital.web.support.AdminConfigurationViews.notice(request);
        }


        String identity = request.getParameter("identity");
        if(identity==null)
            request.getRequestDispatcher("/admin/announcementManage.jsp").forward(request,response);
        else
            request.getRequestDispatcher("/patient/announcementManage.jsp").forward(request,response);



    }
}
