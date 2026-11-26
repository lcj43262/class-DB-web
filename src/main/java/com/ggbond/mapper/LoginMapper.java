package com.ggbond.mapper;

import com.ggbond.pojo.Admin;
import com.ggbond.pojo.Doctor;
import com.ggbond.pojo.Patient;
import org.apache.ibatis.annotations.Param;

public interface LoginMapper {
    Patient patientLogin(@Param("username")String username, @Param("password")String password);
    Doctor doctorLogin(@Param("username")String username, @Param("password")String password);
    Admin adminLogin(@Param("username")String username, @Param("password")String password);
}
