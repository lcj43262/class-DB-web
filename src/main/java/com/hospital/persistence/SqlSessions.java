package com.hospital.persistence;

import java.io.IOException;
import java.io.Reader;
import java.util.ArrayDeque;
import java.util.Deque;
import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

/** Request-scoped session tracking for the existing service layer. */
public final class SqlSessions {
    private static final SqlSessions INSTANCE = new SqlSessions();
    private static final SqlSessionFactory SESSION_FACTORY;
    private static final ThreadLocal<Deque<SqlSession>> SESSIONS =
            ThreadLocal.withInitial(ArrayDeque::new);

    static {
        try (Reader configuration = Resources.getResourceAsReader("mybatis-config.xml")) {
            SESSION_FACTORY = new SqlSessionFactoryBuilder().build(configuration);
        } catch (IOException failure) {
            throw new ExceptionInInitializerError(failure);
        }
    }

    private SqlSessions() { }

    public static SqlSessions current() { return INSTANCE; }

    public SqlSession open() {
        SqlSession session = SESSION_FACTORY.openSession(true);
        SESSIONS.get().push(session);
        return session;
    }

    public static void closeCurrent() {
        Deque<SqlSession> sessions = SESSIONS.get();
        if (!sessions.isEmpty()) {
            sessions.pop().close();
        }
        if (sessions.isEmpty()) {
            SESSIONS.remove();
        }
    }

    public static void closeAll() {
        Deque<SqlSession> sessions = SESSIONS.get();
        try {
            while (!sessions.isEmpty()) {
                sessions.pop().close();
            }
        } finally {
            SESSIONS.remove();
        }
    }
}
