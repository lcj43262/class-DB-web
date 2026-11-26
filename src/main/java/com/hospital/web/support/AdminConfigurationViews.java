package com.hospital.web.support;

import com.hospital.model.entity.Doctor;
import com.hospital.service.DoctorService;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;

public final class AdminConfigurationViews {
    private AdminConfigurationViews() { }

    public static void schedules(HttpServletRequest request) throws IOException {
        List<Doctor> doctors = new DoctorService().selectAll();
        Map<Integer, Doctor> names = new HashMap<>();
        for (Doctor doctor : doctors) names.put(doctor.getDoctorId(), doctor);
        request.setAttribute("scheduleDoctors", doctors);
        request.setAttribute("scheduleDoctorNames", names);
        AdminPeopleViews.doctorOptions(request);
    }

    public static void notice(HttpServletRequest request) {
        if (request.getSession(false) != null) {
            request.setAttribute("configurationNotice", request.getSession().getAttribute("configurationNotice"));
            request.getSession().removeAttribute("configurationNotice");
        }
    }
}
