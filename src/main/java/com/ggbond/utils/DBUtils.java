package com.ggbond.utils;

import java.io.IOException;
import java.io.Reader;
import java.util.ArrayDeque;
import java.util.Deque;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

//使用方法：
// 1. 先通过DBUtils.createDbUtils()静态方法获取一个单例对象db。
// 2. 通过db.getSQLSession() 获取SQLSession对象sqlSession
// 3. 获取需要的mapper代理对象XxxMapper xxxMapper = sqlSession.getMapper(ProfessionMapper.class);

//链式写法：XxxMapper xxxMapper = DBUtils.createDbUtils().getSQLSession().getMapper(ProfessionMapper.class);
//执行接口方法，操作数据库：xxxMapper.selectAll()

public class DBUtils {
    //mybatis配置文件路径
    private static final String MYBATIS_FILE="mybatis-config.xml";

    //不可实例化 (单利)
    private static DBUtils dbUtils;
    private DBUtils() {}

    // 获取一个单例对象。
    public static DBUtils createDbUtils(){
        if(dbUtils==null){
            dbUtils=new DBUtils();
        }
        return dbUtils;
    }



    //自动执行的代码，获取到SqlSessionFactory对象
    private static Reader reader=null;
    private static final ThreadLocal<Deque<SqlSession>> SESSIONS = ThreadLocal.withInitial(ArrayDeque::new);
    private static SqlSessionFactory ssf=null;

    static{
        try {
            reader=Resources.getResourceAsReader(MYBATIS_FILE);
            ssf = new SqlSessionFactoryBuilder().build(reader);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    //获取SqlSession对象
    public SqlSession getSQLSession(){
        SqlSession session=ssf.openSession(true);
        SESSIONS.get().push(session);
        return session;
    }

    public static void closeSQLSession(){
        Deque<SqlSession> sessions = SESSIONS.get();
        if (!sessions.isEmpty()) {
            sessions.pop().close();
        }
        if (sessions.isEmpty()) {
            SESSIONS.remove();
        }
    }

    public static void closeAllSessions() {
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

