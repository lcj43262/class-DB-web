package com.hospital.web.support;

import com.hospital.model.entity.Department;
import com.hospital.model.entity.ProfessionalTitle;
import com.hospital.service.DepartmentService;
import com.hospital.service.ProfessionalTitleService;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

/** Shared view data for administrator personnel lists and forms. */
public final class AdminPeopleViews {
    private AdminPeopleViews() { }

    public static boolean matches(String query, String... values) {
        String needle = query == null ? "" : query.trim().toLowerCase(Locale.ROOT);
        for (String value : values) {
            if (value != null && value.toLowerCase(Locale.ROOT).contains(needle)) return true;
        }
        return needle.isEmpty();
    }

    public static void doctorOptions(HttpServletRequest request) throws IOException {
        List<Department> departments = new DepartmentService().selectAll();
        List<ProfessionalTitle> titles = new ProfessionalTitleService().selectAll();
        Map<Integer, String> departmentNames = new HashMap<>();
        Map<Integer, String> titleNames = new HashMap<>();
        for (Department department : departments) departmentNames.put(department.getDepartmentId(), department.getDepartmentName());
        for (ProfessionalTitle title : titles) titleNames.put(title.getId(), title.getTitleName());
        request.setAttribute("peopleDepartments", departments);
        request.setAttribute("peopleTitles", titles);
        request.setAttribute("peopleDepartmentNames", departmentNames);
        request.setAttribute("peopleTitleNames", titleNames);
    }

    public static void notice(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            request.setAttribute("peopleNotice", session.getAttribute("peopleNotice"));
            session.removeAttribute("peopleNotice");
        }
    }
}
