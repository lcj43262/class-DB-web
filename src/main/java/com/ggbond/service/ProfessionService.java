package com.ggbond.service;

import com.ggbond.mapper.ProfessionMapper;
import com.ggbond.pojo.ProfessionalTitle;
import com.ggbond.utils.DBUtils;

import java.io.IOException;
import java.util.List;

public class ProfessionService {
    private ProfessionMapper getMapper(){
        return  DBUtils.createDbUtils().getSQLSession().getMapper(ProfessionMapper.class);
    }

    //===================   service方法   =====================

    public List<ProfessionalTitle> selectAll() throws IOException {
        List<ProfessionalTitle> list = getMapper().selectAll();
        DBUtils.closeSQLSession();
        return list;
    }

    public ProfessionalTitle getById(Integer id) throws IOException {
        ProfessionalTitle professionalTitle = getMapper().getById(id);
        DBUtils.closeSQLSession();
        return professionalTitle;
    }

    public ProfessionalTitle getByName(String name) throws IOException {
        ProfessionalTitle professionalTitle = getMapper().getByName(name);
        DBUtils.closeSQLSession();
        return professionalTitle;
    }
}
