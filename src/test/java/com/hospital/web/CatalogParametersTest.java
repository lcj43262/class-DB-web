package com.hospital.web;

import com.hospital.model.query.DoctorCriteria;
import com.hospital.web.support.CatalogParameters;
import java.lang.reflect.Proxy;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import org.junit.Test;
import static org.junit.Assert.*;

public class CatalogParametersTest {
    private HttpServletRequest request(Map<String, String> parameters) {
        return (HttpServletRequest) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[]{HttpServletRequest.class}, (proxy, method, arguments) -> {
                    if (method.getName().equals("getParameter")) { return parameters.get(arguments[0]); }
                    throw new UnsupportedOperationException(method.getName());
                });
    }

    @Test
    public void emptyFormPreservesUnspecifiedFilterSentinels() {
        Map<String, String> form = new HashMap<>();
        form.put("departmentId", "");
        DoctorCriteria criteria = CatalogParameters.doctorCriteria(request(form));
        assertEquals(0, criteria.getDepartmentId());
        assertEquals(BigDecimal.valueOf(-1), criteria.getMinimumFee());
        assertNull(CatalogParameters.appointmentDate(request(form)));
        assertEquals(1, CatalogParameters.page(request(form), 5, false).getPageNumber());
    }

    @Test
    public void existingFormNamesMapToTypedCriteria() {
        Map<String, String> form = new HashMap<>();
        form.put("name", "doctor");
        form.put("professionalTitleId", "2");
        form.put("minFee", "20.50");
        form.put("pageIndex", "2");
        form.put("pageSize", "7");
        DoctorCriteria criteria = CatalogParameters.doctorCriteria(request(form));
        assertEquals("doctor", criteria.getDoctorName());
        assertEquals(2, criteria.getProfessionalTitleId());
        assertEquals(new BigDecimal("20.50"), criteria.getMinimumFee());
        assertEquals(7, CatalogParameters.page(request(form), 5, true).getOffset());
        assertEquals(5, CatalogParameters.page(request(form), 5, false).getPageSize());
    }

    @Test(expected = IllegalArgumentException.class)
    public void invalidFeeIsRejectedBeforeQueryingTheDatabase() {
        Map<String, String> form = new HashMap<>();
        form.put("minFee", "invalid");
        CatalogParameters.doctorCriteria(request(form));
    }
}
