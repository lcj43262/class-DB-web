package com.hospital.web;

import com.hospital.support.PasswordUtils;
import com.hospital.web.support.AdminPeopleViews;
import org.apache.commons.codec.digest.DigestUtils;
import org.junit.Test;
import static org.junit.Assert.*;

public class AdminPeopleViewsTest {
    @Test
    public void queryFindsNamesAccountsAndPhonesIgnoringCaseAndOuterSpaces() {
        assertTrue(AdminPeopleViews.matches(" 医生甲 ", "演示医生甲", "10001", "13800000001"));
        assertTrue(AdminPeopleViews.matches("10001", "演示医生甲", "10001", null));
        assertTrue(AdminPeopleViews.matches("0000001", "演示医生甲", "10001", "13800000001"));
        assertTrue(AdminPeopleViews.matches(" demo ", "Demo", null));
    }

    @Test
    public void emptyQueryShowsAllAndMissingQueryDoesNotMatch() {
        assertTrue(AdminPeopleViews.matches(null, (String) null));
        assertTrue(AdminPeopleViews.matches("  ", "患者"));
        assertFalse(AdminPeopleViews.matches("不存在", "患者", "10001", null));
    }

    @Test
    public void blankEditPasswordKeepsTheExistingLoginCredential() {
        String stored = DigestUtils.md5Hex("ExistingDemo123!");
        assertEquals(stored, PasswordUtils.fromAdminForm("", stored));
        assertEquals(stored, PasswordUtils.fromAdminForm(null, stored));
        assertEquals(DigestUtils.md5Hex("ChangedDemo123!"), PasswordUtils.fromAdminForm("ChangedDemo123!", stored));
    }
}
