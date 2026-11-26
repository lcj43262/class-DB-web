package com.hospital.persistence.mapper;

import com.hospital.model.entity.Department;

import java.util.List;

public interface DepartmentMapper {
    List<Department> selectAll();
    Department getById(Integer id);
    Department getByName(String name);

    List<Department> getRootDepartment();
    void add(Department department);
    List<Department> findSonDepartment(Integer fatherId);
    void delete(Integer departmentId);



}
