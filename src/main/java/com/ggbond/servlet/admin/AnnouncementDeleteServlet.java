package com.ggbond.servlet.admin;

import com.ggbond.service.AnnouncementManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/announcementDelete")
public class AnnouncementDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String s_id = req.getParameter("id");
        Integer id = new Integer(s_id);
        AnnouncementManageService announcementManageService = new AnnouncementManageService();
        announcementManageService.deleteAnnouncement(id);
        resp.sendRedirect(req.getContextPath()+"/admin/announcementManagement");
    }
}
