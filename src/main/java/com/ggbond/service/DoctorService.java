package com.ggbond.service;

import com.ggbond.mapper.DoctorMapper;
import com.ggbond.pojo.Doctor;
import com.ggbond.utils.DBUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.apache.ibatis.session.SqlSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

public class DoctorService {
    private DoctorMapper getMapper(){
        return DBUtils.createDbUtils().getSQLSession().getMapper(DoctorMapper.class);
    }

    //===================   service方法   =====================
    public List<Doctor> selectAll(){
        List<Doctor> list = getMapper().selectAll();
        DBUtils.closeSQLSession();
        return list;
    }

    //条件查询并分页(拿分页后的数据)
    public List<Doctor> getDoctorListWithConditions(String name, Integer departmentId, Integer professionalTitleId,
                                                    BigDecimal minFee,BigDecimal maxFee,String jobNumber,
                                                    Integer pageIndex, Integer pageSize){
        Integer startIndex = (pageIndex - 1)*pageSize;  //页码转换成开始的记录数，骗一下

        List<Doctor> list = getMapper().selectWithConditions(name,departmentId,professionalTitleId,minFee,maxFee,jobNumber,startIndex,pageSize);
        DBUtils.closeSQLSession();
        return list;
    }
    //条件查询并分页(拿总记录数)
    public Integer getCountWithConditions(String name, Integer departmentId, Integer professionalTitleId,
                                          BigDecimal minFee,BigDecimal maxFee,String jobNumber){
        Integer count = getMapper().getCountWithConditions(name,departmentId,professionalTitleId,minFee,maxFee,jobNumber);
        DBUtils.closeSQLSession();
        return count;
    }



    public List<Doctor> selectWithPage(Integer pageIndex, Integer pageSize){
        List<Doctor> list = getMapper().selectWithPage((pageIndex-1)*pageSize,pageSize);
        DBUtils.closeSQLSession();
        return list;
    }

    public void addDoctor(Doctor doctor) throws IOException {
        getMapper().addDoctor(doctor);
        DBUtils.closeSQLSession();
    }



    public PageInfo<Doctor> list(Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum,pageSize);
        List<Doctor> doctorList = getMapper().selectAll();
        DBUtils.closeSQLSession();
        return new PageInfo<Doctor>(doctorList);
    }

//    public void modifyDoctor(Doctor doctor){
//        SqlSession sqlSession=DBUtils.createDbUtils().getSQLSession();
//        DoctorMapper mapper = sqlSession.getMapper(DoctorMapper.class);
//        mapper.updateDoctor(doctor);
//        sqlSession.commit();
//        sqlSession.close();
//    }

    public void modifyDoctor(Doctor doctor){
        SqlSession sqlSession=DBUtils.createDbUtils().getSQLSession();
        DoctorMapper mapper = sqlSession.getMapper(DoctorMapper.class);
        mapper.updateDoctorInfo(doctor);

        sqlSession.commit();
        sqlSession.close();
    }

    public void modifyDoctorPwd(Doctor doctor){
        SqlSession sqlSession=DBUtils.createDbUtils().getSQLSession();
        DoctorMapper mapper = sqlSession.getMapper(DoctorMapper.class);
        mapper.updateDoctorPwd(doctor);
        sqlSession.commit();
        sqlSession.close();
    }
    public Doctor getDoctorById(Integer id){
        Doctor doctor = getMapper().getById(id);
        System.out.println(doctor);
        DBUtils.closeSQLSession();
        return doctor;
    }

    public Doctor getDoctorByJobNumber(String jobNumber){
        Doctor doctor = getMapper().getByJobNumber(jobNumber);
        System.out.println(doctor);
        DBUtils.closeSQLSession();
        return doctor;
    }

}
