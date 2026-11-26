package com.hospital.persistence.mapper;

import com.hospital.model.entity.Admin;

public interface AdminMapper {

    Admin getByUsername(String username);
}
