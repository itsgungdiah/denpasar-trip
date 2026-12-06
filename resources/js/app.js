// Pertahankan data formulir saat reload akibat error submit
import './form-persistence.js';
// JavaScript untuk formulir admin destinasi
import './admin/destination-form.js';
import './auth-validation.js';
import './home-interactions.js';
import './explore-details.js';
import './explore-interactions.js';
import './trips.js';
import './trip-step-transition.js';

const modalLayerRoot = document.querySelector('[data-modal-layer-root]');

if (modalLayerRoot) {
    const syncModalLayer = () => {
        const modalOpen = [...modalLayerRoot.querySelectorAll('[data-destination-modal], [data-itinerary-modal]')]
            .some((modal) => !modal.hidden)
            || [...modalLayerRoot.querySelectorAll('[data-trip-saved-modal]')]
                .some((modal) => modal.open)
            || [...modalLayerRoot.querySelectorAll('[data-trip-leave-dialog]')]
                .some((modal) => !modal.classList.contains('hidden'));

        modalLayerRoot.classList.toggle('z-[100]', modalOpen);
        modalLayerRoot.classList.toggle('z-10', !modalOpen);
    };

    new MutationObserver(syncModalLayer).observe(modalLayerRoot, {
        attributes: true,
        attributeFilter: ['hidden', 'open', 'class'],
        subtree: true,
    });
}
import './trip-date-range.js';
import './navbar.js';
import './page-transition.js';

const SCROLL_STORAGE_KEY = 'denpasar-trip:scroll-pos';

const saveScrollPosition = () => {
    try {
        window.sessionStorage.setItem(
            SCROLL_STORAGE_KEY,
            JSON.stringify({ path: window.location.pathname, y: window.scrollY }),
        );
    } catch {
        // Ignore storage errors.
    }
};

document.addEventListener('submit', () => {
    saveScrollPosition();
});

document.addEventListener('change', (event) => {
    const select = event.target instanceof Element
        ? event.target.closest('select[onchange*="submit"]')
        : null;
    if (select) saveScrollPosition();
}, { capture: true });

document.addEventListener('click', (event) => {
    const paginationLink = event.target instanceof Element
        ? event.target.closest('nav[aria-label*="Pagination"] a[href], nav[aria-label*="Navigasi halaman"] a[href], [data-discover-results] nav a[href], [data-explore-results] nav a[href]')
        : null;
    if (paginationLink) saveScrollPosition();
});

const persistScrollOnUnload = () => {
    if (!window.sessionStorage.getItem(SCROLL_STORAGE_KEY)) {
        saveScrollPosition();
    }
};

window.addEventListener('beforeunload', persistScrollOnUnload);
window.addEventListener('pagehide', persistScrollOnUnload);
