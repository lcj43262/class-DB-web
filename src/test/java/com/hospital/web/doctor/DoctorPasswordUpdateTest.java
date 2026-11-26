package com.hospital.web.doctor;

import com.hospital.persistence.SqlSessions;
import com.hospital.service.DoctorService;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.junit.Test;
import static org.junit.Assert.*;
import static org.junit.Assume.assumeTrue;

public class DoctorPasswordUpdateTest {
    private Map<String, Object> reject(String oldPassword, String newPassword, String confirmation) throws Exception {
        Map<String, Object> attributes = new HashMap<>();
        Map<String, String> parameters = new HashMap<>();
        parameters.put("oldPassword", oldPassword);
        parameters.put("newPassword", newPassword);
        parameters.put("newPassword2", confirmation);
        HttpSession session = (HttpSession) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[]{HttpSession.class}, (proxy, method, args) ->
                        method.getName().equals("getAttribute") ? "10001" : null);
        RequestDispatcher dispatcher = new RequestDispatcher() {
            public void forward(ServletRequest request, ServletResponse response) { attributes.put("forwarded", true); }
            public void include(ServletRequest request, ServletResponse response) { }
        };
        HttpServletRequest request = (HttpServletRequest) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[]{HttpServletRequest.class}, (proxy, method, args) -> {
                    switch (method.getName()) {
                        case "getParameter": return parameters.get(args[0]);
                        case "getSession": return session;
                        case "setAttribute": attributes.put((String) args[0], args[1]); return null;
                        case "getRequestDispatcher":
                            assertEquals("/backend/GetCurrentDoctorPwdServlet", args[0]); return dispatcher;
                        default: return null;
                    }
                });
        HttpServletResponse response = (HttpServletResponse) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[]{HttpServletResponse.class}, (proxy, method, args) -> null);
        new UpdateDoctorPasswordServlet().doPost(request, response);
        assertEquals(true, attributes.get("forwarded"));
        assertNotNull(attributes.get("doctorAccountError"));
        assertNull(attributes.get("doctorPasswordSaved"));
        return attributes;
    }

    @Test
    public void missingCurrentPasswordCannotUpdateACredential() throws Exception {
        reject("", "Unsubmitted123!", "Unsubmitted123!");
    }

    @Test
    public void mismatchedNewPasswordsCannotUpdateACredential() throws Exception {
        reject("provided", "Unsubmitted123!", "different");
    }

    @Test
    public void incorrectCurrentPasswordLeavesDemoCredentialUnchanged() throws Exception {
        assumeTrue(Boolean.getBoolean("hospital.integration"));
        try {
            String before = new DoctorService().getDoctorByJobNumber("10001").getPassword();
            reject("incorrect-current-password", "Unsubmitted123!", "Unsubmitted123!");
            assertEquals(before, new DoctorService().getDoctorByJobNumber("10001").getPassword());
        } finally {
            SqlSessions.closeAll();
        }
    }
}
