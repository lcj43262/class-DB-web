<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>修改医生</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/pintuer.css">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
    <script src="<%=request.getContextPath()%>/js/jquery.js"></script>
    <script src="<%=request.getContextPath()%>/js/pintuer.js"></script>
    <style>
        #preview {
            width: 100px; /* 调整为你需要的宽度 */
            height: 100px; /* 调整为你需要的高度 */
            border: 1px solid #ddd;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 10px; /* 与其他表单元素的间距 */
        }
        #preview img {
            max-width: 100%;
            max-height: 100%;
        }

        @media print {
            .hide-if-empty {
                display: none;
            }
        }
    </style>
</head>
<body>
<div class="panel admin-panel">
    <div class="panel-head"><strong><span class="icon-pencil-square-o"></span> 修改医生</strong></div>
    <div class="body-content">
        <form method="post" class="form-x" action="<%=request.getContextPath()%>/admin/doctorEdit" enctype="multipart/form-data">
            <input type="hidden" name="id" value="${id}"/>
            <div class="form-group">
                <div class="label">
                    <label>工号：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="jobNumber" value="${doctor.jobNumber}" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label>密码：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="password" value="${doctor.password}" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label>姓名：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="name" value="${doctor.name}" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group" >
                <div class="label">
                    <label>头像上传：</label>
                </div>
                <div class="field">
                    <input type="file" name="avatarFile" id="fileInput" />
                    <div class="tips">请选择头像文件</div>
                    <div id="preview">
                        <img id="previewImage" src="<%=request.getContextPath()%>${doctor.avatar}" width="100" height="100" alt="Patient Avatar">
                    </div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label>电话：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="phone" value="${doctor.phone}" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label>邮箱：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="email" value="${doctor.email}" />
                    <div class="tips"></div>
                </div>
            </div>
            <div class="form-group">
                <div class="label">
                    <label>简介：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="introduction" value="${doctor.introduction}" />
                    <div class="tips"></div>
                </div>
            </div>
            <div class="form-group">
                <div class="label">
                    <label>挂号费：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="registrationFee" value="${doctor.registrationFee}" />
                    <div class="tips"></div>
                </div>
            </div>

            <div class="form-group">
                <div class="label">
                    <label>所属部门标识符：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="departmentId" value="${doctor.departmentId}" />
                    <div class="tips"></div>
                </div>
            </div>
            <div class="form-group">
                <div class="label">
                    <label>职称标识符：</label>
                </div>
                <div class="field">
                    <input type="text" class="input" name="professionalTitleId" value="${doctor.professionalTitleId}" />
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

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const fileInput = document.getElementById('fileInput');
        const previewImage = document.getElementById('previewImage');

        fileInput.addEventListener('change', function() {
            const file = fileInput.files[0];
            if (file) {
                const reader = new FileReader();

                reader.onload = function(e) {
                    previewImage.src = e.target.result;
                }

                reader.readAsDataURL(file);
            } else {
                previewImage.src = '';
            }
        });
    });
</script>
</body>
</html>
