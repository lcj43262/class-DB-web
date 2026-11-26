package com.ggbond.mapper;

import com.ggbond.pojo.Hospitalization;
import com.ggbond.pojo.Patient;
import com.ggbond.pojo.multiPojo.MultiAppointment;
import org.apache.ibatis.annotations.Param;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

public interface PatientMapper {
    //查询
    List<Patient> selectPatientsAll();
    Patient getByIdCardNumber(String idCardNumber);

    //增加
    void insertPatient(Patient patient);
    void addPatient(Patient patient);
    //修改
    void modifyPatient(Patient patient);
    //删除
    void deletePatient(Integer patient_id);

    //充值、扣钱deduction
    void recharge(@Param("idCardNumber") String idCardNumber ,@Param("amount") BigDecimal amount);
    void deduction(@Param("idCardNumber") String idCardNumber ,@Param("amount") BigDecimal amount);

    void updatePatient(Patient patient);

    Patient selectById(Integer id);

    List<Patient> selectAll();

    void deletePatientCxt(Integer id);

    void insertPatientCxt(Patient patient);

    Integer selectPatientCountByIdCard(String idCardNumber);

}
