package com.hospital.model.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/* 科室表 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Department {
    private Integer departmentId;
    private String departmentName;
    private Integer departmentPid;      //父级科室的id（一级科室为null）
    private Integer departmentLevel;    //科室级别
    private String departmentDescription;
}
