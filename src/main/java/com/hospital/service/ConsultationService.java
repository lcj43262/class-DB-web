package com.hospital.service;

import com.hospital.persistence.mapper.DepartmentMapper;

import com.hospital.model.view.ConsultationSummary;
import com.hospital.persistence.SqlSessions;
import com.hospital.persistence.mapper.ConsultationMapper;
import com.hospital.model.entity.Consultation;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;

import org.apache.ibatis.session.SqlSession;


import java.sql.Date;
import java.util.List;

public class ConsultationService {
    private ConsultationMapper getMapper(){
        return SqlSessions.current().open().getMapper(ConsultationMapper.class);
    }

    //===================   service方法   =====================

    public List<Consultation> selectAll()
    {
        List<Consultation> list=getMapper().selectAll();
        SqlSessions.closeCurrent();
        return list;
    }

    //查询病人的就诊记录（根据身份证号。可能有条件：医生名称、就诊时间）
    public List<ConsultationSummary> getConsultationList(Integer patientId, String doctorName, Date date){
        List<ConsultationSummary>list = getMapper().getConsultationList(patientId,doctorName,date);
        System.out.println("\n\n\n\nConsultationService:查询结果为");
        SqlSessions.closeCurrent();
        for (ConsultationSummary m:list
             ) {
            System.out.println(m);
        }
        return list;
    }


    public void deleteById(Integer id)
    {
        getMapper().delete(id);
        SqlSessions.closeCurrent();
    }




    public void add(Consultation consultation) {
        getMapper().insertConsultation(consultation);
        SqlSessions.closeCurrent();
    }


    public void updateInfo(Consultation consultation) {
        getMapper().updateInfo(consultation);
        SqlSessions.closeCurrent();
    }
    public List<Consultation> selectByPatientId(Integer patientId) {
        List<Consultation> consultationList = getMapper().selectByPatientId(patientId);
        SqlSessions.closeCurrent();
        return consultationList;
    }


    //分页========================================================================================
    public PageInfo<Consultation> list(Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum,pageSize);
        List<Consultation> consultationList = getMapper().selectAll();
        SqlSessions.closeCurrent();
        return new PageInfo<Consultation>(consultationList);
    }



    public void modifyConsultation(Consultation consultation){
        SqlSession session=SqlSessions.current().open();
        ConsultationMapper mapper = session.getMapper(ConsultationMapper.class);
        mapper.updateConsultation(consultation);
        session.commit();
        session.close();
    }

}
