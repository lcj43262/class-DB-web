package com.hospital.web.admin;

import com.hospital.support.TimestampParser;
import com.hospital.model.entity.Announcement;
import com.hospital.service.AnnouncementManagementService;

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
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String idValue = request.getParameter("id");
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String creator = request.getParameter("creator");
        String creationTimeValue = request.getParameter("create_time");

        Integer id = new Integer(idValue);

        //转换
        Timestamp createTime = null;
        try {
            //需要使用自定义类
            createTime = TimestampParser.convertStringToTimestamp(creationTimeValue); // 调用静态方法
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

        AnnouncementManagementService announcementManageService = new AnnouncementManagementService();
        announcementManageService.editAnnouncement(announcement);
        request.getSession().setAttribute("configurationNotice", "公告已保存。");

        response.sendRedirect(request.getContextPath()+"/admin/announcementManagement");
    }
}
