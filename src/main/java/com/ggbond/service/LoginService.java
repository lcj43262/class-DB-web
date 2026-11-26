package com.ggbond.service;

import com.ggbond.mapper.AdminMapper;
import com.ggbond.mapper.DoctorMapper;
import com.ggbond.mapper.LoginMapper;
import com.ggbond.mapper.PatientMapper;
import com.ggbond.pojo.Admin;
import com.ggbond.pojo.Doctor;
import com.ggbond.pojo.Patient;

import com.ggbond.utils.DBUtils;
import org.apache.ibatis.session.SqlSession;

import java.io.IOException;

public class LoginService {
    public boolean login(String username, String password, String identity) throws IOException {

        LoginMapper loginMapper = DBUtils.createDbUtils().getSQLSession().getMapper(LoginMapper.class);

        Patient patient = null;
        Doctor doctor = null;
        Admin admin = null;
        if(identity.equals("1")){
            //我是患者
            System.out.println("我是患者");
            patient = loginMapper.patientLogin(username,password);
        }
        else if(identity.equals("2")){
            //我是医生
            System.out.println("我是医生");
            doctor = loginMapper.doctorLogin(username,password);
        }
        else if(identity.equals("3")){
            //我是管理员
            System.out.println("我是管理员");
            admin = loginMapper.adminLogin(username,password);
        }


        DBUtils.closeSQLSession();
        if(patient==null&&doctor==null&&admin==null){
            System.out.println("登录失败！");
            return false;
        }
        else {
            System.out.println("登陆成功！!!");
            return true;
        }
    }

    public String getNameByUsername(String identity, String username){
        String name = "";
        if(identity.equals("1")){
            //我是患者
            name = DBUtils.createDbUtils().getSQLSession().getMapper(PatientMapper.class).getByIdCardNumber(username).getName();

        }
        else if(identity.equals("2")){
            //我是医生
            DoctorMapper doctorMapper = DBUtils.createDbUtils().getSQLSession().getMapper(DoctorMapper.class);
            Doctor doctor = doctorMapper.getByJobNumber(username);
            name = doctor.getName();
        }
        else {
            //我是管理员
            name = DBUtils.createDbUtils().getSQLSession().getMapper(AdminMapper.class).getByUsername(username).getName();
        }
        DBUtils.closeSQLSession();
        return name;
    }

    public String getAvatarByUsername(String identity, String username){
        String avatar = "";
        if(identity.equals("1")){
            //我是患者
            avatar = DBUtils.createDbUtils().getSQLSession().getMapper(PatientMapper.class).getByIdCardNumber(username).getAvatar();
        }
        else if(identity.equals("2")){
            //我是医生
            avatar = DBUtils.createDbUtils().getSQLSession().getMapper(DoctorMapper.class).getByJobNumber(username).getAvatar();
        }
        else {
            //我是管理员
            avatar = DBUtils.createDbUtils().getSQLSession().getMapper(AdminMapper.class).getByUsername(username).getAvatar();
        }
        DBUtils.closeSQLSession();
        return avatar;
    }

}






