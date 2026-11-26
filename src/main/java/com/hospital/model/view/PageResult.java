package com.hospital.model.view;

import com.hospital.model.query.PageRequest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** Query results and pagination metadata, independent of the servlet API. */
public final class PageResult<T> {
    private final List<T> items;
    private final int totalCount;
    private final PageRequest page;

    public PageResult(List<T> items, int totalCount, PageRequest page) {
        if (totalCount < 0) {
            throw new IllegalArgumentException("Total count must not be negative.");
        }
        this.items = Collections.unmodifiableList(new ArrayList<>(items));
        this.totalCount = totalCount;
        this.page = page;
    }

    public List<T> getItems() { return items; }
    public int getTotalCount() { return totalCount; }
    public int getPageNumber() { return page.getPageNumber(); }
    public int getPageSize() { return page.getPageSize(); }
    public int getTotalPages() {
        return totalCount / page.getPageSize() + (totalCount % page.getPageSize() == 0 ? 0 : 1);
    }

    public Integer[] getPageNumbers() {
        Integer[] numbers = new Integer[getTotalPages()];
        for (int index = 0; index < numbers.length; index++) {
            numbers[index] = index + 1;
        }
        return numbers;
    }
}
