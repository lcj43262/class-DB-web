package com.hospital.web.admin;

import com.hospital.service.AnnouncementManagementService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/announcementDelete")
public class AnnouncementDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String s_id = request.getParameter("id");
        Integer id = new Integer(s_id);
        AnnouncementManagementService announcementManageService = new AnnouncementManagementService();
        announcementManageService.deleteAnnouncement(id);
        request.getSession().setAttribute("configurationNotice", "公告已删除。");
        response.sendRedirect(request.getContextPath()+"/admin/announcementManagement");
    }
}
