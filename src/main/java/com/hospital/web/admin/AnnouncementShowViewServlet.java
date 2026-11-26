package com.hospital.web.admin;

import com.hospital.model.entity.Announcement;
import com.hospital.service.AnnouncementManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/announcementShowView")
public class AnnouncementShowViewServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idValue = request.getParameter("id");

        Integer id = new Integer(idValue);

        AnnouncementManagementService announcementManageService = new AnnouncementManagementService();
        Announcement announcement = announcementManageService.selectAnnouncementById(id);

        request.setAttribute("announcement", announcement);

        String view = "1".equals(request.getSession().getAttribute("identity"))
                ? "/patient/announcementShow.jsp" : "/admin/announcementShow.jsp";
        request.getRequestDispatcher(view).forward(request,response);


    }
}
