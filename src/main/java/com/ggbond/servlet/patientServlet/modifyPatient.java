package com.ggbond.servlet.patientServlet;

import com.ggbond.pojo.Patient;
import com.ggbond.service.PatientService;
import org.apache.commons.codec.digest.DigestUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.UUID;

@MultipartConfig
@WebServlet(value = {"/patient/modifyPatient"})
public class modifyPatient extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("修改患者信息");
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=utf-8");

        //获取参数
        String idCardNumber = req.getParameter("idCardNumber");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");
        String newPassword = req.getParameter("newPassword");

        String needChangePassword = req.getParameter("needChangePassword");   //null表示不用修改
        String newPassword_H5 = null;
        if (needChangePassword != null) {
            String oldPassword = req.getParameter("oldPassword");
            Patient currentPatient = new PatientService().getByIdCardNumber(idCardNumber);
            if (newPassword == null || newPassword.isEmpty() || oldPassword == null
                    || currentPatient == null || !currentPatient.getPassword().equals(DigestUtils.md5Hex(oldPassword))) {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid password change.");
                return;
            }
            newPassword_H5 = DigestUtils.md5Hex(newPassword);
        }
        System.out.println("修改信息参数："+"["+idCardNumber+"-"+phone+"-"+email+"-"+newPassword+"-"+needChangePassword+"]");


        //获取文件参数（头像）

        String avatar = null;
        Part part = req.getPart("avatar");
        if(part != null && part.getSize()>0){
            part.getSize();//做一个是否上传图片的处理
            String fileName = part.getSubmittedFileName();//获取上传的真实文件名称
            String suffix=fileName.substring(fileName.lastIndexOf("."));//lastIndexOf 从最后一次出现.的位置做截取,得到.jpg
            String newFileName = UUID.randomUUID().toString()+suffix;
            //将文件进行写入到服务器指定位置
            com.ggbond.utils.UploadUtils.save(getServletContext(), part, newFileName);
            avatar = "/images/uploads/" +newFileName;
        }


        //根据idCard修改信息
        Patient newPatient = new Patient(null,idCardNumber,newPassword_H5,null,avatar,phone,email,null);
        new PatientService().modifyPatient(newPatient);

        System.out.println("修改成功");


        //修改session头像的值
        if(avatar!=null)
            req.getSession().setAttribute("avatar",avatar);
        //重新回到页面
        System.out.println("重新回到界面");
        req.getRequestDispatcher("/patient/showBackPatient").forward(req,resp);


    }
}
