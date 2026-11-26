package com.hospital.web.patient;

import com.hospital.model.query.DoctorCriteria;
import com.hospital.model.query.PageRequest;
import com.hospital.model.view.PageResult;
import com.hospital.model.view.ScheduleSummary;
import com.hospital.service.CatalogService;
import com.hospital.service.DepartmentService;
import com.hospital.service.ProfessionalTitleService;
import com.hospital.web.support.CatalogParameters;
import com.hospital.web.support.PageAttributes;
import java.io.IOException;
import java.sql.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/patient/getDoctorSchedules")
public class ScheduleSearchServlet extends HttpServlet {
    private final CatalogService catalog = new CatalogService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        DoctorCriteria criteria;
        PageRequest page;
        Date date;
        try {
            criteria = CatalogParameters.doctorCriteria(request);
            page = CatalogParameters.page(request, 5, true);
            date = CatalogParameters.appointmentDate(request);
        } catch (IllegalArgumentException | ArithmeticException invalidInput) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid search parameters.");
            return;
        }
        PageResult<ScheduleSummary> result = catalog.findSchedules(criteria, date, page);
        PageAttributes.apply(request, "doctorScheduleList", result);
        request.setAttribute("totalScheduleCount", result.getTotalCount());
        request.setAttribute("scheduleDepartments", new DepartmentService().selectAll());
        request.setAttribute("scheduleTitles", new ProfessionalTitleService().selectAll());
        CatalogParameters.retainFilters(request);
        request.getRequestDispatcher("/patient/appointmentDoctor.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) { }
}
