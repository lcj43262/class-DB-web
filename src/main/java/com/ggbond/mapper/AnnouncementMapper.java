package com.ggbond.mapper;

import com.ggbond.pojo.Announcement;

import java.util.List;

public interface AnnouncementMapper {

    List<Announcement> selectAll();

    void insertAnnouncement(Announcement announcement);

    void updateAnnouncement(Announcement announcement);

    void deleteAnnouncement(Integer id);

    Announcement selectAnnouncementById(Integer id);
}
