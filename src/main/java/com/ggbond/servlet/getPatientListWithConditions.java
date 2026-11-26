package com.ggbond.servlet;

import com.ggbond.pojo.Doctor;
import com.ggbond.pojo.Patient;
import com.ggbond.service.DoctorService;
import com.ggbond.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
@WebServlet(value = "/admin/getPatients")
public class getPatientListWithConditions extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        req.setCharacterEncoding("UTF-8");
        System.out.println("------  查询患者请求  ---------");
         List<Patient> patientList= new PatientService().selectAll();
        System.out.println("\n----*  查询结果： *-----\n");
      /*  //获取参数
        String name = req.getParameter("name");
        String jobNumber = req.getParameter("jobNumber");
        Integer pageSize = 5;     //分页的两个参数先拿假的

        String pageIndexStr = req.getParameter("pageIndex");
        if(pageIndexStr==null){
            pageIndexStr = "1";
        }

        System.out.println("页码："+pageIndexStr);

        String departmentIdStr = req.getParameter("departmentId");
        String professionalTitleIdStr = req.getParameter("professionalTitleIdStr");
        Integer departmentId = departmentIdStr==null?0:Integer.parseInt(departmentIdStr);
        Integer professionalTitleId = professionalTitleIdStr==null?0:Integer.parseInt(professionalTitleIdStr);

        String minFee = req.getParameter("minFee");
        String maxFee = req.getParameter("maxFee");
        if(minFee==null||minFee.equals("")){  //未输入金额，取-1
            minFee = "-1";
        }
        if(maxFee==null||maxFee.equals("")){
            maxFee = "-1";
        }


        //根据条件查询医生信息并分页
        List<Doctor> doctorList = new DoctorService().getDoctorListWithConditions(
                name,
                departmentId,
                professionalTitleId,
                new BigDecimal(minFee),
                new BigDecimal(maxFee),
                jobNumber,
                Integer.parseInt(pageIndexStr),
                pageSize
        );
*/
        System.out.println("\n----*  查询结果： *-----\n");
        for (Patient patient:patientList)
        {System.out.println(patient);}
        req.setAttribute("patientList",patientList);   //查询结果放入request作用域

    /*    //总记录数
        int totalNum = new DoctorService().getCountWithConditions(
                name,
                departmentId,
                professionalTitleId,
                new BigDecimal(minFee),
                new BigDecimal(maxFee),
                jobNumber);

        //此次查询页面数
        int pageNum = totalNum/pageSize;
        if(totalNum%pageSize>0){
            pageNum+=1;
        }

        //页码数组，用于给JSP循环渲染
        Integer []pageNumArr = new Integer[pageNum];
        for (int i = 0;i<pageNum;i++) {
            pageNumArr[i] = i+1;
        }

        req.setAttribute("pageNum",pageNum);
        req.setAttribute("pageIndex",pageIndexStr);
        req.setAttribute("pageNumArr",pageNumArr);
*/
        //转发到页面
        String identity = (String) req.getSession().getAttribute("identity");
        System.out.println("查询的身份："+identity);
        if(identity.equals("1"))  //转发到患者
            req.getRequestDispatcher("/patient/doctorList.jsp").forward(req,resp);
        else if(identity.equals("3")) //转发到管理员
            req.getRequestDispatcher("/admin/patientList.jsp").forward(req,resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req,resp);
    }
}
