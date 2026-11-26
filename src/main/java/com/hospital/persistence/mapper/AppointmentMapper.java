package com.hospital.persistence.mapper;

import com.hospital.model.entity.Appointment;
import com.hospital.model.entity.Department;

import java.util.List;

public interface AppointmentMapper {
    List<Appointment> selectAll();
    void add(Appointment appointments);
    void delete(Integer id);
    List<Appointment> selectByPatientId(Integer var1);
    void updateInfo(Appointment appointments);
    List<Appointment> selectByDoctorId(Integer var1);
}
