package com.ggbond.mapper;

import com.ggbond.pojo.DoctorSchedule;

import java.util.List;

public interface ScheduleMapper {

    List<DoctorSchedule> selectAll();

    void insertSchedule(DoctorSchedule doctorSchedule);

    void updateSchedule(DoctorSchedule doctorSchedule);

    void deleteSchedule(Integer id);
}
