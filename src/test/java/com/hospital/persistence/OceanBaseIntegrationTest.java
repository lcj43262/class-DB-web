package com.hospital.persistence;

import com.hospital.model.entity.Patient;
import com.hospital.persistence.mapper.PatientMapper;
import com.hospital.service.AppointmentService;
import com.hospital.service.ConsultationService;
import com.hospital.service.DepartmentService;
import com.hospital.service.DoctorService;
import com.hospital.service.DoctorScheduleService;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import org.apache.ibatis.session.SqlSession;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import static org.junit.Assert.*;
import static org.junit.Assume.assumeTrue;

/** Opt-in checks against the course OceanBase container. */
public class OceanBaseIntegrationTest {
    @Before
    public void requireLocalDatabase() { assumeTrue(Boolean.getBoolean("hospital.integration")); }

    @After
    public void closeSessions() { SqlSessions.closeAll(); }

    @Test
    public void jdbcConnectionReachesOceanBaseAndAllBusinessTables() throws Exception {
        Connection connection = SqlSessions.current().open().getConnection();
        try (Statement query = connection.createStatement(); ResultSet version = query.executeQuery("SELECT VERSION()")) {
            assertTrue(version.next());
            assertTrue(version.getString(1), version.getString(1).toLowerCase(java.util.Locale.ROOT).contains("oceanbase"));
        }
        for (String table : new String[]{"admins", "patients", "doctors", "departments", "professional_titles",
                "doctor_schedule", "appointments", "consultation", "hospitalization", "announcement"}) {
            try (Statement query = connection.createStatement(); ResultSet count = query.executeQuery("SELECT COUNT(*) FROM " + table)) {
                assertTrue(table, count.next());
            }
        }
    }

    @Test
    public void pagedBusinessListsExecuteAgainstOceanBase() {
        assertTrue(new AppointmentService().list(1, 6).getTotal() > 0);
        assertTrue(new ConsultationService().list(1, 6).getTotal() > 0);
        assertTrue(new DepartmentService().list(1, 6).getTotal() > 0);
        assertTrue(new DoctorService().list(1, 6).getTotal() > 0);
        assertTrue(new DoctorScheduleService().list(1, 6).getTotal() > 0);
    }

    @Test
    public void patientInsertUpdateAndRollbackUseOceanBaseWithoutLeavingTestRows() throws Exception {
        SqlSession session = SqlSessions.current().open();
        Connection connection = session.getConnection();
        connection.setAutoCommit(false);
        String account = "OB-TEST-" + System.nanoTime();
        try {
            Patient patient = new Patient();
            patient.setIdCardNumber(account);
            patient.setPassword("test-only-hash");
            patient.setName("数据库连接测试");
            patient.setBalance(BigDecimal.ZERO);
            PatientMapper patients = session.getMapper(PatientMapper.class);
            patients.addPatient(patient);
            assertNotNull(patients.getByIdCardNumber(account).getPatientId());
            patients.recharge(account, new BigDecimal("12.34"));
            assertEquals(0, new BigDecimal("12.34").compareTo(patients.getByIdCardNumber(account).getBalance()));
        } finally {
            connection.rollback();
            connection.setAutoCommit(true);
            session.clearCache();
        }
        assertNull(session.getMapper(PatientMapper.class).getByIdCardNumber(account));
    }
}
