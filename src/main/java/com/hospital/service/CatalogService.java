package com.hospital.service;

import com.hospital.model.entity.Doctor;
import com.hospital.model.query.DoctorCriteria;
import com.hospital.model.query.PageRequest;
import com.hospital.model.view.PageResult;
import com.hospital.model.view.ScheduleSummary;
import com.hospital.persistence.SqlSessions;
import com.hospital.persistence.mapper.DoctorMapper;
import com.hospital.persistence.mapper.DoctorScheduleMapper;
import java.sql.Date;
import java.util.List;
import org.apache.ibatis.session.SqlSession;

/** Coordinates filtered list and count queries for the patient catalogue. */
public class CatalogService {
    public PageResult<Doctor> findDoctors(DoctorCriteria criteria, PageRequest page) {
        try (SqlSession session = SqlSessions.current().open()) {
            DoctorMapper doctors = session.getMapper(DoctorMapper.class);
            List<Doctor> items = doctors.selectWithConditions(criteria.getDoctorName(),
                    criteria.getDepartmentId(), criteria.getProfessionalTitleId(),
                    criteria.getMinimumFee(), criteria.getMaximumFee(), criteria.getJobNumber(),
                    page.getOffset(), page.getPageSize());
            int totalCount = doctors.getCountWithConditions(criteria.getDoctorName(),
                    criteria.getDepartmentId(), criteria.getProfessionalTitleId(),
                    criteria.getMinimumFee(), criteria.getMaximumFee(), criteria.getJobNumber());
            return new PageResult<>(items, totalCount, page);
        }
    }

    public PageResult<ScheduleSummary> findSchedules(DoctorCriteria criteria, Date date, PageRequest page) {
        try (SqlSession session = SqlSessions.current().open()) {
            DoctorScheduleMapper schedules = session.getMapper(DoctorScheduleMapper.class);
            List<ScheduleSummary> items = schedules.findSchedules(criteria.getDoctorName(),
                    criteria.getDepartmentId(), criteria.getProfessionalTitleId(),
                    criteria.getMinimumFee(), criteria.getMaximumFee(), date,
                    page.getOffset(), page.getPageSize());
            int totalCount = schedules.getCountWithConditions(criteria.getDoctorName(),
                    criteria.getDepartmentId(), criteria.getProfessionalTitleId(),
                    criteria.getMinimumFee(), criteria.getMaximumFee(), date);
            return new PageResult<>(items, totalCount, page);
        }
    }
}
