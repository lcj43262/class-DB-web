package com.hospital.model.query;

import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Getter;

/** Doctor filters shared by the directory and appointment schedule queries. */
@Getter
@AllArgsConstructor
public class DoctorCriteria {
    private final String doctorName;
    private final String jobNumber;
    private final int departmentId;
    private final int professionalTitleId;
    private final BigDecimal minimumFee;
    private final BigDecimal maximumFee;
}
