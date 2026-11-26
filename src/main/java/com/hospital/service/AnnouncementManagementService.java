package com.hospital.service;

import com.hospital.persistence.mapper.AnnouncementMapper;
import com.hospital.model.entity.Announcement;
import com.hospital.persistence.SqlSessions;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class AnnouncementManagementService {

    public List<Announcement> selectAll(){
        SqlSession session = SqlSessions.current().open();
        AnnouncementMapper announcementMapper = session.getMapper(AnnouncementMapper.class);
        List<Announcement> announcementList = announcementMapper.selectAll();
        return announcementList;
    }

    public void addAnnouncement(Announcement announcement){
        SqlSession session = SqlSessions.current().open();
        AnnouncementMapper announcementMapper = session.getMapper(AnnouncementMapper.class);
        announcementMapper.insertAnnouncement(announcement);
        session.commit(true);
        session.close();
    }

    public void editAnnouncement(Announcement announcement){
        SqlSession session = SqlSessions.current().open();
        AnnouncementMapper announcementMapper = session.getMapper(AnnouncementMapper.class);
        announcementMapper.updateAnnouncement(announcement);
        session.commit(true);
        session.close();
    }

    public void deleteAnnouncement(Integer id){
        SqlSession session = SqlSessions.current().open();
        AnnouncementMapper announcementMapper = session.getMapper(AnnouncementMapper.class);
        announcementMapper.deleteAnnouncement(id);
        session.commit(true);
        session.close();
    }

    public Announcement selectAnnouncementById(Integer id){
        SqlSession session = SqlSessions.current().open();
        AnnouncementMapper announcementMapper = session.getMapper(AnnouncementMapper.class);
        Announcement announcement = announcementMapper.selectAnnouncementById(id);
        return announcement;
    }
}
