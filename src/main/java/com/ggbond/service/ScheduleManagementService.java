package com.ggbond.service;

import com.ggbond.mapper.ScheduleMapper;
import com.ggbond.pojo.DoctorSchedule;
import com.ggbond.utils.DBUtils;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class ScheduleManagementService {

    public List<DoctorSchedule> selectAll(){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        ScheduleMapper scheduleMapper = sqlSession.getMapper(ScheduleMapper.class);
        List<DoctorSchedule> scheduleList = scheduleMapper.selectAll();
        return scheduleList;
    }

    public void addSchedule(DoctorSchedule doctorSchedule){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        ScheduleMapper scheduleMapper = sqlSession.getMapper(ScheduleMapper.class);
        scheduleMapper.insertSchedule(doctorSchedule);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public void editSchedule(DoctorSchedule doctorSchedule){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        ScheduleMapper scheduleMapper = sqlSession.getMapper(ScheduleMapper.class);
        scheduleMapper.updateSchedule(doctorSchedule);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public void deleteSchedule(Integer id){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        ScheduleMapper scheduleMapper = sqlSession.getMapper(ScheduleMapper.class);
        scheduleMapper.deleteSchedule(id);
        sqlSession.commit(true);
        sqlSession.close();
    }
}
