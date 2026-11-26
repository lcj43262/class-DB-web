package com.hospital.persistence.mapper;

import com.hospital.model.entity.Admin;
import com.hospital.model.entity.Doctor;
import com.hospital.model.entity.Patient;
import org.apache.ibatis.annotations.Param;

public interface LoginMapper {
    Patient patientLogin(@Param("username")String username, @Param("password")String password);
    Doctor doctorLogin(@Param("username")String username, @Param("password")String password);
    Admin adminLogin(@Param("username")String username, @Param("password")String password);
}
