package com.ggbond.servlet.backend;
import com.ggbond.pojo.DoctorSchedule;
import com.ggbond.service.DoctorScheduleService;
import com.github.pagehelper.PageInfo;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/backend/doctorScheduleListServlet")
public class DoctorScheduleListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //设置默认页的数据
        String strPageNUm = req.getParameter("pageNum");
        Integer pageNum = 1;
        Integer pageSize = 7;

        if (strPageNUm!=null&&!"".equals(strPageNUm)){
            pageNum = Integer.parseInt(strPageNUm);
        }
        DoctorScheduleService doctorScheduleService = new DoctorScheduleService();
        PageInfo<DoctorSchedule> pageInfo = doctorScheduleService.list(pageNum,pageSize);
        req.setAttribute("ScheduleList",pageInfo.getList());
        req.setAttribute("pageInfo",pageInfo);

//        req.getRequestDispatcher("/scheduleList.jsp").forward(req,resp);

        req.getRequestDispatcher("/doctor/scheduleList.jsp").forward(req,resp);

    }
}
