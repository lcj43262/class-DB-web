package com.hospital.service;

import com.hospital.persistence.mapper.DoctorScheduleMapper;

import com.hospital.model.entity.DoctorSchedule;
import com.hospital.model.view.ScheduleSummary;
import com.hospital.persistence.SqlSessions;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;


import java.math.BigDecimal;
import java.sql.Date;

import java.util.List;

public class DoctorScheduleService {
    private DoctorScheduleMapper getMapper(){
        return SqlSessions.current().open().getMapper(DoctorScheduleMapper.class);
    }

    //===================   service方法   =====================

    public List<DoctorSchedule> selectAll(){
        List<DoctorSchedule> list = getMapper().selectScheduleAll();
        SqlSessions.closeCurrent();
        return list;
    }

    public void addDoctorSchedule(DoctorSchedule doctorSchedule)  {
        getMapper().insertDoctorSchedule(doctorSchedule);
        SqlSessions.closeCurrent();
    }


    public DoctorSchedule getById (Integer id){
        DoctorSchedule doctorSchedule = getMapper().getById(id);
        SqlSessions.closeCurrent();
        return doctorSchedule;
    }



    public List<DoctorSchedule> selectWithPage(Integer pageIndex, Integer pageSize){
        List<DoctorSchedule> list = getMapper().selectWithPage((pageIndex-1)*pageSize,pageSize);
        SqlSessions.closeCurrent();
        return list;
    }

//    public PageInfo<DoctorSchedule> list(Integer pageNum, Integer pageSize) {

   public PageInfo<DoctorSchedule> list(Integer pageNum, Integer pageSize) {

        PageHelper.startPage(pageNum,pageSize);
        List<DoctorSchedule> doctorScheduleList = getMapper().selectScheduleAll();
        SqlSessions.closeCurrent();
        return new PageInfo<DoctorSchedule>(doctorScheduleList);
    }


    //条件查询排班+分页
    //departmentId、titleId不指定为0，xxxFee不指定为-1
    public List<ScheduleSummary> findSchedules(String name, Integer departmentId, Integer titleId, BigDecimal minFee, BigDecimal maxFee, Date date, Integer pageIndex, Integer pageSize){
        System.out.println("DoctorScheduleService: 排班条件查询排班+分页");
        Integer startIndex = (pageIndex-1)*pageSize;
        List<ScheduleSummary> list = getMapper().findSchedules(name,departmentId,titleId,minFee,maxFee,date,startIndex,pageSize);
        SqlSessions.closeCurrent();

        System.out.println("\n\n\n\n查询到的排班：数据");
        for (ScheduleSummary m:list
             ) {
            System.out.println(m);
        }
        System.out.println("\n\n\n");
        return list;
    }
    public Integer getCountWithConditions(String name, Integer departmentId, Integer titleId, BigDecimal minFee, BigDecimal maxFee, Date date){
        Integer totalCount = getMapper().getCountWithConditions(name,departmentId,titleId,minFee,maxFee,date);
        SqlSessions.closeCurrent();
        return totalCount;
    }

}
