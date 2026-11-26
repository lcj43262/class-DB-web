package com.hospital.model.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/* 职称表 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProfessionalTitle {
    private Integer id;
    private String titleName;
    private String description;
}
