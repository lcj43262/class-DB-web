package com.ggbond.mapper;

import com.ggbond.pojo.Appointments;
import com.ggbond.pojo.Department;

import java.util.List;

public interface AppointmentMapper {
    List<Appointments> selectAll();
    void add(Appointments appointments);
    void delete(Integer id);
    List<Appointments> selectByPatientId(Integer var1);
    void updateInfo(Appointments appointments);
    List<Appointments> selectByDoctorId(Integer var1);
}
