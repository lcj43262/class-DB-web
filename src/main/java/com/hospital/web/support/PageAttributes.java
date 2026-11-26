package com.hospital.web.support;

import com.hospital.model.view.PageResult;
import javax.servlet.http.HttpServletRequest;

/** Keeps the current JSP attribute contract in one place. */
public final class PageAttributes {
    private PageAttributes() { }

    public static void apply(HttpServletRequest request, String listAttribute, PageResult<?> result) {
        request.setAttribute(listAttribute, result.getItems());
        request.setAttribute("pageNum", result.getTotalPages());
        request.setAttribute("pageIndex", result.getPageNumber());
        request.setAttribute("pageNumArr", result.getPageNumbers());
    }
}
