package com.hospital.model.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.sql.Timestamp;

/* 公告信息表 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Announcement {
    private Integer announcementId;
    private String title;
    private String content;
    private Timestamp creation_time;
    private String creator;
}
