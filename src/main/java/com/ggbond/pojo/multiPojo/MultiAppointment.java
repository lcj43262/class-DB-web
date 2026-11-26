package com.ggbond.pojo.multiPojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.Date;

@Data
@AllArgsConstructor
@NoArgsConstructor
//对应排班表的一行信息
public class MultiAppointment {
    private Integer scheduleId;             //排班编号
    private Timestamp date;                 //排班日期时间
    private String name;                    //医生的姓名
    private String avatar;                  //医生的头像路径或图片名
    private String titleName;               //头衔
    private String departmentName;          //部门
    private BigDecimal registrationFee;     //挂号费
    private String phone;                   //医生的电话号码
    private String remarks;                 //排班备注
    private Integer restNum;                //剩余可预约数量
}
