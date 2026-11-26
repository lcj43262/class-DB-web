package com.ggbond.pojo.multiPojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.sql.Timestamp;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class MultiConsultation {
    private String doctorName;          //Do-医生姓名
    private BigDecimal fee;             //Do-挂号费
    private String departmentName;      //De-科室名
    private String titleName;           //Ti-职称名
    private Timestamp date;             //Co-诊断日期
    private Integer isHospitalized;     //Co-是否住院
    private String medicalAdviceCase;   //Co-医嘱
}
