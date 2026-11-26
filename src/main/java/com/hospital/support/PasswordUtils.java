package com.hospital.support;

import org.apache.commons.codec.digest.DigestUtils;

public final class PasswordUtils {
    private PasswordUtils() { }

    /** Keep an unchanged stored hash; hash a newly entered password once. */
    public static String fromAdminForm(String submitted, String existingHash) {
        if (existingHash != null && (submitted == null || submitted.isEmpty() || existingHash.equals(submitted))) {
            return existingHash;
        }
        return DigestUtils.md5Hex(submitted == null ? "" : submitted);
    }
}
