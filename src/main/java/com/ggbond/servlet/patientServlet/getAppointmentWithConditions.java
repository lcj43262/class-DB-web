package com.ggbond.servlet.patientServlet;

import com.ggbond.pojo.multiPojo.MultiAppointment;
import com.ggbond.service.DoctorScheduleService;
import com.ggbond.service.DoctorService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;

@WebServlet(value = {"/patient/getDoctorSchedules"})
public class getAppointmentWithConditions extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("患者获取医生排班表get");
        //姓名参数
        String name = req.getParameter("name");

        //科室/职称参数
        String departmentIdStr = req.getParameter("departmentId");
        String professionalTitleIdStr = req.getParameter("professionalTitleId");
        Integer departmentId = 0;
        Integer professionalTitleId = 0;
        if(departmentIdStr!=null){
            departmentId = Integer.parseInt(departmentIdStr);
        }
        if(professionalTitleIdStr!=null){
            professionalTitleId = Integer.parseInt(professionalTitleIdStr);
        }

        //挂号费参数
        String minFeeStr = req.getParameter("minFee");
        String maxFeeStr = req.getParameter("maxFee");
        BigDecimal minFee = new BigDecimal("-1");
        BigDecimal maxFee = new BigDecimal("-1");
        if(minFeeStr!=null&&!minFeeStr.equals("")){
            minFee = new BigDecimal(minFeeStr);
        }
        if(maxFeeStr!=null&&!maxFeeStr.equals("")){
            maxFee = new BigDecimal(maxFeeStr);
        }

        //日期参数
        String dateStr = req.getParameter("date");
        Date date = null;
        if(dateStr!=null&&!dateStr.equals("")){
            try {
                date = new Date(new SimpleDateFormat("yyyy-MM-dd").parse(dateStr).getTime());
            } catch (ParseException e) {
                System.out.println("患者获取医生排班表get：日期生成错误");
            }
        }

        //分页参数
        Integer pageIndex = 1;
        Integer pageSize = 5;
        String pageIndexStr = req.getParameter("pageIndex");
        String pageSizeStr = req.getParameter("pageSize");
        if(pageIndexStr!=null&&!pageIndexStr.equals("")){
            pageIndex = Integer.parseInt(pageIndexStr);
        }
        if(pageSizeStr!=null&&!pageSizeStr.equals("")){
            pageSize = Integer.parseInt(pageSizeStr);
        }
        System.out.println("****************date1:"+date);
       List<MultiAppointment> list = new DoctorScheduleService().getAppointmentWithConditions(name,departmentId,professionalTitleId,minFee,maxFee,date,pageIndex,pageSize);

        //总记录数
        System.out.println("****************date2:"+date);
        int totalNum = new DoctorScheduleService().getCountWithConditions(name,departmentId,professionalTitleId,minFee,maxFee,date);

        System.out.println("\n\n\n----------------------");
        System.out.println("总记录数："+totalNum);
        //此次查询页面数
        int pageNum = totalNum/pageSize;
        if(totalNum%pageSize>0){
            pageNum+=1;
        }

        System.out.println("页面数："+pageNum);

        //页码数组，用于给JSP循环渲染
        Integer []pageNumArr = new Integer[pageNum];
        for (int i = 0;i<pageNum;i++) {
            pageNumArr[i] = i+1;
        }
        //存值转发到患者
        req.setAttribute("doctorScheduleList", list);
        req.setAttribute("pageNum",pageNum);         //页面总数
        req.setAttribute("pageIndex",pageIndex);  //当前展示的第几页页
        req.setAttribute("pageNumArr",pageNumArr);   //页码数组，用于给JSP循环渲染
        //存储查询条件

//        System.out.println("\n\n\ntitleId是：：："+professionalTitleIdStr);
        req.setAttribute("condition_name", name);
        req.setAttribute("condition_departmentId", departmentIdStr);
        req.setAttribute("condition_titleId", professionalTitleIdStr);
        req.setAttribute("condition_minFee", minFeeStr);
        req.setAttribute("condition_maxFee", maxFeeStr);
        req.setAttribute("condition_date", dateStr);

        req.getRequestDispatcher("/patient/appointmentDoctor.jsp").forward(req,resp);



    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("患者获取医生排班表post");

    }
}
