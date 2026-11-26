<%@ page import="java.util.Map" %>
<%@ page import="com.hospital.model.entity.Patient" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="com.hospital.service.PatientService" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.model.entity.Doctor" %>
<%@ page import="com.hospital.service.DoctorService" %><%--
  Created by IntelliJ IDEA.
  User: admin
  Date: 2024/7/17
  Time: 17:17
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>

<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>开具医嘱</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
</head>
<body>
<%
    String patientId = request.getParameter("patientId");
    String doctorId = request.getParameter("doctorId");
    request.setAttribute("doctorId",doctorId);
    request.setAttribute("patientId",patientId);



    //获取患者键值对Map<id,name>
    Map<String, String> patientMap = new HashMap<>();
    List<Patient> patients = new PatientService().selectAll();
    for (Patient patient:patients){
        patientMap.put(Integer.toString(patient.getPatientId()),patient.getName());
    }
    request.setAttribute("patientMap", patientMap);



    //医生

    Map<String, String> doctorMap = new HashMap<>();
    List<Doctor> doctors = new DoctorService().selectAll();
    for (Doctor doctor:doctors){
        doctorMap.put(Integer.toString(doctor.getDoctorId()),doctor.getName());
    }
    request.setAttribute("doctorMap", doctorMap);
%>

<div class="panel admin-panel">
    <div class="panel-head"><strong><span class="icon-pencil-square-o"></span> 开具医嘱</strong></div>
    <div class="body-content">

        <form method="post" class="form-x" action="${pageContext.request.contextPath}/backend/updateConsultation">
            <input type="hidden" name="id" value="${id}"/>

            <input type="hidden" value="${appointmentId_write}" name="appointmentId">
            <input type="hidden" value="${patientId}" name="patientId">
            <input type="hidden" value="${doctorId}" name="doctorId">

            <div class="form-group">
                <div class="label">
                    <label >患者姓名:</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="" value="${patientMap.get(patientId)}" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label>医生姓名:</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="" value="${doctorMap.get(doctorId)}" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label>咨询时间:<br>
                        (填写格式:<br>
                        yyyy-mm-dd)
                    </label>
                </div>
                <div class="field">
                    <input type="text" class="input in-time" name="consultationTime" value="" />
                    <div class="tips"></div>
                </div>
            </div>

<%--            <div class="form-group">--%>
<%--                <div class="label">--%>
<%--                    <label>是否挂号:<br>--%>
<%--                        (1：需要  <br>--%>
<%--                        0：不需要)  </label>--%>
<%--                </div>--%>
<%--                <div class="field">--%>
<%--                    <input type="text" class="input" name="isHospitalRegistered" value="" />--%>
<%--                    <div class="tips"></div>--%>
<%--                </div>--%>
<%--            </div>--%>
            <div class="form-group">
                <div class="label">
                    <label>是否挂号:
                    </label>
                </div>
                <div class="field">
                    <select class="input" name="isHospitalRegistered" style="width: 200px;">
                        <option value="1">是</option>
                        <option value="0">否</option>
                    </select>
                    <div class="tips"></div>
                </div>
            </div>


            <div class="form-group">
                <div class="label">
                    <label>是否住院:
                    </label>
                </div>
                <div class="field">
                    <select class="input" name="isHospitalized" style="width: 200px;">
                        <option value="1">是</option>
                        <option value="0">否</option>
                    </select>
                    <div class="tips"></div>
                </div>
            </div>

<%--            <div class="form-group">--%>
<%--                <div class="label">--%>
<%--                    <label>是否需要住院:<br>--%>
<%--                    (1：需要  <br>--%>
<%--                    0：不需要)  </label>--%>
<%--                </div>--%>
<%--                <div class="field">--%>
<%--                    <input type="text" class="input" name="isHospitalized" value="" />--%>
<%--                    <div class="tips"></div>--%>
<%--                </div>--%>
<%--            </div>--%>

            <div class="form-group">
                <div class="label">
                    <label>医嘱:</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="medicalAdviceCase" value="" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label></label>
                </div>
                <div class="field">
                    <button class="button bg-main icon-check-square-o" type="submit"> 提交</button>
                </div>
            </div>
        </form>
    </div>
</div>
</body>

<script>

    function getCurrentDateTime() {
        const now = new Date();
        const year = now.getFullYear();
        console.log('年；'+year)

        const month = String(now.getMonth() + 1).padStart(2, '0');
        console.log('年；'+year)
        const date = String(now.getDate()).padStart(2, '0');
        console.log('年；'+year)
        const hours = String(now.getHours()).padStart(2, '0');
        console.log('年；'+year)
        const minutes = String(now.getMinutes()).padStart(2, '0');
        console.log('年；'+year)
        const seconds = String(now.getSeconds()).padStart(2, '0');
        console.log('年；'+seconds)
        const formatDate = year+'-'+month+'-'+date+' '+hours+':'+minutes+':'+seconds
        return formatDate
    }
    document.querySelector('.in-time').value = getCurrentDateTime()

</script>
</html>


