package com.ggbond.service;

import com.ggbond.utils.DBUtils;
import com.ggbond.mapper.AppointmentMapper;
import com.ggbond.pojo.Appointments;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;

import java.util.List;

public class AppointmentService {
    private AppointmentMapper getMapper(){
        return DBUtils.createDbUtils().getSQLSession().getMapper(AppointmentMapper.class);
    }

    //===================   service方法   =====================

    public List<Appointments> selectAll()
    {
        List<Appointments> list = getMapper().selectAll();
        DBUtils.closeSQLSession();
        return list;
    }
    public void add(Appointments appointments)
    {
        getMapper().add(appointments);
        DBUtils.closeSQLSession();
    }
    public  void delete(Integer id)
    {
        getMapper().delete(id);
        DBUtils.closeSQLSession();
    }


    //分页================================================================================================
    public PageInfo<Appointments> list(Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum,pageSize);
        List<Appointments> appointmentList = getMapper().selectAll();
        DBUtils.closeSQLSession();
        return new PageInfo<Appointments>(appointmentList);
    }

    public List<Appointments> selectByPatientId(Integer appointmentId) {
        List<Appointments> appointmentList = getMapper().selectByPatientId(appointmentId);
        DBUtils.closeSQLSession();
        return appointmentList;
    }

    public void updateInfo(Appointments appointments) {
        getMapper().updateInfo(appointments);
        DBUtils.closeSQLSession();
    }
}
