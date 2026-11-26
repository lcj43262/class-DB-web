package com.hospital.service;

import com.hospital.persistence.mapper.HospitalizationMapper;
import com.hospital.persistence.mapper.PatientMapper;
import com.hospital.model.entity.Hospitalization;
import com.hospital.model.entity.Patient;
import com.hospital.persistence.SqlSessions;
import org.apache.ibatis.session.SqlSession;

import java.math.BigDecimal;
import java.util.List;

public class PatientService {

    private PatientMapper getMapper(){
        return SqlSessions.current().open().getMapper(PatientMapper.class);
    }


    public void addPatient(Patient patient){
        getMapper().addPatient(patient);
        SqlSessions.closeCurrent();
    }
    public void updateProfile(Patient patient){
        getMapper().updateProfile(patient);
        SqlSessions.closeCurrent();
    }

    //充值
    public void recharge(String idCardNumber ,BigDecimal amount){
        getMapper().recharge(idCardNumber,amount);
        System.out.println("PatientService：充值成功！");
        SqlSessions.closeCurrent();
    }
    //扣钱
    public boolean deduction(String idCardNumber, BigDecimal amount){
        Patient patient = getMapper().getByIdCardNumber(idCardNumber);
        BigDecimal balance = patient.getBalance();
        if(balance.doubleValue()<amount.doubleValue()){  //余额不足
            SqlSessions.closeCurrent();
            return false;
        }
        else {
            patient.setBalance(balance.subtract(amount));
            getMapper().deduction(idCardNumber,amount);
            SqlSessions.closeCurrent();
            return true;
        }
    }


    public Patient getByIdCardNumber(String idCardNumber){
        Patient patient = getMapper().getByIdCardNumber(idCardNumber);
        SqlSessions.closeCurrent();
        return patient;
    }

    public List<Patient> selectAll(){
        SqlSession session=SqlSessions.current().open();
        PatientMapper patientMapper= session.getMapper(PatientMapper.class);
        List<Patient> patientList=patientMapper.selectPatientsAll();
        SqlSessions.closeCurrent();
        return patientList;
    }
    public void insertPatient(Patient patient) {
        SqlSession session = SqlSessions.current().open();
        PatientMapper patientMapper = session.getMapper(PatientMapper.class);
        patientMapper.insertPatient(patient);
        session.commit();
        session.close();
    }

    public void deletePatient(Integer patient_id) {
        SqlSession session = SqlSessions.current().open();
        PatientMapper patientMapper = session.getMapper(PatientMapper.class);
        patientMapper.deletePatient(patient_id);
        session.commit();
        session.close();
    }

}
