package com.hospital.model.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Date;
import java.sql.Timestamp;

/* 就诊信息表 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Consultation {
    private Integer consultationId;
    private Integer patientId;
    private Integer doctorId;
    private Timestamp consultationTime;
    private Integer isHospitalRegistered;
    private Integer isHospitalized;
    private String medicalAdviceCase;
}
