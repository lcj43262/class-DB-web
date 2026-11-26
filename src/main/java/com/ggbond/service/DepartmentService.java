package com.ggbond.service;

import com.ggbond.mapper.DepartmentMapper;
import com.ggbond.pojo.Department;
import com.ggbond.utils.DBUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;

import java.io.IOException;
import java.util.List;

public class DepartmentService {
    private DepartmentMapper getMapper(){
        return DBUtils.createDbUtils().getSQLSession().getMapper(DepartmentMapper.class);
    }

    //===================   service方法   =====================

    public List<Department> selectAll() throws IOException {
        List<Department> list = getMapper().selectAll();
        DBUtils.closeSQLSession();
        return list;
    }

    public Department getById(Integer id) throws IOException {
        Department department = getMapper().getById(id);
        DBUtils.closeSQLSession();
        return department;
    }

    public Department getByName(String name) throws IOException {
        Department department = getMapper().getByName(name);
        DBUtils.closeSQLSession();
        return department;
    }

    public List<Department> getRootDepartment()
    {
        List<Department> rootDepartmentList=getMapper().getRootDepartment();
        DBUtils.closeSQLSession();
        return rootDepartmentList;
    }
    public void add(Department department)
    {
        getMapper().add(department);
        DBUtils.closeSQLSession();

    }
    public List<Department> findSonDepartment(Integer FatherId)
    {
        List<Department> departmentList=getMapper().findSonDepartment(FatherId);
        DBUtils.closeSQLSession();
        return departmentList;
    }
    public void delete(Integer id)
    {
        getMapper().delete(id);
        DBUtils.closeSQLSession();
    }



    public PageInfo<Department> list(Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum,pageSize);
        List<Department> departmentList = getMapper().selectAll();
        DBUtils.closeSQLSession();
        return new PageInfo<Department>(departmentList);
    }

}
