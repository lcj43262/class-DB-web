package com.hospital.web.support;

import com.hospital.model.entity.Department;
import com.hospital.model.entity.Doctor;
import com.hospital.model.entity.Patient;
import com.hospital.service.DepartmentService;
import com.hospital.service.DoctorService;
import com.hospital.service.PatientService;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;

/** Supplies display names without running database queries inside JSPs. */
public final class DoctorViewAttributes {
    private DoctorViewAttributes() { }

    public static void people(HttpServletRequest request) {
        Map<Integer, String> patients = new HashMap<>();
        for (Patient patient : new PatientService().selectAll()) {
            patients.put(patient.getPatientId(), patient.getName());
        }
        request.setAttribute("patientNames", patients);
        doctors(request);
    }

    private static void doctors(HttpServletRequest request) {
        Map<Integer, Doctor> doctors = new HashMap<>();
        for (Doctor doctor : new DoctorService().selectAll()) {
            doctors.put(doctor.getDoctorId(), doctor);
        }
        request.setAttribute("displayDoctors", doctors);
    }

    public static void schedules(HttpServletRequest request) throws IOException {
        doctors(request);
        Map<Integer, String> departments = new HashMap<>();
        for (Department department : new DepartmentService().selectAll()) {
            departments.put(department.getDepartmentId(), department.getDepartmentName());
        }
        request.setAttribute("departmentNames", departments);
    }
}
