package com.hospital.persistence.mapper;

import com.hospital.model.entity.DoctorSchedule;

import java.util.List;

public interface ScheduleMapper {

    List<DoctorSchedule> selectAll();

    void insertSchedule(DoctorSchedule doctorSchedule);

    void updateSchedule(DoctorSchedule doctorSchedule);

    void deleteSchedule(Integer id);
}
