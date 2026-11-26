package com.hospital.model.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Date;

/* 医生信息表 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Doctor implements Serializable {

    private Integer doctorId;              //医生的唯一标识符
     private String jobNumber;              //医生的工号
     private String password;               //医生的密码
     private String name;                   //医生的姓名
     private String avatar;                 //医生的头像路径或图片名
     private String phone;                  //医生的电话号码
     private String email;                  //医生的电子邮箱
     private String introduction;           //医生的简介
     private BigDecimal registrationFee;    //挂号费
     private Date entryDate;                //入职日期
     private Integer departmentId;          //所属科室的标识符
     private Integer professionalTitleId;   //职称的标识符
}
