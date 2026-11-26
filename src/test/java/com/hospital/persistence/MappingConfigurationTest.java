package com.hospital.persistence;

import com.hospital.model.view.ConsultationSummary;
import com.hospital.model.view.ScheduleSummary;
import java.io.Reader;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Set;
import org.apache.ibatis.io.Resources;
import org.apache.ibatis.mapping.ResultMap;
import org.apache.ibatis.mapping.ResultMapping;
import org.apache.ibatis.reflection.DefaultReflectorFactory;
import org.apache.ibatis.reflection.MetaClass;
import org.apache.ibatis.session.Configuration;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.junit.Test;
import static org.junit.Assert.*;

public class MappingConfigurationTest {
    private Configuration configuration() throws Exception {
        try (Reader reader = Resources.getResourceAsReader("mybatis-config.xml")) {
            return new SqlSessionFactoryBuilder().build(reader).getConfiguration();
        }
    }

    @Test
    public void allRenamedMappersLoadAndResultPropertiesHaveSetters() throws Exception {
        Configuration configuration = configuration();
        assertEquals(12, configuration.getMapperRegistry().getMappers().size());
        for (String mapName : configuration.getResultMapNames()) {
            if (!mapName.contains(".")) { continue; }
            ResultMap map = configuration.getResultMap(mapName);
            MetaClass model = MetaClass.forClass(map.getType(), new DefaultReflectorFactory());
            for (ResultMapping column : map.getResultMappings()) {
                assertTrue(map.getId() + ": " + column.getProperty(), model.hasSetter(column.getProperty()));
            }
        }
        String prefix = "com.hospital.persistence.mapper.";
        assertEquals(ScheduleSummary.class, configuration.getResultMap(prefix + "DoctorScheduleMapper.scheduleSummaryMap").getType());
        assertEquals(ConsultationSummary.class, configuration.getResultMap(prefix + "ConsultationMapper.consultationSummaryMap").getType());
    }

    @Test
    public void selectedBusinessStatementsStillMatchTheirJavaMethods() throws Exception {
        Configuration configuration = configuration();
        String prefix = "com.hospital.persistence.mapper.";
        for (String statement : new String[]{"DoctorMapper.selectWithConditions", "DoctorMapper.getCountWithConditions",
                "DoctorScheduleMapper.findSchedules", "DoctorScheduleMapper.getCountWithConditions",
                "ConsultationMapper.getConsultationList", "PatientMapper.updateProfile",
                "LoginMapper.patientLogin", "LoginMapper.doctorLogin", "LoginMapper.adminLogin"}) {
            assertTrue(statement, configuration.hasStatement(prefix + statement));
            String[] parts = statement.split("\\.");
            Class<?> mapper = Class.forName(prefix + parts[0]);
            Set<String> methods = new HashSet<>();
            for (Method method : mapper.getMethods()) { methods.add(method.getName()); }
            assertTrue(statement, methods.contains(parts[1]));
        }
    }
}
