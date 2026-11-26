package com.hospital.service;

import com.hospital.model.entity.Doctor;
import com.hospital.model.query.DoctorCriteria;
import com.hospital.model.query.PageRequest;
import com.hospital.model.view.ConsultationSummary;
import com.hospital.model.view.PageResult;
import com.hospital.model.view.ScheduleSummary;
import com.hospital.persistence.SqlSessions;
import java.math.BigDecimal;
import java.util.List;
import org.apache.commons.codec.digest.DigestUtils;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import static org.junit.Assert.*;
import static org.junit.Assume.assumeTrue;

/** Read-only checks against the initialized local demonstration database. */
public class CatalogIntegrationTest {
    @Before
    public void requireExplicitLocalDatabaseOptIn() {
        assumeTrue(Boolean.getBoolean("hospital.integration"));
    }

    @After
    public void closeSessions() { SqlSessions.closeAll(); }

    private DoctorCriteria criteria(String jobNumber, BigDecimal minimumFee) {
        return new DoctorCriteria(null, jobNumber, 0, 0, minimumFee, BigDecimal.valueOf(-1));
    }

    @Test
    public void doctorFiltersReturnTheMatchingCountAndRecords() {
        PageResult<Doctor> doctors = new CatalogService().findDoctors(
                criteria("10001", BigDecimal.valueOf(-1)), new PageRequest(1, 5));
        assertEquals(1, doctors.getTotalCount());
        assertEquals("10001", doctors.getItems().get(0).getJobNumber());
        assertTrue(new CatalogService().findDoctors(criteria(null, BigDecimal.valueOf(1000000)),
                new PageRequest(1, 5)).getItems().isEmpty());
    }

    @Test
    public void joinedScheduleAndHistoryColumnsPopulateRenamedViewProperties() {
        PageResult<ScheduleSummary> result = new CatalogService().findSchedules(
                criteria(null, BigDecimal.valueOf(-1)), null, new PageRequest(1, 5));
        assertTrue(result.getTotalCount() > 0);
        ScheduleSummary schedule = result.getItems().get(0);
        assertNotNull(schedule.getDoctorName());
        assertNotNull(schedule.getDoctorAvatar());
        assertNotNull(schedule.getProfessionalTitleName());
        assertNotNull(schedule.getScheduledAt());
        assertNotNull(schedule.getAvailableSlots());
        List<ConsultationSummary> history = new ConsultationService().getConsultationList(1, null, null);
        assertFalse(history.isEmpty());
        assertNotNull(history.get(0).getConsultedAt());
        assertNotNull(history.get(0).getRegistrationFee());
    }

    @Test
    public void allThreeDemoRolesAuthenticateThroughRenamedServices() throws Exception {
        AuthenticationService authentication = new AuthenticationService();
        String passwordHash = DigestUtils.md5Hex("Demo123!");
        assertTrue(authentication.login("admin", passwordHash, "3"));
        assertTrue(authentication.login("10001", passwordHash, "2"));
        assertTrue(authentication.login("110101199001011234", passwordHash, "1"));
        assertFalse(authentication.login("admin", DigestUtils.md5Hex("wrong"), "3"));
    }
}
