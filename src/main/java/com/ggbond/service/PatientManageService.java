package com.ggbond.service;

import com.ggbond.mapper.PatientMapper;
import com.ggbond.pojo.Patient;
import com.ggbond.utils.DBUtils;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class PatientManageService {

    public List<Patient> selectAll(){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        List<Patient> patientList = patientMapper.selectAll();
        return patientList;
    }

    public void addPatient(Patient patient){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        patientMapper.insertPatientCxt(patient);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public void editPatient(Patient patient){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        patientMapper.updatePatient(patient);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public void deletePatient(Integer id){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        patientMapper.deletePatient(id);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public Patient selectById(Integer id){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        Patient patient = patientMapper.selectById(id);
        return patient;

    }

    public void deletePatientCxt(Integer id) {
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        patientMapper.deletePatientCxt(id);
        sqlSession.commit(true);
        sqlSession.close();
    }
}
