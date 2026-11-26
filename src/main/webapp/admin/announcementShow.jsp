<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<head>
    <title>公告详情</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            padding: 20px;
        }
        .panel {
            width: 60%;
            margin: 50px auto;
            background-color: #fff;
            border: 1px solid #ccc;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            padding: 20px;
        }
        .panel p {
            margin-bottom: 10px;
            font-size: 16px;
            white-space: pre-line; /* 自动处理换行符 */
        }
        .panel .title {
            font-size: 24px;
            font-weight: bold;
            color: #333;
        }
        .panel .info {
            font-size: 14px;
            color: #666;
        }
         .panel {
             /* 限制宽度，适应实际布局 */
             max-width: 100%;
             /* 添加滚动条，防止内容过长时溢出 */
             overflow-x: auto;
         }
        .pre-content {
            font-size: 1.2em;   /* 设置字体大小 */
            white-space: pre-wrap; /* 保留换行符 */
        }
    </style>
</head>
<body>
<div class="panel">
        <p class="title">${announcement.title}</p>
        <p class="info">发布时间：${announcement.creation_time}</p>
        <p class="info">发布者：${announcement.creator}</p>
        <pre class="pre-content">${announcement.content}</pre>
</div>
</body>
</html>