package com.hospital.service;

import com.hospital.persistence.mapper.DoctorMapper;
import com.hospital.model.entity.Doctor;
import com.hospital.persistence.SqlSessions;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.apache.ibatis.session.SqlSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

public class DoctorService {
    private DoctorMapper getMapper(){
        return SqlSessions.current().open().getMapper(DoctorMapper.class);
    }

    //===================   service方法   =====================
    public List<Doctor> selectAll(){
        List<Doctor> list = getMapper().selectAll();
        SqlSessions.closeCurrent();
        return list;
    }

    //条件查询并分页(拿分页后的数据)
    public List<Doctor> getDoctorListWithConditions(String name, Integer departmentId, Integer professionalTitleId,
                                                    BigDecimal minFee,BigDecimal maxFee,String jobNumber,
                                                    Integer pageIndex, Integer pageSize){
        Integer startIndex = (pageIndex - 1)*pageSize;  //页码转换成开始的记录数，骗一下

        List<Doctor> list = getMapper().selectWithConditions(name,departmentId,professionalTitleId,minFee,maxFee,jobNumber,startIndex,pageSize);
        SqlSessions.closeCurrent();
        return list;
    }
    //条件查询并分页(拿总记录数)
    public Integer getCountWithConditions(String name, Integer departmentId, Integer professionalTitleId,
                                          BigDecimal minFee,BigDecimal maxFee,String jobNumber){
        Integer count = getMapper().getCountWithConditions(name,departmentId,professionalTitleId,minFee,maxFee,jobNumber);
        SqlSessions.closeCurrent();
        return count;
    }



    public List<Doctor> selectWithPage(Integer pageIndex, Integer pageSize){
        List<Doctor> list = getMapper().selectWithPage((pageIndex-1)*pageSize,pageSize);
        SqlSessions.closeCurrent();
        return list;
    }

    public void addDoctor(Doctor doctor) throws IOException {
        getMapper().addDoctor(doctor);
        SqlSessions.closeCurrent();
    }



    public PageInfo<Doctor> list(Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum,pageSize);
        List<Doctor> doctorList = getMapper().selectAll();
        SqlSessions.closeCurrent();
        return new PageInfo<Doctor>(doctorList);
    }

//    public void modifyDoctor(Doctor doctor){
//        DoctorMapper mapper = sqlSession.getMapper(DoctorMapper.class);
//        mapper.updateDoctor(doctor);
//        sqlSession.commit();
//        sqlSession.close();
//    }

    public void modifyDoctor(Doctor doctor){
        SqlSession session=SqlSessions.current().open();
        DoctorMapper mapper = session.getMapper(DoctorMapper.class);
        mapper.updateDoctorInfo(doctor);

        session.commit();
        session.close();
    }

    public void modifyDoctorPwd(Doctor doctor){
        SqlSession session=SqlSessions.current().open();
        DoctorMapper mapper = session.getMapper(DoctorMapper.class);
        mapper.updateDoctorPwd(doctor);
        session.commit();
        session.close();
    }
    public Doctor getDoctorById(Integer id){
        Doctor doctor = getMapper().getById(id);
        System.out.println(doctor);
        SqlSessions.closeCurrent();
        return doctor;
    }

    public Doctor getDoctorByJobNumber(String jobNumber){
        Doctor doctor = getMapper().getByJobNumber(jobNumber);
        System.out.println(doctor);
        SqlSessions.closeCurrent();
        return doctor;
    }

}
