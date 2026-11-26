(function () {
    'use strict';
    var form = document.getElementById('doctor-account-form');
    var isPassword = form.dataset.kind === 'password';
    var message = form.querySelector('.settings-message');
    var submit = form.querySelector('button[type="submit"]');
    var label = submit.textContent;
    var busy = false;
    var uncertain = false;
    var imageUrl;
    function showMessage(text, success) {
        message.textContent = text;
        message.classList.toggle('success', success);
        message.hidden = false;
        message.focus();
    }
    if (isPassword) {
        var newPassword = document.getElementById('doctor-new-password');
        var confirmation = document.getElementById('doctor-confirm-password');
        var validatePassword = function () { confirmation.setCustomValidity(newPassword.value === confirmation.value ? '' : '两次输入的新密码不一致。'); };
        newPassword.addEventListener('input', validatePassword);
        confirmation.addEventListener('input', validatePassword);
    } else {
        var image = document.getElementById('doctor-avatar');
        var preview = document.getElementById('doctor-avatar-preview');
        var savedImage = preview.getAttribute('src');
        image.addEventListener('change', function () {
            if (imageUrl) URL.revokeObjectURL(imageUrl);
            imageUrl = null;
            image.setCustomValidity('');
            var file = image.files[0];
            if (file && !['image/jpeg', 'image/png', 'image/webp'].includes(file.type)) {
                image.setCustomValidity('请选择 JPG、PNG 或 WebP 图片。');
                image.reportValidity();
                preview.hidden = !savedImage;
                if (savedImage) preview.src = savedImage;
            } else if (file) {
                imageUrl = URL.createObjectURL(file);
                preview.src = imageUrl;
                preview.hidden = false;
            } else {
                preview.hidden = !savedImage;
                if (savedImage) preview.src = savedImage;
            }
        });
        window.addEventListener('pagehide', function () { if (imageUrl) URL.revokeObjectURL(imageUrl); });
    }
    form.addEventListener('submit', async function (event) {
        event.preventDefault();
        if (busy || uncertain || !form.reportValidity()) return;
        busy = true;
        submit.disabled = true;
        submit.textContent = '正在保存…';
        message.hidden = true;
        var values = new FormData(form);
        var controls = Array.from(form.querySelectorAll('input, textarea')).filter(function (control) { return !control.disabled; });
        controls.forEach(function (control) { control.disabled = true; });
        try {
            var response = await fetch(form.action, {method: 'POST', credentials: 'same-origin', body: values});
            if (!response.ok || response.redirected) throw new Error('保存未确认');
            var page = new DOMParser().parseFromString(await response.text(), 'text/html');
            var savedForm = page.getElementById('doctor-account-form');
            if (!savedForm) throw new Error('保存未确认');
            if (savedForm.dataset.saved !== 'true') {
                var failure = savedForm.querySelector('.settings-message');
                if (!isPassword || !failure || failure.hidden || !failure.textContent.trim()) throw new Error('保存未确认');
                showMessage(failure.textContent.trim(), false);
                return;
            }
            if (isPassword) {
                form.reset();
                confirmation.setCustomValidity('');
                showMessage('登录密码已更新。下次登录请使用新密码。', true);
            } else {
                var updated = page.getElementById('doctor-avatar-preview');
                savedImage = updated && updated.getAttribute('src');
                preview.hidden = !savedImage;
                if (savedImage) preview.src = savedImage;
                form.elements.avatar.value = savedForm.elements.avatar.value;
                image.value = '';
                if (imageUrl) URL.revokeObjectURL(imageUrl);
                imageUrl = null;
                showMessage('个人资料已保存。', true);
            }
        } catch (failure) {
            uncertain = true;
            showMessage('暂时无法确认保存结果，请重新载入并核对后再操作。', false);
        } finally {
            busy = false;
            controls.forEach(function (control) { control.disabled = false; });
            submit.disabled = uncertain;
            submit.textContent = uncertain ? '请先核对结果' : label;
        }
    });
}());
