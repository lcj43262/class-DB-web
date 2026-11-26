package com.hospital.persistence.mapper;

import com.hospital.model.entity.Department;
import com.hospital.model.entity.Doctor;
import com.hospital.model.entity.DoctorSchedule;

import com.hospital.model.view.ScheduleSummary;

import org.apache.ibatis.annotations.Param;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Timestamp;
import java.util.List;

public interface DoctorScheduleMapper {
    //查询
    List<DoctorSchedule> selectScheduleAll();
    DoctorSchedule getById(Integer scheduleId);

    //增加 schedule
    void insertDoctorSchedule(DoctorSchedule doctorSchedule);


    //条件查询排班表+分页
    List<ScheduleSummary> findSchedules(@Param("name") String name, @Param("departmentId") Integer departmentId, @Param("titleId") Integer titleId,
                                                  @Param("minFee") BigDecimal minFee, @Param("maxFee") BigDecimal maxFee, @Param("date") Date date,
                                                  @Param("startIndex") Integer startIndex, @Param("pageSize") Integer pageSize);
    Integer getCountWithConditions(@Param("name") String name, @Param("departmentId") Integer departmentId, @Param("titleId") Integer titleId,
                                   @Param("minFee") BigDecimal minFee, @Param("maxFee") BigDecimal maxFee, @Param("date") Date date);

    List<DoctorSchedule> selectWithPage(@Param("startIndex") Integer startIndex, @Param("pageSize")Integer pageSize);


}
