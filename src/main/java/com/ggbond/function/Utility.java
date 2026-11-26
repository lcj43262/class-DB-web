package com.ggbond.function;

import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class Utility {
    public static Timestamp convertStringToTimestamp(String sCreateTime) throws ParseException {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        Date parsedDate = dateFormat.parse(sCreateTime);
        return new Timestamp(parsedDate.getTime());
    }
}