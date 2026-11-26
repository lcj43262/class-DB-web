(function () {
    'use strict';
    var dialog = document.getElementById('delete-person-dialog');
    if (dialog) {
        var deletion;
        var deleting = false;
        document.querySelectorAll('.people-delete').forEach(function (button) {
            button.addEventListener('click', function () {
                deletion = button.dataset.deleteUrl;
                document.getElementById('delete-person-name').textContent = button.dataset.personName;
                document.getElementById('delete-person-account').textContent = button.dataset.personAccount;
                dialog.showModal();
            });
        });
        document.getElementById('cancel-person-delete').addEventListener('click', function () { dialog.close(); });
        document.getElementById('confirm-person-delete').addEventListener('click', function () {
            if (deleting || !deletion) return;
            deleting = true;
            this.disabled = true;
            this.textContent = '正在删除…';
            window.location.assign(deletion);
        });
    }
    var form = document.getElementById('person-form');
    if (!form) return;
    var input = document.getElementById('person-avatar');
    var preview = document.getElementById('person-avatar-preview');
    var original = preview.getAttribute('src');
    var objectUrl;
    input.addEventListener('change', function () {
        if (objectUrl) URL.revokeObjectURL(objectUrl);
        objectUrl = null;
        var file = input.files[0];
        input.setCustomValidity('');
        var validFile = file && ['image/jpeg', 'image/png', 'image/webp'].includes(file.type) && file.size <= 10 * 1024 * 1024;
        if (file && !validFile) {
            input.setCustomValidity('请选择不超过 10 MB 的 JPG、PNG 或 WebP 图片。');
            input.reportValidity();
        }
        if (validFile) {
            objectUrl = URL.createObjectURL(file);
            preview.src = objectUrl;
            preview.hidden = false;
        } else {
            preview.hidden = !original;
            if (original) preview.src = original;
        }
    });
    window.addEventListener('pagehide', function () { if (objectUrl) URL.revokeObjectURL(objectUrl); });
    var submitting = false;
    var submit = form.querySelector('button[type="submit"]');
    var label = submit.textContent;
    var message = document.getElementById('person-form-message');
    form.addEventListener('submit', function (event) {
        if (submitting || !form.reportValidity()) {
            event.preventDefault();
            return;
        }
        submitting = true;
        submit.disabled = true;
        submit.textContent = '正在保存…';
        message.textContent = '正在保存资料，请等待返回列表。';
        message.hidden = false;
    });
    window.addEventListener('pageshow', function () {
        submitting = false;
        submit.disabled = false;
        submit.textContent = label;
        message.hidden = true;
    });
}());
