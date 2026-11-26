package com.ggbond.servlet.patientServlet;

import com.ggbond.service.LoginService;
import org.apache.commons.codec.digest.DigestUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(value = {"/patient/checkPassword"})
public class checkPassword extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idCardNumber = req.getParameter("idCardNumber");
        String password = req.getParameter("password");
        String password_H5 = DigestUtils.md5Hex(password);
        Boolean result = new LoginService().login(idCardNumber,password_H5,"1");
        PrintWriter writer = resp.getWriter();
        writer.println(result);
    }
}
