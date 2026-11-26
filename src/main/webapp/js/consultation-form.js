(function () {
    'use strict';
    var form = document.getElementById('consultation-form');
    if (!form) return;
    var advice = document.getElementById('medical-advice');
    var submit = form.querySelector('button[type="submit"]');
    var message = document.getElementById('consultation-message');
    var submitting = false;

    advice.addEventListener('input', function () {
        advice.setCustomValidity(advice.value.trim() ? '' : '请填写医嘱或诊疗记录。');
    });
    form.addEventListener('submit', function (event) {
        if (submitting) {
            event.preventDefault();
            return;
        }
        if (!advice.value.trim()) {
            event.preventDefault();
            advice.setCustomValidity('请填写医嘱或诊疗记录。');
            advice.reportValidity();
            return;
        }
        submitting = true;
        submit.disabled = true;
        submit.textContent = '正在保存…';
        message.textContent = '正在提交诊疗记录，请等待页面返回。';
        message.hidden = false;
    });
    window.addEventListener('pageshow', function () {
        submitting = false;
        submit.disabled = false;
        submit.textContent = '保存并完成接诊';
        message.hidden = true;
    });
}());
