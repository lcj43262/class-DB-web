package com.hospital.model.view;

import java.math.BigDecimal;
import java.sql.Timestamp;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/** Patient consultation history enriched with doctor and department information. */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class ConsultationSummary {
    private String doctorName;
    private BigDecimal registrationFee;
    private String departmentName;
    private String professionalTitleName;
    private Timestamp consultedAt;
    private Integer isHospitalized;
    private String medicalAdviceCase;
}
