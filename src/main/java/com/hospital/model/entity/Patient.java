package com.hospital.model.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Patient {
    private Integer patientId;
    private String idCardNumber;
    private String password;
    private String name;
    private String avatar;
    private String phone;
    private String email;
    private BigDecimal balance;

}
