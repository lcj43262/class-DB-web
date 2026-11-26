package com.hospital.web.auth;

import com.hospital.persistence.mapper.DoctorMapper;
import com.hospital.persistence.mapper.PatientMapper;
import com.hospital.persistence.SqlSessions;
import org.apache.ibatis.session.SqlSession;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/backend/checkUserExist")
public class AccountAvailabilityServlet extends HttpServlet {

    //不存在则为真
    public boolean existsPatientNot(String userName){
        SqlSession session = SqlSessions.current().open();
        PatientMapper patientMapper = session.getMapper(PatientMapper.class);
        return patientMapper.selectPatientCountByIdCard(userName)==0 ?true: false;
    }

    public boolean existsDoctorNot(String userName){
        SqlSession session = SqlSessions.current().open();
        DoctorMapper Mapper = session.getMapper(DoctorMapper.class);
        return Mapper.selectDoctorCountByJobNumber(userName)==0 ?true: false;
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String identity = request.getParameter("identity");
        String jobNumber = request.getParameter("jobNumber");

        if(identity.equals("我是患者")){
            Boolean result = existsPatientNot(jobNumber);
            PrintWriter writer = response.getWriter();
            writer.println(result);
        }else{
            Boolean result = existsDoctorNot(jobNumber);
            PrintWriter writer = response.getWriter();
            writer.println(result);
        }
    }}
