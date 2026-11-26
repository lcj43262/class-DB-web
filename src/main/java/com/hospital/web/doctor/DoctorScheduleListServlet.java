package com.hospital.web.doctor;
import com.hospital.model.entity.DoctorSchedule;
import com.hospital.service.DoctorScheduleService;
import com.hospital.web.support.DoctorViewAttributes;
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
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        //设置默认页的数据
        String pageNumberValue = request.getParameter("pageNum");
        Integer pageNum = 1;
        Integer pageSize = 7;

        if (pageNumberValue!=null&&!"".equals(pageNumberValue)){
            pageNum = Integer.parseInt(pageNumberValue);
        }
        DoctorScheduleService doctorScheduleService = new DoctorScheduleService();
        PageInfo<DoctorSchedule> pageInfo = doctorScheduleService.list(pageNum,pageSize);
        request.setAttribute("ScheduleList",pageInfo.getList());
        request.setAttribute("pageInfo",pageInfo);
        DoctorViewAttributes.schedules(request);

//        req.getRequestDispatcher("/scheduleList.jsp").forward(req,resp);

        request.getRequestDispatcher("/doctor/scheduleList.jsp").forward(request,response);

    }
}
