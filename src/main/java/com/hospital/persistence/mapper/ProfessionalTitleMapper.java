package com.hospital.persistence.mapper;

import com.hospital.model.entity.ProfessionalTitle;

import java.util.List;

public interface ProfessionalTitleMapper {
    List<ProfessionalTitle> selectAll();
    ProfessionalTitle getById(Integer id);
    ProfessionalTitle getByName(String name);
}
