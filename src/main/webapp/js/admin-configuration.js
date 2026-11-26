(function () {
    'use strict';
    var dialog = document.getElementById('configuration-delete');
    var deleteTarget;
    var deleting = false;
    if (dialog) {
        document.querySelectorAll('[data-config-delete]').forEach(function (button) {
            button.addEventListener('click', function () {
                deleteTarget = button.dataset.configDelete;
                document.getElementById('configuration-delete-name').textContent = button.dataset.deleteName;
                dialog.showModal();
            });
        });
        document.getElementById('configuration-delete-cancel').addEventListener('click', function () { dialog.close(); });
        document.getElementById('configuration-delete-confirm').addEventListener('click', function () {
            if (deleting || !deleteTarget) return;
            deleting = true;
            this.disabled = true;
            this.textContent = '正在删除…';
            window.location.assign(deleteTarget);
        });
        window.addEventListener('pageshow', function () {
            deleting = false;
            var confirmButton = document.getElementById('configuration-delete-confirm');
            confirmButton.disabled = false;
            confirmButton.textContent = '确认删除';
            dialog.close();
        });
    }
    var form = document.querySelector('.configuration-form');
    if (!form) return;
    var submit = form.querySelector('button[type="submit"]');
    var message = form.querySelector('.configuration-message');
    var label = submit.textContent;
    var submitting = false;
    form.querySelectorAll('input[required]:not([type="hidden"]), textarea[required]').forEach(function (input) {
        input.addEventListener('input', function () { input.setCustomValidity(input.value.trim() ? '' : '请填写有效内容。'); });
    });
    form.addEventListener('submit', function (event) {
        if (submitting || !form.reportValidity()) { event.preventDefault(); return; }
        submitting = true;
        submit.disabled = true;
        submit.textContent = '正在保存…';
        message.textContent = '正在保存，请等待返回列表。';
        message.hidden = false;
    });
    window.addEventListener('pageshow', function () {
        submitting = false;
        submit.disabled = false;
        submit.textContent = label;
        message.hidden = true;
    });
}());
