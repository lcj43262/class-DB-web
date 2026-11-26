package com.hospital.web.patient;

import com.hospital.model.entity.Patient;
import com.hospital.service.PatientService;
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
public class UpdatePatientProfileServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("修改患者信息");
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=utf-8");

        //获取参数
        String idCardNumber = request.getParameter("idCardNumber");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String newPassword = request.getParameter("newPassword");

        String needChangePassword = request.getParameter("needChangePassword");   //null表示不用修改
        String newPasswordHash = null;
        if (needChangePassword != null) {
            String oldPassword = request.getParameter("oldPassword");
            Patient currentPatient = new PatientService().getByIdCardNumber(idCardNumber);
            if (newPassword == null || newPassword.isEmpty() || oldPassword == null
                    || currentPatient == null || !currentPatient.getPassword().equals(DigestUtils.md5Hex(oldPassword))) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid password change.");
                return;
            }
            newPasswordHash = DigestUtils.md5Hex(newPassword);
        }
        System.out.println("修改信息参数："+"["+idCardNumber+"-"+phone+"-"+email+"-"+newPassword+"-"+needChangePassword+"]");


        //获取文件参数（头像）

        String avatar = null;
        Part part = request.getPart("avatar");
        if(part != null && part.getSize()>0){
            part.getSize();//做一个是否上传图片的处理
            String fileName = part.getSubmittedFileName();//获取上传的真实文件名称
            String suffix=fileName.substring(fileName.lastIndexOf("."));//lastIndexOf 从最后一次出现.的位置做截取,得到.jpg
            String newFileName = UUID.randomUUID().toString()+suffix;
            //将文件进行写入到服务器指定位置
            com.hospital.support.UploadUtils.save(getServletContext(), part, newFileName);
            avatar = "/images/uploads/" +newFileName;
        }


        //根据idCard修改信息
        Patient newPatient = new Patient(null,idCardNumber,newPasswordHash,null,avatar,phone,email,null);
        new PatientService().updateProfile(newPatient);
        request.setAttribute("profileSaved", true);

        System.out.println("修改成功");


        //修改session头像的值
        if(avatar!=null)
            request.getSession().setAttribute("avatar",avatar);
        //重新回到页面
        System.out.println("重新回到界面");
        request.getRequestDispatcher("/patient/showBackPatient").forward(request,response);


    }
}
