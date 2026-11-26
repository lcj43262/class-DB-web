package com.hospital.service;

import com.hospital.persistence.mapper.AdminMapper;
import com.hospital.persistence.mapper.DoctorMapper;
import com.hospital.persistence.mapper.LoginMapper;
import com.hospital.persistence.mapper.PatientMapper;
import com.hospital.model.entity.Admin;
import com.hospital.model.entity.Doctor;
import com.hospital.model.entity.Patient;

import com.hospital.persistence.SqlSessions;
import org.apache.ibatis.session.SqlSession;

import java.io.IOException;

public class AuthenticationService {
    public boolean login(String username, String passwordHash, String roleCode) throws IOException {

        LoginMapper authenticationMapper = SqlSessions.current().open().getMapper(LoginMapper.class);

        Patient patient = null;
        Doctor doctor = null;
        Admin admin = null;
        if(roleCode.equals("1")){
            //我是患者
            System.out.println("我是患者");
            patient = authenticationMapper.patientLogin(username,passwordHash);
        }
        else if(roleCode.equals("2")){
            //我是医生
            System.out.println("我是医生");
            doctor = authenticationMapper.doctorLogin(username,passwordHash);
        }
        else if(roleCode.equals("3")){
            //我是管理员
            System.out.println("我是管理员");
            admin = authenticationMapper.adminLogin(username,passwordHash);
        }


        SqlSessions.closeCurrent();
        if(patient==null&&doctor==null&&admin==null){
            System.out.println("登录失败！");
            return false;
        }
        else {
            System.out.println("登陆成功！!!");
            return true;
        }
    }

    public String getNameByUsername(String roleCode, String username){
        String name = "";
        if(roleCode.equals("1")){
            //我是患者
            name = SqlSessions.current().open().getMapper(PatientMapper.class).getByIdCardNumber(username).getName();

        }
        else if(roleCode.equals("2")){
            //我是医生
            DoctorMapper doctorMapper = SqlSessions.current().open().getMapper(DoctorMapper.class);
            Doctor doctor = doctorMapper.getByJobNumber(username);
            name = doctor.getName();
        }
        else {
            //我是管理员
            name = SqlSessions.current().open().getMapper(AdminMapper.class).getByUsername(username).getName();
        }
        SqlSessions.closeCurrent();
        return name;
    }

    public String getAvatarByUsername(String roleCode, String username){
        String avatar = "";
        if(roleCode.equals("1")){
            //我是患者
            avatar = SqlSessions.current().open().getMapper(PatientMapper.class).getByIdCardNumber(username).getAvatar();
        }
        else if(roleCode.equals("2")){
            //我是医生
            avatar = SqlSessions.current().open().getMapper(DoctorMapper.class).getByJobNumber(username).getAvatar();
        }
        else {
            //我是管理员
            avatar = SqlSessions.current().open().getMapper(AdminMapper.class).getByUsername(username).getAvatar();
        }
        SqlSessions.closeCurrent();
        return avatar;
    }

}






