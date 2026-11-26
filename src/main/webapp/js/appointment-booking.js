(function () {
    'use strict';
    var context = document.querySelector('.schedule-page').dataset.context;
    var dialog = document.getElementById('booking-dialog');
    var form = document.getElementById('booking-confirmation');
    var submit = document.getElementById('booking-submit');
    var error = document.getElementById('booking-error');
    var feedback = document.getElementById('booking-feedback');
    var selected;
    var busy = false;

    document.querySelectorAll('.booking-trigger').forEach(function (button) {
        button.addEventListener('click', function () {
            selected = button;
            form.reset();
            error.hidden = true;
            submit.disabled = false;
            document.getElementById('booking-doctor').textContent = button.dataset.doctor;
            document.getElementById('booking-department').textContent = button.dataset.department;
            document.getElementById('booking-time').textContent = button.dataset.time;
            document.getElementById('booking-fee').textContent = Number(button.dataset.fee).toFixed(2) + ' 元';
            dialog.showModal();
        });
    });
    dialog.querySelectorAll('.dialog-close').forEach(function (button) {
        button.addEventListener('click', function () { if (!busy) dialog.close(); });
    });
    dialog.addEventListener('cancel', function (event) { if (busy) event.preventDefault(); });

    async function post(path, values) {
        var response = await fetch(context + path, {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8'},
            body: new URLSearchParams(values),
            credentials: 'same-origin'
        });
        if (!response.ok || response.redirected) throw new Error('请求未完成');
        return (await response.text()).trim();
    }

    form.addEventListener('submit', async function (event) {
        event.preventDefault();
        if (busy || !selected || selected.disabled) return;
        busy = true;
        submit.disabled = true;
        submit.textContent = '正在提交…';
        error.hidden = true;
        form.querySelectorAll('input, .dialog-close').forEach(function (control) { control.disabled = true; });
        var useBalance = form.elements.payment.value === 'balance';
        var bookingStarted = false;
        var deductionStarted = false;
        try {
            if (useBalance) {
                deductionStarted = true;
                var deducted = await post('/patient/recharge', {amount: selected.dataset.fee, deduction: 'true'});
                if (deducted !== 'true') {
                    if (deducted !== 'false') throw new Error('扣费结果未知');
                    deductionStarted = false;
                    error.textContent = '账户余额不足，请选择窗口缴费，或前往“我的账户”充值。';
                    error.hidden = false;
                    return;
                }
            }
            bookingStarted = true;
            var result = await post('/patient/makeAppointment', {scheduleId: selected.dataset.scheduleId});
            if (result !== '') throw new Error('预约结果未知');
            selected.disabled = true;
            selected.textContent = '已预约';
            dialog.close();
            feedback.textContent = useBalance ? '预约成功，已使用账户余额缴费。请按预约时间就诊。' : '预约成功。请于就诊前到医院窗口完成缴费，并按预约时间就诊。';
            feedback.hidden = false;
            feedback.focus();
        } catch (failure) {
            // Payment and booking use separate endpoints, so never retry automatically.
            if (bookingStarted || deductionStarted) {
                selected.disabled = true;
                selected.textContent = '请核对记录';
                error.textContent = useBalance ? '未能确认预约结果。请先核对账户余额和预约记录，避免重复扣费；如已扣费但未生成预约，请联系管理员。' : '未能确认预约结果，请联系管理员核对预约记录后再试。';
            } else {
                error.textContent = '暂时无法提交预约，请稍后再试。';
            }
            error.hidden = false;
        } finally {
            busy = false;
            submit.disabled = selected.disabled;
            submit.textContent = '确认预约';
            form.querySelectorAll('input, .dialog-close').forEach(function (control) { control.disabled = false; });
        }
    });
}());
