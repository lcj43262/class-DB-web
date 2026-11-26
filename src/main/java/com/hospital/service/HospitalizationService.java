package com.hospital.service;

import com.hospital.persistence.mapper.HospitalizationMapper;
import com.hospital.model.entity.Hospitalization;
import com.hospital.persistence.SqlSessions;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class HospitalizationService {
    public List<Hospitalization> selectAll(){
        SqlSession session=SqlSessions.current().open();
        HospitalizationMapper patientMapper= session.getMapper(HospitalizationMapper.class);
        List<Hospitalization> hospitalizationList=patientMapper.selectHospitalizationAll();
        return hospitalizationList;
    }

    public void insertHospitalization(Hospitalization hospitalization) {
        SqlSession session = SqlSessions.current().open();
        HospitalizationMapper hospitalizationMapper = session.getMapper(HospitalizationMapper.class);
        hospitalizationMapper.insertHospitalization(hospitalization);
        session.commit();
        session.close();
    }

    public void deleteHospitalization(Integer hospitalization_id) {
        SqlSession session = SqlSessions.current().open();
        HospitalizationMapper hospitalizationMapper = session.getMapper(HospitalizationMapper.class);
        hospitalizationMapper.deleteHospitalization(hospitalization_id);
        session.commit();
        session.close();
    }

}
