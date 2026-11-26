package com.hospital.model.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/* 管理员信息表 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Admin {
    private Integer adminId;    //管理员的唯一标识符
    private String username;    //管理员的用户名
    private String password;    //管理员的密码
    private String name;        //管理员的真实姓名
    private String avatar;      //管理员的头像路径或图片名
    private String phone;       //管理员的电话号码
    private String email;       //管理员的电子邮箱
}
