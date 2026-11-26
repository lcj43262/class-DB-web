(function () {
    'use strict';
    var frame = document.getElementById('management-frame');
    var links = document.querySelectorAll('.management-sidebar nav a');
    var section = document.getElementById('management-section');
    var detail = document.getElementById('management-detail');
    var observer;
    var routes = {
        home: ['/admin/welcome.jsp', '/admin/welcome.html'],
        patients: ['/admin/patientManagement', '/admin/patientAddView', '/admin/patientEditView', '/admin/patientAdd', '/admin/patientEdit', '/admin/getPatients'],
        doctors: ['/admin/doctorManagement', '/admin/doctorAddView', '/admin/doctorEditView', '/admin/doctorAdd', '/admin/doctorEdit', '/patient/getDoctors'],
        departments: ['/rootDepartment', '/Department', '/addDepartment.jsp', '/addDepartment'],
        schedules: ['/admin/scheduleManagement', '/admin/scheduleAddView', '/admin/scheduleEditView', '/admin/scheduleAdd', '/admin/scheduleEdit'],
        announcements: ['/admin/announcementManagement', '/admin/announcementAddView', '/admin/announcementEditView', '/admin/announcementShowView', '/admin/announcementAdd', '/admin/announcementEdit']
    };
    var labels = {
        '/admin/patientAddView': '新增患者', '/admin/patientEditView': '编辑患者',
        '/admin/doctorAddView': '新增医生', '/admin/doctorEditView': '编辑医生',
        '/Department': '二级科室', '/addDepartment.jsp': '新增科室',
        '/admin/scheduleAddView': '新增排班', '/admin/scheduleEditView': '编辑排班',
        '/admin/announcementAddView': '新增公告', '/admin/announcementEditView': '编辑公告',
        '/admin/announcementShowView': '公告详情'
    };

    frame.addEventListener('load', function () {
        if (observer) observer.disconnect();
        var page = frame.contentDocument;
        if (!page || !page.body) return;
        var context = frame.dataset.context;
        var path = frame.contentWindow.location.pathname.slice(context.length);
        var declaredSection = page.querySelector('[data-admin-section]');
        var current;
        links.forEach(function (link) {
            var key = link.dataset.section;
            var matches = declaredSection ? declaredSection.dataset.adminSection === key : routes[key].includes(path);
            if (matches) {
                link.setAttribute('aria-current', 'page');
                current = link;
            } else {
                link.removeAttribute('aria-current');
            }
        });
        section.textContent = current ? current.textContent : '管理页面';
        detail.textContent = labels[path] || '';
        detail.hidden = !labels[path];
        frame.title = labels[path] || section.textContent;
        function resizeFrame() {
            frame.style.height = Math.max(680, page.body.scrollHeight) + 'px';
        }
        resizeFrame();
        if (window.ResizeObserver) {
            observer = new ResizeObserver(resizeFrame);
            observer.observe(page.body);
        }
    });
}());
