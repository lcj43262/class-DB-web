package com.ggbond.service;

import com.alibaba.fastjson.JSON;
import com.ggbond.pojo.Doctor;

import javax.print.Doc;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class Test {
    public static void main(String[] args) {
        Date utilDate = new Date(0L);
        System.out.println("utilDate是："+utilDate);


        java.sql.Date sqlDate =new java.sql.Date(utilDate.getTime());
        System.out.println("sqlDate是："+sqlDate);



    }

}
