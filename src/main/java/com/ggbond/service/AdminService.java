package com.ggbond.service;

import com.ggbond.mapper.AdminMapper;
import com.ggbond.pojo.Admin;
import com.ggbond.utils.DBUtils;

public class AdminService {
    private AdminMapper getMapper(){
        return DBUtils.createDbUtils().getSQLSession().getMapper(AdminMapper.class);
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
        DBUtils.closeSQLSession();
        return admin;
    }
}
