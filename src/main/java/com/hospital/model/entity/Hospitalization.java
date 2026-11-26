package com.hospital.model.entity;

/*+------------------------+---------------------------------------------+------+-----+---------+----------------+
        | Field                  | Type                                        | Null | Key | Default | Extra          |
        +------------------------+---------------------------------------------+------+-----+---------+----------------+
        | hospitalization_id     | int(11)                                     | NO   | PRI | NULL    | auto_increment |
        | patient_id             | int(11)                                     | YES  | MUL | NULL    |                |
        | room_number            | varchar(255)                                | YES  |     | NULL    |                |
        | cost                   | decimal(10,2)                               | YES  |     | NULL    |                |
        | payment_status         | enum('paid','unpaid','partially_paid')      | YES  |     | NULL    |                |
        | is_insured             | int(1)                                      | YES  |     | NULL    |                |
        | hospitalization_status | enum('admitted','discharged','in_progress') | YES  |     | NULL    |                |
        +------------------------+---------------------------------------------+------+-----+---------+----------------+
        7 rows in set
*/


import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Hospitalization {
    private Integer hospitalizationId;
    private Integer patientId;
    private String roomNumber;
    private BigDecimal cost;
    private String paymentStatus;
    private Integer isInsured;
    private String hospitalizationStatus;

}
