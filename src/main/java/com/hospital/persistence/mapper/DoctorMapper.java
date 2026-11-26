package com.hospital.persistence.mapper;

import com.hospital.model.entity.Doctor;
import org.apache.ibatis.annotations.Param;

import java.math.BigDecimal;
import java.util.List;

public interface DoctorMapper {

    List<Doctor> selectAll();
    List<Doctor> selectWithPage(@Param("startIndex") Integer startIndex, @Param("pageSize")Integer pageSize);


    List<Doctor>  selectWithConditions(@Param("name") String name, @Param("departmentId") Integer departmentId, @Param("professionalTitleId") Integer professionalTitleId,
                                       @Param("minFee") BigDecimal minFee, @Param("maxFee") BigDecimal maxFee, @Param("jobNumber") String jobNumber,
                                       @Param("startIndex") Integer startIndex, @Param("pageSize") Integer pageSize);
    Integer  getCountWithConditions(@Param("name") String name, @Param("departmentId") Integer departmentId, @Param("professionalTitleId") Integer professionalTitleId,
                                    @Param("minFee") BigDecimal minFee, @Param("maxFee") BigDecimal maxFee, @Param("jobNumber") String jobNumber);
    Integer getCount();

    Doctor getById(Integer id);
    Doctor getByJobNumber(String jobNumber);
    List<Doctor> getByName(String name);

    void addDoctor(Doctor doctor);


    void insertDoctor(Doctor doctor);

    void updateDoctor(Doctor doctor);
    void updateDoctorCxt(Doctor doctor);
    void updateDoctorPwd(Doctor doctor);

    void deleteDoctor(Integer id);



    void updateDoctorInfo(Doctor doctor);



    Doctor selectById(Integer id);


    Integer selectDoctorCountByJobNumber(String jobNumber);

}
