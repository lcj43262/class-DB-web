package com.hospital.service;

import com.hospital.persistence.mapper.AdminMapper;
import com.hospital.model.entity.Admin;
import com.hospital.persistence.SqlSessions;

public class AdminService {
    private AdminMapper getMapper(){
        return SqlSessions.current().open().getMapper(AdminMapper.class);
    }

    //===================   service方法   =====================

//    public List<Admin> selectAll()
//    {
//        List<Admin> list = getMapper().selectAll();
//        return list;
//    }

//    public void add(Appointments appointments)
//    {
//        getMapper().add(appointments);
//    }
    public  Admin getByUsername(String username)
    {
        Admin admin = getMapper().getByUsername(username);
        SqlSessions.closeCurrent();
        return admin;
    }
}
