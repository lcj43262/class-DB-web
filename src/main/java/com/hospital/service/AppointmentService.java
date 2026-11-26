package com.hospital.service;

import com.hospital.persistence.SqlSessions;
import com.hospital.persistence.mapper.AppointmentMapper;
import com.hospital.model.entity.Appointment;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;

import java.util.List;

public class AppointmentService {
    private AppointmentMapper getMapper(){
        return SqlSessions.current().open().getMapper(AppointmentMapper.class);
    }

    //===================   service方法   =====================

    public List<Appointment> selectAll()
    {
        List<Appointment> list = getMapper().selectAll();
        SqlSessions.closeCurrent();
        return list;
    }
    public void add(Appointment appointments)
    {
        getMapper().add(appointments);
        SqlSessions.closeCurrent();
    }
    public  void delete(Integer id)
    {
        getMapper().delete(id);
        SqlSessions.closeCurrent();
    }


    //分页================================================================================================
    public PageInfo<Appointment> list(Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum,pageSize);
        List<Appointment> appointmentList = getMapper().selectAll();
        SqlSessions.closeCurrent();
        return new PageInfo<Appointment>(appointmentList);
    }

    public List<Appointment> selectByPatientId(Integer appointmentId) {
        List<Appointment> appointmentList = getMapper().selectByPatientId(appointmentId);
        SqlSessions.closeCurrent();
        return appointmentList;
    }

    public void updateInfo(Appointment appointments) {
        getMapper().updateInfo(appointments);
        SqlSessions.closeCurrent();
    }
}
