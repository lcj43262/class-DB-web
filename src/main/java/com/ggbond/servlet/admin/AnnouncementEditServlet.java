package com.ggbond.servlet.admin;

import com.ggbond.function.Utility;
import com.ggbond.pojo.Announcement;
import com.ggbond.service.AnnouncementManageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;
import java.text.ParseException;

@WebServlet("/admin/announcementEdit")
@MultipartConfig
public class AnnouncementEditServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String sId = req.getParameter("id");
        String title = req.getParameter("title");
        String content = req.getParameter("content");
        String creator = req.getParameter("creator");
        String sCreateTime = req.getParameter("create_time");

        Integer id = new Integer(sId);

        //转换
        Timestamp createTime = null;
        try {
            //需要使用自定义类
            createTime = Utility.convertStringToTimestamp(sCreateTime); // 调用静态方法
        } catch (ParseException e) {
            e.printStackTrace();
            // 或者其他处理解析异常的逻辑
        }

        Announcement announcement = new Announcement();
        announcement.setAnnouncementId(id);
        announcement.setTitle(title);
        announcement.setContent(content);
        announcement.setCreator(creator);
        announcement.setCreation_time(createTime);

        AnnouncementManageService announcementManageService = new AnnouncementManageService();
        announcementManageService.editAnnouncement(announcement);

        resp.sendRedirect(req.getContextPath()+"/admin/announcementManagement");
    }
}
