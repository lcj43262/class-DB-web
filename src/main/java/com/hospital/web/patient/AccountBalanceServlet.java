package com.hospital.web.patient;

import com.hospital.service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;

@WebServlet(value = {"/patient/recharge"})
public class AccountBalanceServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("患者充值/扣费post请求");
//        String idCardNumber = req.getParameter("idCardNumber");
        String idCardNumber = (String) request.getSession().getAttribute("username");
        BigDecimal amount = new BigDecimal(request.getParameter("amount"));

        System.out.println("充值/扣费金额："+amount);
        if(request.getParameter("deduction")==null){   //充值
            System.out.println("充值中...");
            new PatientService().recharge(idCardNumber,amount);
            request.setAttribute("accountSaved", true);
            request.getRequestDispatcher("/patient/showBackAccount").forward(request,response);
        }
        else{    //扣费
            System.out.println("扣费中...");
            boolean result = new PatientService().deduction(idCardNumber,amount);
            PrintWriter writer = response.getWriter();
            System.out.println("扣费结果："+result);
            writer.println(result);
        }

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("患者充值get请求");
    }
}
