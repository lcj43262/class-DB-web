package com.hospital.persistence.mapper;

import com.hospital.model.entity.Consultation;
import com.hospital.model.view.ConsultationSummary;
//import com.sun.org.apache.xpath.internal.operations.Mult;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import com.hospital.model.entity.Doctor;
import java.sql.Date;
import java.util.List;

public interface ConsultationMapper {

    List<Consultation> selectAll();
    List<ConsultationSummary> getConsultationList(@Param("patientId") Integer patientId, @Param("doctorName") String doctorName, @Param("date") Date date);

    void add(Consultation consultation);
    void delete(Integer id);

    void updateInfo(Consultation consultation);
    List<Consultation> selectByPatientId(Integer var1);


    @Insert("insert into consultation (patient_id, doctor_id, consultation_time, is_hospital_registered, is_hospitalized, medical_advice_case) values (#{patientId}, #{doctorId}, #{consultationTime}, #{isHospitalRegistered}, #{isHospitalized}, #{medicalAdviceCase})")
    void insertConsultation(Consultation consultation) ;


    void updateConsultation(Consultation consultation);

}
