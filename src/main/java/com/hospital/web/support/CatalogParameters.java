package com.hospital.web.support;

import com.hospital.model.query.DoctorCriteria;
import com.hospital.model.query.PageRequest;
import java.math.BigDecimal;
import java.sql.Date;
import javax.servlet.http.HttpServletRequest;

/** Converts the existing catalogue form fields into typed query parameters. */
public final class CatalogParameters {
    private CatalogParameters() { }

    public static DoctorCriteria doctorCriteria(HttpServletRequest request) {
        return new DoctorCriteria(request.getParameter("name"), request.getParameter("jobNumber"),
                integer(request, "departmentId", 0), integer(request, "professionalTitleId", 0),
                decimal(request, "minFee"), decimal(request, "maxFee"));
    }

    public static PageRequest page(HttpServletRequest request, int defaultSize, boolean customSize) {
        return new PageRequest(integer(request, "pageIndex", 1),
                customSize ? integer(request, "pageSize", defaultSize) : defaultSize);
    }

    public static Date appointmentDate(HttpServletRequest request) {
        String value = request.getParameter("date");
        return value == null || value.isEmpty() ? null : Date.valueOf(value);
    }

    private static int integer(HttpServletRequest request, String name, int defaultValue) {
        String value = request.getParameter(name);
        return value == null || value.isEmpty() ? defaultValue : Integer.parseInt(value);
    }

    private static BigDecimal decimal(HttpServletRequest request, String name) {
        String value = request.getParameter(name);
        return value == null || value.isEmpty() ? BigDecimal.valueOf(-1) : new BigDecimal(value);
    }

    public static void retainFilters(HttpServletRequest request) {
        for (String name : new String[]{"name", "departmentId", "minFee", "maxFee", "jobNumber", "date"}) {
            request.setAttribute("condition_" + name, request.getParameter(name));
        }
        request.setAttribute("condition_titleId", request.getParameter("professionalTitleId"));
    }
}
