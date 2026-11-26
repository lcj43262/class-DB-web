package com.hospital.model.query;

/** One-based page number and its corresponding SQL offset. */
public final class PageRequest {
    private final int pageNumber;
    private final int pageSize;

    public PageRequest(int pageNumber, int pageSize) {
        if (pageNumber < 1 || pageSize < 1) {
            throw new IllegalArgumentException("Page number and page size must be positive.");
        }
        Math.multiplyExact(pageNumber - 1, pageSize);
        this.pageNumber = pageNumber;
        this.pageSize = pageSize;
    }

    public int getPageNumber() { return pageNumber; }
    public int getPageSize() { return pageSize; }
    public int getOffset() { return (pageNumber - 1) * pageSize; }
}
