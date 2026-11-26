package com.ggbond.mapper;

import com.ggbond.pojo.ProfessionalTitle;

import java.util.List;

public interface ProfessionMapper {
    List<ProfessionalTitle> selectAll();
    ProfessionalTitle getById(Integer id);
    ProfessionalTitle getByName(String name);
}
