package com.hospital.web.filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/** Patient account pages require the current session to belong to a patient. */
@WebFilter(urlPatterns = {
        "/patient/index.jsp", "/patient/getConsultationList", "/patient/consultationList.jsp",
        "/patient/showBackAccount", "/patient/account.jsp", "/patient/recharge",
        "/patient/showBackPatient", "/patient/modifyPatient.jsp", "/patient/modifyPatient",
        "/patient/checkPassword", "/patient/makeAppointment"
})
public class PatientAccessFilter implements Filter {
    public void init(FilterConfig config) { }

    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpSession session = httpRequest.getSession(false);
        Object username = session == null ? null : session.getAttribute("username");
        if (session == null || !"1".equals(session.getAttribute("identity"))
                || !(username instanceof String) || ((String) username).trim().isEmpty()) {
            ((HttpServletResponse) response).sendRedirect(httpRequest.getContextPath() + "/login.jsp?requiredRole=patient");
            return;
        }
        chain.doFilter(request, response);
    }

    public void destroy() { }
}
