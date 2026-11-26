(function () {
    'use strict';
    var form = document.querySelector('form[data-settings]');
    if (!form) return;
    var kind = form.dataset.settings;
    var message = form.querySelector('.settings-message');
    var submit = form.querySelector('button[type="submit"]');
    var originalLabel = submit.textContent;
    var busy = false;
    var uncertain = false;
    var changePassword = document.getElementById('change-password');
    var passwordFields = document.getElementById('password-fields');
    var previewUrl;

    function showMessage(text, success) {
        message.textContent = text;
        message.classList.toggle('success', success);
        message.hidden = false;
        message.focus();
    }

    if (kind === 'profile') {
        var newPassword = document.getElementById('new-password');
        var repeatedPassword = document.getElementById('repeat-password');
        function checkPasswords() {
            repeatedPassword.setCustomValidity(changePassword.checked && newPassword.value !== repeatedPassword.value ? '两次输入的新密码不一致。' : '');
        }
        var togglePasswords = function () {
            passwordFields.disabled = !changePassword.checked;
            passwordFields.hidden = !changePassword.checked;
            changePassword.setAttribute('aria-expanded', String(changePassword.checked));
            if (!changePassword.checked) {
                passwordFields.querySelectorAll('input').forEach(function (input) { input.value = ''; });
            }
            checkPasswords();
        };
        changePassword.addEventListener('change', togglePasswords);
        newPassword.addEventListener('input', checkPasswords);
        repeatedPassword.addEventListener('input', checkPasswords);

        var fileInput = document.getElementById('profile-file');
        var avatar = document.getElementById('profile-avatar');
        var savedAvatar = avatar.getAttribute('src');
        fileInput.addEventListener('change', function () {
            if (previewUrl) URL.revokeObjectURL(previewUrl);
            previewUrl = null;
            fileInput.setCustomValidity('');
            var file = fileInput.files[0];
            if (file && !['image/jpeg', 'image/png', 'image/webp'].includes(file.type)) {
                fileInput.setCustomValidity('请选择 JPG、PNG 或 WebP 图片。');
                fileInput.reportValidity();
                avatar.hidden = !savedAvatar;
                if (savedAvatar) avatar.src = savedAvatar;
                return;
            }
            if (file) {
                previewUrl = URL.createObjectURL(file);
                avatar.src = previewUrl;
                avatar.hidden = false;
            } else {
                avatar.hidden = !savedAvatar;
                if (savedAvatar) avatar.src = savedAvatar;
            }
        });
        window.addEventListener('pagehide', function () { if (previewUrl) URL.revokeObjectURL(previewUrl); });
    }

    form.addEventListener('submit', async function (event) {
        event.preventDefault();
        if (busy || uncertain || !form.reportValidity()) return;
        busy = true;
        message.hidden = true;
        submit.disabled = true;
        submit.textContent = '正在提交…';
        var passwordChange = kind === 'profile' && changePassword.checked;
        var values = kind === 'account' ? new URLSearchParams(new FormData(form)) : new FormData(form);
        // Freeze edited values while the request is in flight.
        var controls = Array.from(form.querySelectorAll('input')).filter(function (input) { return !input.disabled; });
        controls.forEach(function (input) { input.disabled = true; });
        var requestStarted = false;
        try {
            requestStarted = true;
            var response = await fetch(form.action, {method: 'POST', body: values, credentials: 'same-origin'});
            if (response.status === 400 && passwordChange) {
                requestStarted = false;
                showMessage('保存失败，请检查当前密码后重试。', false);
                return;
            }
            if (!response.ok || response.redirected) throw new Error('保存未确认');
            var page = new DOMParser().parseFromString(await response.text(), 'text/html');
            var savedForm = page.querySelector('form[data-settings="' + kind + '"][data-saved="true"]');
            if (!savedForm) throw new Error('未收到保存结果');
            if (kind === 'account') {
                var balance = page.getElementById('account-balance');
                if (!balance) throw new Error('未收到余额');
                document.getElementById('account-balance').textContent = balance.textContent;
                form.reset();
                showMessage('充值成功，账户余额已更新。', true);
            } else {
                var photo = page.getElementById('profile-avatar');
                savedAvatar = photo && photo.getAttribute('src');
                avatar.hidden = !savedAvatar;
                if (savedAvatar) avatar.src = savedAvatar;
                if (previewUrl) URL.revokeObjectURL(previewUrl);
                previewUrl = null;
                fileInput.value = '';
                changePassword.checked = false;
                // Restore controls first so the password fieldset can disable its inputs.
                controls.forEach(function (input) { input.disabled = false; });
                togglePasswords();
                controls = controls.filter(function (input) { return !passwordFields.contains(input); });
                showMessage('个人资料已保存。', true);
            }
        } catch (failure) {
            uncertain = requestStarted;
            showMessage(kind === 'account' ? '暂时无法确认充值结果。请刷新账户页面核对余额后再操作，避免重复充值。' : '暂时无法确认保存结果。请重新载入资料核对后再操作。', false);
        } finally {
            busy = false;
            controls.forEach(function (input) { input.disabled = false; });
            submit.disabled = uncertain;
            submit.textContent = uncertain ? '请先核对结果' : originalLabel;
        }
    });
}());
