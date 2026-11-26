package com.hospital.web.catalog;

import com.hospital.model.entity.Doctor;
import com.hospital.model.entity.Department;
import com.hospital.model.entity.ProfessionalTitle;
import com.hospital.model.query.DoctorCriteria;
import com.hospital.model.query.PageRequest;
import com.hospital.model.view.PageResult;
import com.hospital.service.CatalogService;
import com.hospital.service.DepartmentService;
import com.hospital.service.ProfessionalTitleService;
import com.hospital.web.support.CatalogParameters;
import com.hospital.web.support.PageAttributes;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/patient/getDoctors")
public class DoctorSearchServlet extends HttpServlet {
    private final CatalogService catalog = new CatalogService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        DoctorCriteria criteria;
        PageRequest page;
        try {
            criteria = CatalogParameters.doctorCriteria(request);
            page = CatalogParameters.page(request, 5, false);
        } catch (IllegalArgumentException | ArithmeticException invalidInput) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid search parameters.");
            return;
        }
        PageResult<Doctor> result = catalog.findDoctors(criteria, page);
        PageAttributes.apply(request, "doctorList", result);
        CatalogParameters.retainFilters(request);
        request.setAttribute("totalDoctorCount", result.getTotalCount());
        prepareDirectoryOptions(request);

        String role = (String) request.getSession().getAttribute("identity");
        if ("1".equals(role)) {
            request.getRequestDispatcher("/patient/doctorList.jsp").forward(request, response);
        } else if ("3".equals(role)) {
            request.getRequestDispatcher("/admin/doctorList.jsp").forward(request, response);
        } else if (role == null) {
            request.getRequestDispatcher("/doctorList.jsp").forward(request, response);
        }
    }

    private void prepareDirectoryOptions(HttpServletRequest request) throws IOException {
        List<Department> departments = new DepartmentService().selectAll();
        List<ProfessionalTitle> titles = new ProfessionalTitleService().selectAll();
        Map<Integer, String> departmentNames = new HashMap<>();
        Map<Integer, String> titleNames = new HashMap<>();
        for (Department department : departments) {
            departmentNames.put(department.getDepartmentId(), department.getDepartmentName());
        }
        for (ProfessionalTitle title : titles) {
            titleNames.put(title.getId(), title.getTitleName());
        }
        request.setAttribute("directoryDepartments", departments);
        request.setAttribute("directoryTitles", titles);
        request.setAttribute("directoryDepartmentNames", departmentNames);
        request.setAttribute("directoryTitleNames", titleNames);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
