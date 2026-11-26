(function () {
    'use strict';
    var frame = document.getElementById('service-frame');
    var navigation = document.querySelectorAll('.workspace-sidebar nav a');
    var currentService = document.getElementById('current-service');
    var observer;

    frame.addEventListener('load', function () {
        if (observer) observer.disconnect();
        var page = frame.contentDocument;
        if (!page || !page.body) return;
        var location = frame.contentWindow.location;
        if (location.pathname.endsWith('/login.jsp')) {
            window.location.replace(location.href);
            return;
        }
        var service = page.querySelector('[data-patient-service]');
        var activeLink;
        navigation.forEach(function (link) {
            var matches = service ? link.dataset.service === service.dataset.patientService
                    : new URL(link.href).pathname === location.pathname;
            if (matches) {
                link.setAttribute('aria-current', 'page');
                activeLink = link;
            } else {
                link.removeAttribute('aria-current');
            }
        });
        var title = activeLink ? activeLink.textContent.trim() : page.title;
        frame.title = title;
        currentService.textContent = title;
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
