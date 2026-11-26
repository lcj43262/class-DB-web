package com.hospital.web.patient;

import com.hospital.persistence.SqlSessions;
import com.hospital.model.view.ConsultationSummary;
import com.hospital.web.filter.PatientAccessFilter;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.FilterChain;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.junit.Test;
import static org.junit.Assert.*;
import static org.junit.Assume.assumeTrue;

public class PatientAccessTest {
    private final Map<String, Object> result = new HashMap<>();

    private HttpServletRequest request(String role, String username) {
        HttpSession session = role == null ? null : (HttpSession) Proxy.newProxyInstance(
                getClass().getClassLoader(), new Class<?>[]{HttpSession.class}, (proxy, method, args) -> {
                    if (!method.getName().equals("getAttribute")) return null;
                    return args[0].equals("identity") ? role : username;
                });
        return (HttpServletRequest) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[]{HttpServletRequest.class}, (proxy, method, args) -> {
                    if (method.getName().equals("getSession")) {
                        assertArrayEquals(new Object[]{false}, args);
                        return session;
                    }
                    if (method.getName().equals("getContextPath")) return "/ggbond";
                    if (method.getName().equals("getParameter")) return null;
                    if (method.getName().equals("setAttribute")) {
                        result.put((String) args[0], args[1]);
                        return null;
                    }
                    if (method.getName().equals("getRequestDispatcher")) {
                        assertEquals("/patient/consultationList.jsp", args[0]);
                        return new RequestDispatcher() {
                            public void forward(ServletRequest request, ServletResponse response) { result.put("forwarded", true); }
                            public void include(ServletRequest request, ServletResponse response) { }
                        };
                    }
                    throw new AssertionError("Unexpected request operation: " + method.getName());
                });
    }

    private HttpServletResponse response() {
        return (HttpServletResponse) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[]{HttpServletResponse.class}, (proxy, method, args) -> {
                    if (method.getName().equals("sendRedirect")) result.put("redirect", args[0]);
                    else throw new AssertionError("Unexpected response operation: " + method.getName());
                    return null;
                });
    }

    @Test
    public void missingExpiredOrOtherRoleSessionsCannotEnterPatientAccountPages() throws Exception {
        String[][] sessions = {{null, null}, {"3", "admin"}, {"2", "10001"}, {"1", ""}};
        for (String[] session : sessions) {
            result.clear();
            FilterChain chain = (request, response) -> fail("Unauthorized request reached the patient controller");
            new PatientAccessFilter().doFilter(request(session[0], session[1]), response(), chain);
            assertEquals("/ggbond/login.jsp?requiredRole=patient", result.get("redirect"));
        }
    }

    @Test
    public void patientSessionCanContinueToItsController() throws Exception {
        new PatientAccessFilter().doFilter(request("1", "110101199001011234"), response(),
                (request, response) -> result.put("continued", true));
        assertEquals(true, result.get("continued"));
        assertNull(result.get("redirect"));
    }

    @Test
    public void historyRejectsMissingOrOtherRoleSessionsBeforeQueryingPatient() throws Exception {
        for (String[] session : new String[][]{{null, null}, {"3", "admin"}, {"2", "10001"}}) {
            result.clear();
            new ConsultationHistoryServlet().doGet(request(session[0], session[1]), response());
            assertEquals("/ggbond/login.jsp?requiredRole=patient", result.get("redirect"));
        }
    }

    @Test
    public void removedPatientAccountRedirectsInsteadOfDereferencingNull() throws Exception {
        assumeTrue(Boolean.getBoolean("hospital.integration"));
        try {
            new ConsultationHistoryServlet().doGet(request("1", "missing-patient-for-session-test"), response());
            assertEquals("/ggbond/login.jsp?requiredRole=patient", result.get("redirect"));
        } finally {
            SqlSessions.closeAll();
        }
    }

    @Test
    @SuppressWarnings("unchecked")
    public void validPatientSessionLoadsItsConsultationHistory() throws Exception {
        assumeTrue(Boolean.getBoolean("hospital.integration"));
        try {
            new ConsultationHistoryServlet().doGet(request("1", "110101199001011234"), response());
            assertEquals(true, result.get("forwarded"));
            assertNull(result.get("redirect"));
            List<ConsultationSummary> history = (List<ConsultationSummary>) result.get("consultationList");
            assertFalse(history.isEmpty());
            assertNotNull(history.get(0).getDoctorName());
            assertNotNull(history.get(0).getConsultedAt());
        } finally {
            SqlSessions.closeAll();
        }
    }
}
