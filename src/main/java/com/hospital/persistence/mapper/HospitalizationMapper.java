package com.hospital.persistence.mapper;

import com.hospital.model.entity.Hospitalization;

import java.util.List;

public interface HospitalizationMapper {
    //全查
    List<Hospitalization> selectHospitalizationAll();
    //增加
    void insertHospitalization(Hospitalization hospitalization);
    //删除
    void deleteHospitalization(Integer hospitalization_id);
}
