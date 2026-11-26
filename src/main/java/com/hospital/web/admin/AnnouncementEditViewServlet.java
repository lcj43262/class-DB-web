package com.hospital.web.admin;

import com.hospital.model.entity.Announcement;
import com.hospital.service.AnnouncementManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/announcementEditView")
public class AnnouncementEditViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        request.setAttribute("id", id);
        Integer _id = new Integer(id);
        AnnouncementManagementService announcementManageService = new AnnouncementManagementService();
        Announcement announcement = announcementManageService.selectAnnouncementById(_id);
        request.setAttribute("announcement", announcement);
        request.getRequestDispatcher("/admin/announcementEdit.jsp").forward(request,response);

    }
}