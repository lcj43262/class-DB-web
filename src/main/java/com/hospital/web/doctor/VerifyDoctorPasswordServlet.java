package com.hospital.web.doctor;

import com.hospital.service.AuthenticationService;
import org.apache.commons.codec.digest.DigestUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(value = {"/backend/checkPassword"})
public class VerifyDoctorPasswordServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String jobNumber = request.getParameter("jobNumber");
        String password = request.getParameter("password");
        String passwordHash = DigestUtils.md5Hex(password);
        Boolean result = new AuthenticationService().login(jobNumber,passwordHash,"2");
        PrintWriter writer = response.getWriter();
        writer.println(result);
    }
}
