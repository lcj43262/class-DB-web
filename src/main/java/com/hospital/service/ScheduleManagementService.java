package com.hospital.service;

import com.hospital.persistence.mapper.ScheduleMapper;
import com.hospital.model.entity.DoctorSchedule;
import com.hospital.persistence.SqlSessions;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class ScheduleManagementService {

    public List<DoctorSchedule> selectAll(){
        SqlSession session = SqlSessions.current().open();
        ScheduleMapper scheduleMapper = session.getMapper(ScheduleMapper.class);
        List<DoctorSchedule> scheduleList = scheduleMapper.selectAll();
        return scheduleList;
    }

    public void addSchedule(DoctorSchedule doctorSchedule){
        SqlSession session = SqlSessions.current().open();
        ScheduleMapper scheduleMapper = session.getMapper(ScheduleMapper.class);
        scheduleMapper.insertSchedule(doctorSchedule);
        session.commit(true);
        session.close();
    }

    public void editSchedule(DoctorSchedule doctorSchedule){
        SqlSession session = SqlSessions.current().open();
        ScheduleMapper scheduleMapper = session.getMapper(ScheduleMapper.class);
        scheduleMapper.updateSchedule(doctorSchedule);
        session.commit(true);
        session.close();
    }

    public void deleteSchedule(Integer id){
        SqlSession session = SqlSessions.current().open();
        ScheduleMapper scheduleMapper = session.getMapper(ScheduleMapper.class);
        scheduleMapper.deleteSchedule(id);
        session.commit(true);
        session.close();
    }
}
