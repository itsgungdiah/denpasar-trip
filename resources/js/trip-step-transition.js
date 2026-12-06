const stepView = document.querySelector('[data-trip-step-view]');
const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');

if (stepView && !reducedMotion.matches && !window.__restoringScrollY && typeof stepView.animate === 'function') {
    const stepAnimation = stepView.animate(
        [
            { opacity: 0, transform: 'translateY(14px)' },
            { opacity: 1, transform: 'translateY(0)' },
        ],
        { duration: 360, easing: 'cubic-bezier(0.22, 1, 0.36, 1)' },
    );
    stepAnimation.addEventListener('finish', () => stepAnimation.cancel(), { once: true });

    const animatedTargets = [
        ...stepView.querySelectorAll('[data-trip-step-form], [data-discover-results] article, article[class*="rounded-[20px]"]'),
    ].slice(0, 12);

    animatedTargets.forEach((el, index) => {
        const itemAnimation = el.animate(
            [
                { opacity: 0, transform: 'translateY(10px)' },
                { opacity: 1, transform: 'translateY(0)' },
            ],
            {
                duration: 360,
                delay: Math.min(index, 8) * 45,
                easing: 'cubic-bezier(0.22, 1, 0.36, 1)',
                fill: 'backwards',
            },
        );
        itemAnimation.addEventListener('finish', () => itemAnimation.cancel(), { once: true });
    });
}

function leaveStep() {
    return Promise.resolve();
}

const leaveDialog = document.querySelector('[data-trip-leave-dialog]');
const stepForm = stepView?.querySelector('[data-trip-step-form]');
const isDiscoverGuard = stepView?.dataset.tripLeaveGuard === 'discover';
let isDirty = isDiscoverGuard;
let pendingHref = null;
let leaveTrigger = null;

if (stepForm) {
    const markDirty = () => { isDirty = true; };
    stepForm.addEventListener('input', markDirty);
    stepForm.addEventListener('change', markDirty);
}

const openLeaveDialog = (href, trigger) => {
    if (!leaveDialog) return false;
    pendingHref = href;
    leaveTrigger = trigger;
    const errorEl = leaveDialog.querySelector('[data-trip-leave-error]');
    if (errorEl) {
        errorEl.textContent = '';
        errorEl.classList.add('hidden');
    }
    leaveDialog.classList.remove('hidden');
    leaveDialog.classList.add('grid');
    leaveDialog.querySelector('[role="alertdialog"]')?.focus();
    return true;
};

const closeLeaveDialog = () => {
    if (!leaveDialog || leaveDialog.classList.contains('hidden')) return;
    leaveDialog.classList.add('hidden');
    leaveDialog.classList.remove('grid');
    pendingHref = null;
    leaveTrigger?.focus();
    leaveTrigger = null;
};

