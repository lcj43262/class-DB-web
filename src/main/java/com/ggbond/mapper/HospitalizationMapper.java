package com.ggbond.mapper;

import com.ggbond.pojo.Hospitalization;

import java.util.List;

public interface HospitalizationMapper {
    //全查
    List<Hospitalization> selectHospitalizationAll();
    //增加
    void insertHospitalization(Hospitalization hospitalization);
    //删除
    void deleteHospitalization(Integer hospitalization_id);
}
