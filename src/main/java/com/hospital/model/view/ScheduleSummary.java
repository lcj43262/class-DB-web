package com.hospital.model.view;

import java.math.BigDecimal;
import java.sql.Timestamp;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/** A schedule joined with its doctor, department and professional title. */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class ScheduleSummary {
    private Integer scheduleId;
    private Timestamp scheduledAt;
    private String doctorName;
    private String doctorAvatar;
    private String professionalTitleName;
    private String departmentName;
    private BigDecimal registrationFee;
    private String phone;
    private String remarks;
    private Integer availableSlots;
}
