package com.hospital.service;

import com.hospital.persistence.mapper.DoctorMapper;
import com.hospital.model.entity.Doctor;
import com.hospital.persistence.SqlSessions;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class DoctorManagementService {

    public List<Doctor> selectAll(){
        SqlSession session = SqlSessions.current().open();
        DoctorMapper doctorMapper = session.getMapper(DoctorMapper.class);
        List<Doctor> doctorList = doctorMapper.selectAll();
        return doctorList;
    }

    public void addDoctor(Doctor doctor){
        SqlSession session = SqlSessions.current().open();
        DoctorMapper doctorMapper = session.getMapper(DoctorMapper.class);
        doctorMapper.insertDoctor(doctor);
        session.commit(true);
        session.close();
    }

    public void editDoctor(Doctor doctor){
        SqlSession session = SqlSessions.current().open();
        DoctorMapper doctorMapper = session.getMapper(DoctorMapper.class);

        doctorMapper.updateDoctorCxt(doctor);

        session.commit(true);
        session.close();
    }

    public void deleteDoctor(Integer id){
        SqlSession session = SqlSessions.current().open();
        DoctorMapper doctorMapper = session.getMapper(DoctorMapper.class);
        doctorMapper.deleteDoctor(id);
        session.commit(true);
        session.close();
    }

    public Doctor selectById(Integer id){
        SqlSession session = SqlSessions.current().open();
        DoctorMapper doctorMapper = session.getMapper(DoctorMapper.class);
        Doctor doctor = doctorMapper.selectById(id);
        return doctor;
    }
}
