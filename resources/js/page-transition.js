const prefetchedUrls = new Set();

function isSafePrefetchTarget(link) {
    if (!link || !link.href) return false;
    if (link.target && link.target !== '_self') return false;
    if (link.hasAttribute('download') || link.hasAttribute('data-no-prefetch')) return false;

    const rawHref = link.getAttribute('href') || '';
    if (!rawHref || rawHref.startsWith('#') || rawHref.startsWith('mailto:') || rawHref.startsWith('tel:')) {
        return false;
    }

    let url;
    try {
        url = new URL(link.href, window.location.href);
    } catch {
        return false;
    }

    if (url.origin !== window.location.origin) return false;
    if (url.pathname === window.location.pathname && url.search === window.location.search) return false;
    if (url.pathname === '/logout' || url.pathname.startsWith('/auth/') || url.pathname.startsWith('/admin/')) return false;

    return true;
}

function prefetchDocument(urlString) {
    if (navigator.connection?.saveData) return;
    if (prefetchedUrls.has(urlString)) return;
    prefetchedUrls.add(urlString);

    const hint = document.createElement('link');
    hint.rel = 'prefetch';
    hint.as = 'document';
    hint.href = urlString;
    document.head.appendChild(hint);
}

// Enable Chromium Speculation Rules for near-instant hover/pointerdown page transitions.
if (HTMLScriptElement.supports && HTMLScriptElement.supports('speculationrules')) {
    const specScript = document.createElement('script');
    specScript.type = 'speculationrules';
    specScript.textContent = JSON.stringify({
        prerender: [
            {
                where: {
                    and: [
                        { href_matches: '/*' },
                        { not: { href_matches: ['/logout', '/auth/*', '/admin/*', '/trip-planner/*'] } },
                        { not: { selector_matches: '[data-no-prefetch], [download], [target]' } },
                    ],
                },
                eagerness: 'moderate',
            },
        ],
    });
    document.head.appendChild(specScript);
}

// Fallback hover/touch/focus prefetch for browsers without Speculation Rules.
const triggerPrefetch = (event) => {
    const link = event.target instanceof Element ? event.target.closest('a[href]') : null;
    if (!isSafePrefetchTarget(link)) return;
    prefetchDocument(link.href);
};

document.addEventListener('pointerenter', triggerPrefetch, { capture: true, passive: true });
document.addEventListener('touchstart', triggerPrefetch, { capture: true, passive: true });
document.addEventListener('focusin', triggerPrefetch, { capture: true, passive: true });

// Lightweight top progress bar so uncached/POST navigations give immediate feedback.
let progressBar = null;
let progressTimer = null;

function showNavProgress() {
    if (progressTimer || progressBar) return;
    progressTimer = window.setTimeout(() => {
        progressTimer = null;
        if (progressBar) return;

        progressBar = document.createElement('div');
        progressBar.setAttribute('data-nav-progress', '');
        progressBar.setAttribute('aria-hidden', 'true');
        progressBar.className = 'pointer-events-none fixed inset-x-0 top-0 z-[9999] h-[2.5px] origin-left bg-gradient-to-r from-[#123B35] via-[#C66A4A] to-[#2E7D6B] transition-transform duration-300 ease-out';
        progressBar.style.transform = 'scaleX(0.18)';
        document.body.appendChild(progressBar);

        requestAnimationFrame(() => {
            if (progressBar) progressBar.style.transform = 'scaleX(0.72)';
        });
    }, 45);
}

function clearNavProgress() {
    if (progressTimer) {
        window.clearTimeout(progressTimer);
        progressTimer = null;
    }
    if (progressBar) {
        progressBar.remove();
        progressBar = null;
    }
}

document.addEventListener('click', (event) => {
    if (event.defaultPrevented || event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
    const link = event.target instanceof Element ? event.target.closest('a[href]') : null;
    if (!isSafePrefetchTarget(link)) return;
    showNavProgress();
});

document.addEventListener('submit', (event) => {
    if (event.defaultPrevented) return;
    const form = event.target instanceof HTMLFormElement ? event.target : null;
    if (!form || form.target) return;
    showNavProgress();
});

window.addEventListener('pageshow', clearNavProgress);
