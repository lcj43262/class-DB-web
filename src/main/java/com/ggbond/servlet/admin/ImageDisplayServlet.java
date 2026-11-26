package com.ggbond.servlet.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

@WebServlet("/admin/imageDisplay")
public class ImageDisplayServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 获取请求中的图片名称参数
        String imageName = request.getParameter("imageName");

        // 检查图片名称是否为空
        if (imageName == null || imageName.isEmpty()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND); // 如果没有图片名称，返回404错误
            return;
        }

        // 构建图片文件的完整路径，这里假设图片存储在指定目录下，可以根据实际情况修改路径
        String imagePath = getServletContext().getRealPath("/images/") + imageName;

        // 读取图片文件
        File imageFile = new File(imagePath);
        if (!imageFile.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND); // 如果图片文件不存在，返回404错误
            return;
        }

        // 设置响应内容类型为图片类型
        String contentType = getServletContext().getMimeType(imageFile.getName());
        if (contentType == null || !contentType.startsWith("image")) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND); // 如果内容类型不是图片，返回404错误
            return;
        }
        response.setContentType(contentType);

        // 输出图片流到响应的输出流
        try (FileInputStream in = new FileInputStream(imageFile)) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = in.read(buffer)) != -1) {
                response.getOutputStream().write(buffer, 0, bytesRead);
            }
        }
    }
}