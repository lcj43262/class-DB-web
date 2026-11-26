package com.hospital.service;

import com.hospital.persistence.mapper.ProfessionalTitleMapper;
import com.hospital.model.entity.ProfessionalTitle;
import com.hospital.persistence.SqlSessions;

import java.io.IOException;
import java.util.List;

public class ProfessionalTitleService {
    private ProfessionalTitleMapper getMapper(){
        return  SqlSessions.current().open().getMapper(ProfessionalTitleMapper.class);
    }

    //===================   service方法   =====================

    public List<ProfessionalTitle> selectAll() throws IOException {
        List<ProfessionalTitle> list = getMapper().selectAll();
        SqlSessions.closeCurrent();
        return list;
    }

    public ProfessionalTitle getById(Integer id) throws IOException {
        ProfessionalTitle professionalTitle = getMapper().getById(id);
        SqlSessions.closeCurrent();
        return professionalTitle;
    }

    public ProfessionalTitle getByName(String name) throws IOException {
        ProfessionalTitle professionalTitle = getMapper().getByName(name);
        SqlSessions.closeCurrent();
        return professionalTitle;
    }
}
