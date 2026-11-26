package com.ggbond.service;

import com.ggbond.mapper.DepartmentMapper;

import com.ggbond.pojo.multiPojo.MultiConsultation;
import com.ggbond.utils.DBUtils;
import com.ggbond.mapper.ConsultationMapper;
import com.ggbond.pojo.Consultation;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;

import org.apache.ibatis.session.SqlSession;


import java.sql.Date;
import java.util.List;

public class ConsultationService {
    private ConsultationMapper getMapper(){
        return DBUtils.createDbUtils().getSQLSession().getMapper(ConsultationMapper.class);
    }

    //===================   service方法   =====================

    public List<Consultation> selectAll()
    {
        List<Consultation> list=getMapper().selectAll();
        DBUtils.closeSQLSession();
        return list;
    }

    //查询病人的就诊记录（根据身份证号。可能有条件：医生名称、就诊时间）
    public List<MultiConsultation> getConsultationList(Integer patientId, String doctorName, Date date){
        List<MultiConsultation>list = getMapper().getConsultationList(patientId,doctorName,date);
        System.out.println("\n\n\n\nConsultationService:查询结果为");
        DBUtils.closeSQLSession();
        for (MultiConsultation m:list
             ) {
            System.out.println(m);
        }
        return list;
    }


    public void deleteById(Integer id)
    {
        getMapper().delete(id);
        DBUtils.closeSQLSession();
    }




    public void add(Consultation consultation) {
        getMapper().insertConsultation(consultation);
        DBUtils.closeSQLSession();
    }


    public void updateInfo(Consultation consultation) {
        getMapper().updateInfo(consultation);
        DBUtils.closeSQLSession();
    }
    public List<Consultation> selectByPatientId(Integer patientId) {
        List<Consultation> consultationList = getMapper().selectByPatientId(patientId);
        DBUtils.closeSQLSession();
        return consultationList;
    }


    //分页========================================================================================
    public PageInfo<Consultation> list(Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum,pageSize);
        List<Consultation> consultationList = getMapper().selectAll();
        DBUtils.closeSQLSession();
        return new PageInfo<Consultation>(consultationList);
    }



    public void modifyConsultation(Consultation consultation){
        SqlSession sqlSession=DBUtils.createDbUtils().getSQLSession();
        ConsultationMapper mapper = sqlSession.getMapper(ConsultationMapper.class);
        mapper.updateConsultation(consultation);
        sqlSession.commit();
        sqlSession.close();
    }

}
