package com.hospital.service;

import com.hospital.persistence.mapper.PatientMapper;
import com.hospital.model.entity.Patient;
import com.hospital.persistence.SqlSessions;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class PatientManagementService {

    public List<Patient> selectAll(){
        SqlSession session = SqlSessions.current().open();
        PatientMapper patientMapper = session.getMapper(PatientMapper.class);
        List<Patient> patientList = patientMapper.selectAll();
        return patientList;
    }

    public void addPatient(Patient patient){
        SqlSession session = SqlSessions.current().open();
        PatientMapper patientMapper = session.getMapper(PatientMapper.class);
        patientMapper.insertPatientCxt(patient);
        session.commit(true);
        session.close();
    }

    public void editPatient(Patient patient){
        SqlSession session = SqlSessions.current().open();
        PatientMapper patientMapper = session.getMapper(PatientMapper.class);
        patientMapper.updatePatient(patient);
        session.commit(true);
        session.close();
    }

    public void deletePatient(Integer id){
        SqlSession session = SqlSessions.current().open();
        PatientMapper patientMapper = session.getMapper(PatientMapper.class);
        patientMapper.deletePatient(id);
        session.commit(true);
        session.close();
    }

    public Patient selectById(Integer id){
        SqlSession session = SqlSessions.current().open();
        PatientMapper patientMapper = session.getMapper(PatientMapper.class);
        Patient patient = patientMapper.selectById(id);
        return patient;

    }

    public void deletePatientCxt(Integer id) {
        SqlSession session = SqlSessions.current().open();
        PatientMapper patientMapper = session.getMapper(PatientMapper.class);
        patientMapper.deletePatientCxt(id);
        session.commit(true);
        session.close();
    }
}
