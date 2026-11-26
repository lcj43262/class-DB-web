package com.ggbond.service;

import com.ggbond.mapper.AnnouncementMapper;
import com.ggbond.pojo.Announcement;
import com.ggbond.utils.DBUtils;
import org.apache.ibatis.session.SqlSession;

import java.util.List;

public class AnnouncementManageService {

    public List<Announcement> selectAll(){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        AnnouncementMapper announcementMapper = sqlSession.getMapper(AnnouncementMapper.class);
        List<Announcement> announcementList = announcementMapper.selectAll();
        return announcementList;
    }

    public void addAnnouncement(Announcement announcement){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        AnnouncementMapper announcementMapper = sqlSession.getMapper(AnnouncementMapper.class);
        announcementMapper.insertAnnouncement(announcement);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public void editAnnouncement(Announcement announcement){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        AnnouncementMapper announcementMapper = sqlSession.getMapper(AnnouncementMapper.class);
        announcementMapper.updateAnnouncement(announcement);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public void deleteAnnouncement(Integer id){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        AnnouncementMapper announcementMapper = sqlSession.getMapper(AnnouncementMapper.class);
        announcementMapper.deleteAnnouncement(id);
        sqlSession.commit(true);
        sqlSession.close();
    }

    public Announcement selectAnnouncementById(Integer id){
        SqlSession sqlSession = DBUtils.createDbUtils().getSQLSession();
        AnnouncementMapper announcementMapper = sqlSession.getMapper(AnnouncementMapper.class);
        Announcement announcement = announcementMapper.selectAnnouncementById(id);
        return announcement;
    }
}
