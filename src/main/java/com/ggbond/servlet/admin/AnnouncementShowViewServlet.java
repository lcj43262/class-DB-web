package com.ggbond.servlet.admin;

import com.ggbond.pojo.Announcement;
import com.ggbond.service.AnnouncementManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/announcementShowView")
public class AnnouncementShowViewServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String sId = req.getParameter("id");

        Integer id = new Integer(sId);

        AnnouncementManageService announcementManageService = new AnnouncementManageService();
        Announcement announcement = announcementManageService.selectAnnouncementById(id);

        req.setAttribute("announcement", announcement);

        req.getRequestDispatcher("/admin/announcementShow.jsp").forward(req,resp);


    }
}
