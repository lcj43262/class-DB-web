package com.ggbond.service;

import com.ggbond.mapper.DoctorScheduleMapper;

import com.ggbond.pojo.DoctorSchedule;
import com.ggbond.pojo.multiPojo.MultiAppointment;
import com.ggbond.utils.DBUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;


import java.math.BigDecimal;
import java.sql.Date;

import java.util.List;

public class DoctorScheduleService {
    private DoctorScheduleMapper getMapper(){
        return DBUtils.createDbUtils().getSQLSession().getMapper(DoctorScheduleMapper.class);
    }

    //===================   service方法   =====================

    public List<DoctorSchedule> selectAll(){
        List<DoctorSchedule> list = getMapper().selectScheduleAll();
        DBUtils.closeSQLSession();
        return list;
    }

    public void addDoctorSchedule(DoctorSchedule doctorSchedule)  {
        getMapper().insertDoctorSchedule(doctorSchedule);
        DBUtils.closeSQLSession();
    }


    public DoctorSchedule getById (Integer id){
        DoctorSchedule doctorSchedule = getMapper().getById(id);
        DBUtils.closeSQLSession();
        return doctorSchedule;
    }



    public List<DoctorSchedule> selectWithPage(Integer pageIndex, Integer pageSize){
        List<DoctorSchedule> list = getMapper().selectWithPage((pageIndex-1)*pageSize,pageSize);
        DBUtils.closeSQLSession();
        return list;
    }

//    public PageInfo<DoctorSchedule> list(Integer pageNum, Integer pageSize) {

   public PageInfo<DoctorSchedule> list(Integer pageNum, Integer pageSize) {

        PageHelper.startPage(pageNum,pageSize);
        List<DoctorSchedule> doctorScheduleList = getMapper().selectScheduleAll();
        DBUtils.closeSQLSession();
        return new PageInfo<DoctorSchedule>(doctorScheduleList);
    }


    //条件查询排班+分页
    //departmentId、titleId不指定为0，xxxFee不指定为-1
    public List<MultiAppointment> getAppointmentWithConditions(String name, Integer departmentId, Integer titleId, BigDecimal minFee, BigDecimal maxFee, Date date, Integer pageIndex, Integer pageSize){
        System.out.println("DoctorScheduleService: 排班条件查询排班+分页");
        Integer startIndex = (pageIndex-1)*pageSize;
        List<MultiAppointment> list = getMapper().getAppointmentWithConditions(name,departmentId,titleId,minFee,maxFee,date,startIndex,pageSize);
        DBUtils.closeSQLSession();

        System.out.println("\n\n\n\n查询到的排班：数据");
        for (MultiAppointment m:list
             ) {
            System.out.println(m);
        }
        System.out.println("\n\n\n");
        return list;
    }
    public Integer getCountWithConditions(String name, Integer departmentId, Integer titleId, BigDecimal minFee, BigDecimal maxFee, Date date){
        Integer cnt = getMapper().getCountWithConditions(name,departmentId,titleId,minFee,maxFee,date);
        DBUtils.closeSQLSession();
        return cnt;
    }

}
