package com.hospital.service;

import com.hospital.persistence.mapper.DepartmentMapper;
import com.hospital.model.entity.Department;
import com.hospital.persistence.SqlSessions;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;

import java.io.IOException;
import java.util.List;

public class DepartmentService {
    private DepartmentMapper getMapper(){
        return SqlSessions.current().open().getMapper(DepartmentMapper.class);
    }

    //===================   service方法   =====================

    public List<Department> selectAll() throws IOException {
        List<Department> list = getMapper().selectAll();
        SqlSessions.closeCurrent();
        return list;
    }

    public Department getById(Integer id) throws IOException {
        Department department = getMapper().getById(id);
        SqlSessions.closeCurrent();
        return department;
    }

    public Department getByName(String name) throws IOException {
        Department department = getMapper().getByName(name);
        SqlSessions.closeCurrent();
        return department;
    }

    public List<Department> getRootDepartment()
    {
        List<Department> rootDepartmentList=getMapper().getRootDepartment();
        SqlSessions.closeCurrent();
        return rootDepartmentList;
    }
    public void add(Department department)
    {
        getMapper().add(department);
        SqlSessions.closeCurrent();

    }
    public List<Department> findSonDepartment(Integer FatherId)
    {
        List<Department> departmentList=getMapper().findSonDepartment(FatherId);
        SqlSessions.closeCurrent();
        return departmentList;
    }
    public void delete(Integer id)
    {
        getMapper().delete(id);
        SqlSessions.closeCurrent();
    }



    public PageInfo<Department> list(Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum,pageSize);
        List<Department> departmentList = getMapper().selectAll();
        SqlSessions.closeCurrent();
        return new PageInfo<Department>(departmentList);
    }

}
