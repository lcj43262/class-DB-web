package com.ggbond.service;

import com.ggbond.pojo.Hospitalization;

import java.io.IOException;
import java.util.List;

public class Test3 {
    public static void main(String[] args) throws IOException {
        List<Hospitalization> list = new HospitalizationService().selectAll();
        System.out.println(list);
    }
}