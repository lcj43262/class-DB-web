package com.ggbond.mapper;

import com.ggbond.pojo.Department;
import com.ggbond.pojo.Doctor;
import com.ggbond.pojo.DoctorSchedule;

import com.ggbond.pojo.multiPojo.MultiAppointment;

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
    List<MultiAppointment> getAppointmentWithConditions(@Param("name") String name, @Param("departmentId") Integer departmentId, @Param("titleId") Integer titleId,
                                                  @Param("minFee") BigDecimal minFee, @Param("maxFee") BigDecimal maxFee, @Param("date") Date date,
                                                  @Param("startIndex") Integer startIndex, @Param("pageSize") Integer pageSize);
    Integer getCountWithConditions(@Param("name") String name, @Param("departmentId") Integer departmentId, @Param("titleId") Integer titleId,
                                   @Param("minFee") BigDecimal minFee, @Param("maxFee") BigDecimal maxFee, @Param("date") Date date);

    List<DoctorSchedule> selectWithPage(@Param("startIndex") Integer startIndex, @Param("pageSize")Integer pageSize);


}
