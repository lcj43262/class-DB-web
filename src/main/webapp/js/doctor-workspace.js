(function () {
    'use strict';
    var frame = document.getElementById('doctor-frame');
    var links = document.querySelectorAll('.workspace-sidebar nav a');
    var section = document.getElementById('workspace-section');
    var observer;

    frame.addEventListener('load', function () {
        if (observer) observer.disconnect();
        var page = frame.contentDocument;
        if (!page || !page.body) return;
        var service = page.querySelector('[data-doctor-service]');
        var path = frame.contentWindow.location.pathname;
        var current;
        links.forEach(function (link) {
            var matches = service ? link.dataset.service === service.dataset.doctorService
                    : new URL(link.href).pathname === path;
            if (matches) {
                link.setAttribute('aria-current', 'page');
                current = link;
            } else {
                link.removeAttribute('aria-current');
            }
        });
        var title = current ? current.textContent.replace(/^\s*\d+\s*/, '').trim() : page.title;
        section.textContent = title;
        frame.title = title;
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
