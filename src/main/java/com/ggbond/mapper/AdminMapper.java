package com.ggbond.mapper;

import com.ggbond.pojo.Admin;

public interface AdminMapper {

    Admin getByUsername(String username);
}