if (leaveDialog) {
    const saveBtn = leaveDialog.querySelector('[data-trip-leave-save]');
    const saveLabel = leaveDialog.querySelector('[data-trip-leave-save-label]');
    const saveLoading = leaveDialog.querySelector('[data-trip-leave-save-loading]');
    const errorEl = leaveDialog.querySelector('[data-trip-leave-error]');

    leaveDialog.addEventListener('click', async (event) => {
        if (event.target.closest('[data-trip-leave-cancel]')) {
            closeLeaveDialog();
            return;
        }

        if (event.target.closest('[data-trip-leave-discard]')) {
            const target = pendingHref;
            isDirty = false;
            closeLeaveDialog();
            if (target) leaveStep().then(() => window.location.assign(target));
            return;
        }

        if (event.target.closest('[data-trip-leave-save]')) {
            const target = pendingHref;
            const showSavedPopup = () => {
                isDirty = false;
                closeLeaveDialog();
                const existingSavedModal = document.querySelector('[data-trip-saved-modal]');
                if (existingSavedModal) {
                    existingSavedModal.open = true;
                    return;
                }

                const fallbackModal = document.createElement('div');
                fallbackModal.className = 'fixed inset-0 z-[250] grid place-items-center overflow-y-auto bg-[#142230]/45 p-5 backdrop-blur-md max-[480px]:p-3';
                fallbackModal.setAttribute('role', 'presentation');
                fallbackModal.innerHTML = `
                    <section class="relative z-[1] my-auto w-[min(100%,520px)] rounded-[30px] border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.97),rgba(248,246,241,.94))] p-8 text-center text-[#142230] shadow-[0_32px_100px_rgba(20,34,48,.32),inset_0_1px_0_rgba(255,255,255,.98)] backdrop-blur-2xl dark:border-white/20 dark:bg-[linear-gradient(145deg,rgba(35,52,48,.98),rgba(20,33,31,.96))] dark:text-[#F5F2EB] max-[480px]:rounded-3xl max-[480px]:p-5" role="dialog" aria-modal="true" aria-labelledby="trip-saved-popup-title">
                        <span class="mx-auto mb-4 grid h-14 w-14 place-items-center rounded-full border border-emerald-200/80 bg-emerald-50/80 text-xl text-[#17634F] shadow-[inset_0_1px_0_white,0_8px_20px_rgba(23,99,79,.12)] dark:border-emerald-100/20 dark:bg-emerald-300/10 dark:text-emerald-200"><i class="fa-solid fa-check" aria-hidden="true"></i></span>
                        <h2 id="trip-saved-popup-title" class="m-0 font-display text-xl font-semibold">Trip tersimpan</h2>
                        <p class="mb-5 mt-2 text-sm leading-relaxed text-[#687172] dark:text-[#C5CBC8]">Trip kamu sudah tersimpan. Kamu dapat melihat perjalanan dan itinerary-mu di halaman My Trip.</p>
                        <div class="flex justify-center gap-2.5 max-[420px]:flex-col">
                            <button class="min-h-11 rounded-full border border-white/80 bg-white/55 px-5 text-sm font-semibold text-[#53605F] shadow-[inset_0_1px_0_rgba(255,255,255,.95)] backdrop-blur-xl transition hover:bg-white/80 active:scale-[.98] dark:border-white/15 dark:bg-white/[.06] dark:text-[#D9EEE5] dark:hover:bg-white/[.12]" type="button" data-saved-stay>Tetap di sini</button>
                            <a class="inline-flex min-h-11 items-center justify-center gap-2 rounded-full border border-white/50 bg-[linear-gradient(145deg,rgba(20,78,66,.94),rgba(12,55,48,.9))] px-5 text-sm font-bold text-white shadow-[0_8px_22px_rgba(18,59,53,.2),inset_0_1px_0_rgba(255,255,255,.32)] backdrop-blur-xl transition hover:-translate-y-0.5 hover:shadow-[0_12px_26px_rgba(18,59,53,.26)] active:scale-[.98] dark:border-white/20" href="${target || '/my-trips'}">Lanjutkan <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></a>
                        </div>
                    </section>
                `;
                fallbackModal.querySelector('[data-saved-stay]')?.addEventListener('click', () => fallbackModal.remove());
                document.body.append(fallbackModal);
            };

            if (!stepForm) {
                showSavedPopup();
                return;
            }

            if (!stepForm.checkValidity()) {
                closeLeaveDialog();
                stepForm.reportValidity();
                return;
            }

            if (saveBtn) saveBtn.disabled = true;
            if (saveLabel) saveLabel.hidden = true;
            if (saveLoading) saveLoading.hidden = false;
            if (errorEl) {
                errorEl.textContent = '';
                errorEl.classList.add('hidden');
            }

            try {
                const response = await fetch(stepForm.action, {
                    method: 'POST',
                    body: new FormData(stepForm),
                    headers: { 'X-Requested-With': 'XMLHttpRequest' },
                    credentials: 'same-origin',
                });

                if (response.ok && response.url !== window.location.href) {
                    showSavedPopup();
                    return;
                }

                closeLeaveDialog();
                stepForm.dataset.tripTransitioning = 'true';
                stepForm.requestSubmit();
            } catch {
                if (errorEl) {
                    errorEl.textContent = 'Gagal menyimpan perubahan. Silakan coba lagi.';
                    errorEl.classList.remove('hidden');
                }
            } finally {
                if (saveBtn) saveBtn.disabled = false;
                if (saveLabel) saveLabel.hidden = false;
                if (saveLoading) saveLoading.hidden = true;
            }
        }
    });

    document.addEventListener('keydown', (event) => {
        if (event.key === 'Escape' && !leaveDialog.classList.contains('hidden')) {
            event.preventDefault();
            closeLeaveDialog();
        }
    });

    window.addEventListener('beforeunload', (event) => {
        if (isDirty && !isDiscoverGuard) {
            event.preventDefault();
            event.returnValue = '';
        }
    });
}

document.addEventListener('click', (event) => {
    const link = event.target instanceof Element
        ? event.target.closest('a[href]')
        : null;

    if (!link || event.defaultPrevented) return;
    if (event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || link.target) return;

    if (link.closest('[data-trip-saved-modal]')) {
        isDirty = false;
        return;
    }

    if (link.hasAttribute('data-trip-step-link')) {
        if (!stepView?.contains(link)) return;
        const openDialog = link.closest('dialog[open]');
        if (openDialog) openDialog.close();
        return;
    }

    if (!leaveDialog || !isDirty) return;
    if (stepView?.contains(link)) return;
    if (link.getAttribute('href')?.startsWith('#')) return;

    const url = new URL(link.href, window.location.href);
    if (url.origin !== window.location.origin) return;
    if (url.pathname.startsWith('/trip-planner')) {
        isDirty = false;
        return;
    }

    event.preventDefault();
    openLeaveDialog(link.href, link);
});

document.addEventListener('submit', (event) => {
    const form = event.target instanceof HTMLFormElement
        ? event.target.closest('[data-trip-step-form]')
        : null;

    if (!form || !stepView?.contains(form) || event.defaultPrevented) return;

    isDirty = false;
});
