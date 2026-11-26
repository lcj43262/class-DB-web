package com.ggbond.service;

import com.ggbond.mapper.HospitalizationMapper;
import com.ggbond.pojo.Hospitalization;
import com.ggbond.utils.DBUtils;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class HospitalizationService {
    public List<Hospitalization> selectAll(){
        SqlSession sqlSession=DBUtils.createDbUtils().getSQLSession();
        HospitalizationMapper patientMapper= sqlSession.getMapper(HospitalizationMapper.class);
        List<Hospitalization> hospitalizationList=patientMapper.selectHospitalizationAll();
        return hospitalizationList;
    }

    public void insertHospitalization(Hospitalization hospitalization) {
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        HospitalizationMapper hospitalizationMapper = sqlSession.getMapper(HospitalizationMapper.class);
        hospitalizationMapper.insertHospitalization(hospitalization);
        sqlSession.commit();
        sqlSession.close();
    }

    public void deleteHospitalization(Integer hospitalization_id) {
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        HospitalizationMapper hospitalizationMapper = sqlSession.getMapper(HospitalizationMapper.class);
        hospitalizationMapper.deleteHospitalization(hospitalization_id);
        sqlSession.commit();
        sqlSession.close();
    }

}
