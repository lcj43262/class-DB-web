(() => {
    'use strict';
    const form = document.getElementById('login-form');
    const context = form.dataset.context;
    const account = document.getElementById('username');
    const accountLabel = document.getElementById('account-label');
    const captcha = document.getElementById('captcha');
    const captchaImage = document.getElementById('captcha-image');
    const message = document.getElementById('login-message');
    const submit = document.getElementById('login-submit');
    let submitting = false;

    function refreshCaptcha() {
        captchaImage.src = context + '/backend/captServlet?t=' + Date.now();
        captcha.value = '';
    }

    function showMessage(text, success) {
        message.textContent = text;
        message.classList.toggle('success', success);
        message.hidden = false;
    }

    document.getElementById('refresh-captcha').addEventListener('click', refreshCaptcha);
    form.querySelectorAll('input[name="identity"]').forEach(role => {
        role.addEventListener('change', () => {
            const labels = { '1': '身份证号', '2': '医生工号', '3': '管理账号' };
            accountLabel.textContent = labels[role.value];
            account.placeholder = '请输入' + labels[role.value];
            message.hidden = true;
        });
    });

    form.addEventListener('submit', async event => {
        event.preventDefault();
        if (submitting || !form.reportValidity()) return;
        submitting = true;
        submit.disabled = true;
        submit.textContent = '正在登录…';
        message.hidden = true;
        const role = form.elements.identity.value;
        const body = new URLSearchParams({
            username: account.value.trim(),
            password: form.elements.password.value,
            code: captcha.value.trim(),
            identity: role
        });
        try {
            const response = await fetch(form.action, {
                method: 'POST', credentials: 'same-origin', body,
                headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' }
            });
            if (!response.ok) throw new Error('request-failed');
            const result = (await response.text()).trim();
            if (result === 'true') {
                showMessage('登录成功，正在进入系统…', true);
                const destinations = { '1': '/patient/index.jsp', '2': '/doctor/doctorIndex.jsp', '3': '/admin/adminIndex.jsp' };
                window.location.assign(context + destinations[role]);
                return;
            }
            showMessage(result || '登录失败，请检查账号和密码。', false);
            refreshCaptcha();
            captcha.focus();
        } catch (error) {
            showMessage('暂时无法登录，请检查连接后重试。', false);
            refreshCaptcha();
        }
        submitting = false;
        submit.disabled = false;
        submit.textContent = '登录';
    });
})();
