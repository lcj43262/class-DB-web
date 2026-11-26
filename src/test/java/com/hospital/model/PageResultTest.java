package com.hospital.model;

import com.hospital.model.query.PageRequest;
import com.hospital.model.view.PageResult;
import java.util.Arrays;
import java.util.Collections;
import org.junit.Test;
import static org.junit.Assert.*;

public class PageResultTest {
    @Test
    public void lastPartialPageKeepsOneBasedNavigationAndSqlOffset() {
        PageRequest page = new PageRequest(3, 5);
        PageResult<String> result = new PageResult<>(Arrays.asList("doctor-11"), 11, page);
        assertEquals(10, page.getOffset());
        assertEquals(3, result.getTotalPages());
        assertArrayEquals(new Integer[]{1, 2, 3}, result.getPageNumbers());
        assertEquals(3, result.getPageNumber());
    }

    @Test
    public void emptyResultDoesNotInventANavigationPage() {
        PageResult<String> result = new PageResult<>(Collections.emptyList(), 0, new PageRequest(1, 5));
        assertEquals(0, result.getTotalPages());
        assertEquals(0, result.getPageNumbers().length);
    }

    @Test(expected = IllegalArgumentException.class)
    public void zeroPageCannotProduceANegativeSqlOffset() { new PageRequest(0, 5); }

    @Test(expected = ArithmeticException.class)
    public void oversizedPageCannotOverflowSqlOffset() { new PageRequest(Integer.MAX_VALUE, 5); }
}
