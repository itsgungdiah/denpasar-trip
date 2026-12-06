<meta name="app-form-errors" content="{{ isset($errors) && $errors->any() ? '1' : '0' }}">
<meta name="app-form-success" content="{{ session()->has('success') || session()->has('status') ? '1' : '0' }}">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&family=Intel+One+Mono:wght@400;500;700&display=swap" media="print" onload="this.media='all'">
<noscript>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&family=Intel+One+Mono:wght@400;500;700&display=swap">
</noscript>
<script>
(() => {
    try {
        const raw = window.sessionStorage.getItem('denpasar-trip:scroll-pos');
        if (!raw) return;
        const saved = JSON.parse(raw);
        window.sessionStorage.removeItem('denpasar-trip:scroll-pos');
        if (!saved || saved.path !== window.location.pathname || typeof saved.y !== 'number' || saved.y <= 0) return;

        window.__restoringScrollY = saved.y;
        if ('scrollRestoration' in window.history) window.history.scrollRestoration = 'manual';
        document.documentElement.style.visibility = 'hidden';

        let userScrolled = false;
        const markUserScroll = () => { userScrolled = true; };

        const applyScroll = () => {
            if (!userScrolled) {
                window.scrollTo({ top: saved.y, behavior: 'instant' });
            }
        };

        const restore = () => {
            applyScroll();
            document.documentElement.style.visibility = '';
            window.setTimeout(applyScroll, 0);
            window.requestAnimationFrame(applyScroll);
            window.addEventListener('wheel', markUserScroll, { passive: true, once: true });
            window.addEventListener('touchstart', markUserScroll, { passive: true, once: true });
            window.addEventListener('keydown', markUserScroll, { passive: true, once: true });
        };

        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', restore, { once: true });
        } else {
            restore();
        }
        window.addEventListener('load', () => {
            applyScroll();
            document.documentElement.style.visibility = '';
        }, { once: true });
        window.setTimeout(() => { document.documentElement.style.visibility = ''; }, 500);
    } catch {
        document.documentElement.style.visibility = '';
    }
})();
</script>
