package com.hospital.model.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Date;
import java.sql.Timestamp;

/* 患者医生预约表 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Appointment {
    private Integer appointmentId;
    private Integer patientId;
    private Integer doctorId;
    private Timestamp appointmentDate;
    private String status  ;
}
