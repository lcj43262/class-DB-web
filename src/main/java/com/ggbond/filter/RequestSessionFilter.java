package com.ggbond.filter;

import com.ggbond.utils.DBUtils;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;

/** Prevent database sessions from leaking or being shared between HTTP threads. */
@WebFilter("/*")
public class RequestSessionFilter implements Filter {
    public void init(FilterConfig config) { }

    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        try {
            chain.doFilter(request, response);
        } finally {
            DBUtils.closeAllSessions();
        }
    }

    public void destroy() { }
}
