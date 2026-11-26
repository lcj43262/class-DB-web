package com.ggbond.service;

import com.ggbond.mapper.HospitalizationMapper;
import com.ggbond.mapper.PatientMapper;
import com.ggbond.pojo.Hospitalization;
import com.ggbond.pojo.Patient;
import com.ggbond.utils.DBUtils;
import org.apache.ibatis.session.SqlSession;

import java.math.BigDecimal;
import java.util.List;

public class PatientService {

    private PatientMapper getMapper(){
        return DBUtils.createDbUtils().getSQLSession().getMapper(PatientMapper.class);
    }


    public void addPatient(Patient patient){
        getMapper().addPatient(patient);
        DBUtils.closeSQLSession();
    }
    public void modifyPatient(Patient patient){
        getMapper().modifyPatient(patient);
        DBUtils.closeSQLSession();
    }

    //充值
    public void recharge(String idCardNumber ,BigDecimal amount){
        getMapper().recharge(idCardNumber,amount);
        System.out.println("PatientService：充值成功！");
        DBUtils.closeSQLSession();
    }
    //扣钱
    public boolean deduction(String idCardNumber, BigDecimal amount){
        Patient patient = getMapper().getByIdCardNumber(idCardNumber);
        BigDecimal balance = patient.getBalance();
        if(balance.doubleValue()<amount.doubleValue()){  //余额不足
            DBUtils.closeSQLSession();
            return false;
        }
        else {
            patient.setBalance(balance.subtract(amount));
            getMapper().deduction(idCardNumber,amount);
            DBUtils.closeSQLSession();
            return true;
        }
    }


    public Patient getByIdCardNumber(String idCardNumber){
        Patient patient = getMapper().getByIdCardNumber(idCardNumber);
        DBUtils.closeSQLSession();
        return patient;
    }

    public List<Patient> selectAll(){
        SqlSession sqlSession=DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper= sqlSession.getMapper(PatientMapper.class);
        List<Patient> patientList=patientMapper.selectPatientsAll();
        DBUtils.closeSQLSession();
        return patientList;
    }
    public void insertPatient(Patient patient) {
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        patientMapper.insertPatient(patient);
        sqlSession.commit();
        sqlSession.close();
    }

    public void deletePatient(Integer patient_id) {
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        PatientMapper patientMapper = sqlSession.getMapper(PatientMapper.class);
        patientMapper.deletePatient(patient_id);
        sqlSession.commit();
        sqlSession.close();
    }

}
