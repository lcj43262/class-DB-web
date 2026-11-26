package com.ggbond.service;

import com.ggbond.mapper.DoctorMapper;
import com.ggbond.pojo.Doctor;
import com.ggbond.utils.DBUtils;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class DoctorManageService {

    public List<Doctor> selectAll(){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        DoctorMapper doctorMapper = sqlSession.getMapper(DoctorMapper.class);
        List<Doctor> doctorList = doctorMapper.selectAll();
        return doctorList;
    }

    public void addDoctor(Doctor doctor){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        DoctorMapper doctorMapper = sqlSession.getMapper(DoctorMapper.class);
        doctorMapper.insertDoctor(doctor);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public void editDoctor(Doctor doctor){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        DoctorMapper doctorMapper = sqlSession.getMapper(DoctorMapper.class);

        doctorMapper.updateDoctorCxt(doctor);

        sqlSession.commit(true);
        sqlSession.close();
    }

    public void deleteDoctor(Integer id){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        DoctorMapper doctorMapper = sqlSession.getMapper(DoctorMapper.class);
        doctorMapper.deleteDoctor(id);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public Doctor selectById(Integer id){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        DoctorMapper doctorMapper = sqlSession.getMapper(DoctorMapper.class);
        Doctor doctor = doctorMapper.selectById(id);
        return doctor;
    }
}
