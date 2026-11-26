package com.hospital.model.entity;


import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;

/*
        +---------------+--------------+------+-----+---------+----------------+
        | Field         | Type         | Null | Key | Default | Extra          |
        +---------------+--------------+------+-----+---------+----------------+
        | schedule_id   | int(11)      | NO   | PRI | NULL    | auto_increment |
        | doctor_id     | int(11)      | YES  | MUL | NULL    |                |
        | date          | datetime     | YES  |     | NULL    |                |
        | department_id | int(11)      | YES  | MUL | NULL    |                |
        | is_available  | int(1)       | YES  |     | NULL    |                |
        | visit_count   | int(11)      | YES  |     | 0       |                |
        | remarks       | varchar(255) | YES  |     | NULL    |                |
        +---------------+--------------+------+-----+---------+----------------+
*/

/* 医生多天排班表 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class DoctorSchedule {
    private Integer scheduleId;
    private Integer doctorId;
    private Timestamp date;
    private Integer departmentId;
    private Integer isAvailable;
    private Integer visitCount;
    private String remarks;
}
