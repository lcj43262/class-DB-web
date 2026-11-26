package com.ggbond.servlet.admin;

import com.ggbond.pojo.Announcement;
import com.ggbond.service.AnnouncementManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/announcementEditView")
public class AnnouncementEditViewServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        req.setAttribute("id", id);
        Integer _id = new Integer(id);
        AnnouncementManageService announcementManageService = new AnnouncementManageService();
        Announcement announcement = announcementManageService.selectAnnouncementById(_id);
        req.setAttribute("announcement", announcement);
        req.getRequestDispatcher("/admin/announcementEdit.jsp").forward(req,resp);

    }
}