package com.ggbond.servlet;

import com.ggbond.mapper.DoctorMapper;
import com.ggbond.mapper.PatientMapper;
import com.ggbond.utils.DBUtils;
import org.apache.ibatis.session.SqlSession;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/backend/checkUserExist")
public class CheckUserExist extends HttpServlet {

    //不存在则为真
    public boolean existsPatientNot(String userName){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        return patientMapper.selectPatientCountByIdCard(userName)==0 ?true: false;
    }

    public boolean existsDoctorNot(String userName){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        DoctorMapper Mapper = sqlSession.getMapper(DoctorMapper.class);
        return Mapper.selectDoctorCountByJobNumber(userName)==0 ?true: false;
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String identity = req.getParameter("identity");
        String jobNumber = req.getParameter("jobNumber");

        if(identity.equals("我是患者")){
            Boolean result = existsPatientNot(jobNumber);
            PrintWriter writer = resp.getWriter();
            writer.println(result);
        }else{
            Boolean result = existsDoctorNot(jobNumber);
            PrintWriter writer = resp.getWriter();
            writer.println(result);
        }
    }}
