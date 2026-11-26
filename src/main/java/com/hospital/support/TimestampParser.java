package com.hospital.support;

import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class TimestampParser {
    public static Timestamp convertStringToTimestamp(String creationTimeValue) throws ParseException {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        Date parsedDate = dateFormat.parse(creationTimeValue);
        return new Timestamp(parsedDate.getTime());
    }
}