(function () {
    'use strict';
    var form = document.getElementById('registration-form');
    var role = document.getElementById('registration-role');
    var doctorFields = document.getElementById('registration-doctor-fields');
    var password = document.getElementById('registration-password');
    var confirmation = document.getElementById('registration-confirm');
    var photo = document.getElementById('registration-photo');
    var message = document.getElementById('registration-message');
    var submit = form.querySelector('button[type="submit"]');
    var busy = false;
    role.addEventListener('change', function () {
        var doctor = role.value === '我是医生';
        doctorFields.disabled = !doctor;
        doctorFields.hidden = !doctor;
        document.getElementById('registration-account-label').textContent = doctor ? '医生工号' : '身份证号';
        message.hidden = true;
    });
    function checkPasswords() { confirmation.setCustomValidity(password.value === confirmation.value ? '' : '两次输入的密码不一致。'); }
    password.addEventListener('input', checkPasswords);
    confirmation.addEventListener('input', checkPasswords);
    photo.addEventListener('change', function () {
        var file = photo.files[0];
        photo.setCustomValidity(file && (!['image/jpeg', 'image/png', 'image/webp'].includes(file.type) || !/\.(jpe?g|png|webp)$/i.test(file.name)) ? '请选择 JPG、PNG 或 WebP 图片。' : '');
    });
    form.addEventListener('submit', async function (event) {
        event.preventDefault();
        if (busy || !form.reportValidity()) return;
        busy = true;
        submit.disabled = true;
        submit.textContent = '正在核对账号…';
        message.hidden = true;
        var body = new URLSearchParams({identity: role.value, jobNumber: form.elements.jobNumber.value});
        var values = Array.from(form.elements).filter(function (element) { return !element.disabled && element !== submit; });
        values.forEach(function (element) { element.disabled = true; });
        var submitted = false;
        try {
            var response = await fetch(form.dataset.availabilityUrl, {method: 'POST', body: body, credentials: 'same-origin'});
            if (!response.ok || response.redirected) throw new Error('查询失败');
            var available = (await response.text()).trim();
            if (available !== 'true' && available !== 'false') throw new Error('查询失败');
            if (available === 'false') {
                message.textContent = '该账号已存在，请检查账号或直接登录。';
                message.hidden = false;
                message.focus();
                return;
            }
            values.forEach(function (element) { element.disabled = false; });
            doctorFields.disabled = role.value !== '我是医生';
            submit.textContent = '正在注册…';
            submitted = true;
            HTMLFormElement.prototype.submit.call(form);
        } catch (failure) {
            message.textContent = '暂时无法核对账号，请稍后重试。';
            message.hidden = false;
            message.focus();
        } finally {
            if (!submitted) {
                values.forEach(function (element) { element.disabled = false; });
                doctorFields.disabled = role.value !== '我是医生';
                busy = false;
                submit.disabled = false;
                submit.textContent = '提交注册';
            }
        }
    });
}());
