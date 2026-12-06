document.addEventListener('click', (event) => {
    const filterOption = event.target.closest('[data-sort-option], [data-rating-option]');
    if (filterOption) {
        const isRating = filterOption.hasAttribute('data-rating-option');
        const wrapper = filterOption.closest(isRating ? '[data-rating-menu]' : '[data-sort-menu]');
        const form = filterOption.closest('form');
        const value = wrapper?.querySelector(isRating ? '[data-rating-value]' : '[data-sort-value]');
        const details = wrapper?.querySelector('details');
        if (form && value) {
            value.value = isRating ? filterOption.dataset.ratingOption : filterOption.dataset.sortOption;
            if (details) details.open = false;
            form.requestSubmit();
        }
        return;
    }

    const moveUp = event.target.closest('[data-move-up]');
    const moveDown = event.target.closest('[data-move-down]');
    const control = moveUp || moveDown;
    if (!control) return;

    const item = control.closest('[data-itinerary-id]');
    const list = item?.parentElement;
    if (!item || !list) return;

    if (moveUp && item.previousElementSibling) list.insertBefore(item, item.previousElementSibling);
    if (moveDown && item.nextElementSibling) list.insertBefore(item.nextElementSibling, item);
    list.querySelectorAll('[data-move-up]').forEach((button, index) => { button.disabled = index === 0; });
    list.querySelectorAll('[data-move-down]').forEach((button, index, buttons) => { button.disabled = index === buttons.length - 1; });

    const reorderForm = list.parentElement?.querySelector('[data-sortable-day-form]');
    reorderForm?.requestSubmit();
});

document.addEventListener('submit', (event) => {
    const form = event.target.closest('[data-sortable-day-form]');
    if (!form) return;

    const list = form.parentElement.querySelector('[data-sortable-day]');
    if (!list) return;
    form.querySelectorAll('[name="itinerary_ids[]"]').forEach((input) => input.remove());
    list.querySelectorAll('[data-itinerary-id]').forEach((item) => {
        const input = document.createElement('input');
        input.type = 'hidden';
        input.name = 'itinerary_ids[]';
        input.value = item.dataset.itineraryId;
        form.append(input);
    });
});

const itineraryModal = document.querySelector('[data-itinerary-modal]');
const destinationModal = document.querySelector('[data-destination-modal]');

if (itineraryModal) {
    const form = itineraryModal.querySelector('[data-itinerary-form]');
    const dialog = itineraryModal.querySelector('[role="dialog"]');
    const dateField = form.querySelector('[data-visit-date]');
    const startField = form.querySelector('[data-visit-start]');
    const durationField = form.querySelector('[data-visit-duration]');
    const durationValue = form.querySelector('[data-visit-duration-value]');
    const endLabel = form.querySelector('[data-visit-end-label]');
    const manualToggle = form.querySelector('[data-manual-end-toggle]');
    const manualField = form.querySelector('[data-manual-end-field]');
    const manualEnd = form.querySelector('[data-visit-manual-end]');
    const warning = form.querySelector('[data-schedule-warning]');
    const error = form.querySelector('[data-visit-error]');
    const scheduleNode = document.querySelector('#trip-itinerary-schedule');
    const schedules = scheduleNode ? JSON.parse(scheduleNode.textContent || '[]') : [];
    const storeUrl = form.action;
    const csrf = form.querySelector('[name="_token"]')?.value;
    let previousFocus = null;
    let previousOverflow = '';
    let currentDestination = null;
    let scheduleConflict = false;
    let saving = false;

    const parseMinutes = (value) => {
        if (!/^([01]\d|2[0-3]):[0-5]\d$/.test(value || '')) return null;
        const [hours, minutes] = value.split(':').map(Number);
        return hours * 60 + minutes;
    };

    const formatTime = (minutes) => `${String(Math.floor(minutes / 60)).padStart(2, '0')}:${String(minutes % 60).padStart(2, '0')}`;

    const showMessage = (element, message = '') => {
        element.textContent = message;
        element.hidden = !message;
        element.classList.toggle('hidden', !message);
    };

    const selectedDuration = () => {
        if (manualToggle.checked) {
            const start = parseMinutes(startField.value);
            const end = parseMinutes(manualEnd.value);
            if (start === null || end === null || end === start) return null;
            return end > start ? end - start : (1440 - start) + end;
        }
        return Number(durationField.value) || null;
    };

    const updateScheduleFeedback = () => {
        showMessage(error);
        showMessage(warning);
        scheduleConflict = false;
        const start = parseMinutes(startField.value);
        const duration = selectedDuration();
        if (start === null || duration === null) {
            endLabel.textContent = '—';
            durationValue.value = '';
            return;
        }
        const end = start + duration;
        endLabel.textContent = end < 1440 ? formatTime(end) : `${formatTime(end % 1440)} (+1 hari)`;
        durationValue.value = String(duration);

        const date = dateField.value;
        const currentId = form.dataset.itineraryId;
        const conflict = schedules.some((visit) => {
            if (visit.date !== date || String(visit.id) === String(currentId) || !visit.start || !visit.duration) return false;
            const otherStart = parseMinutes(visit.start);
            if (otherStart === null) return false;
            const otherEnd = otherStart + Number(visit.duration);
            return start < otherEnd && end > otherStart;
        });
        if (conflict) {
            scheduleConflict = true;
            showMessage(warning, 'Jadwal ini bertumpang tindih dengan destinasi lain. Sesuaikan waktunya sebelum menyimpan. Jadwal lain tidak diubah otomatis.');
        }
    };

    const setDestinationSummary = (source) => {
        form.querySelector('[data-visit-destination]').value = source.dataset.destinationId || '';
        itineraryModal.querySelector('[data-visit-name]').textContent = source.dataset.destinationName || 'Destinasi';
        itineraryModal.querySelector('[data-visit-description]').textContent = source.dataset.destinationDescription || '';
        const image = itineraryModal.querySelector('[data-visit-image]');
        if (source.dataset.destinationImage) {
            image.src = source.dataset.destinationImage;
            image.hidden = false;
        } else {
            image.removeAttribute('src');
            image.hidden = true;
        }
        const categories = (source.dataset.destinationCategories || '').split(',').map((name) => name.trim()).filter(Boolean);
        itineraryModal.querySelector('[data-visit-categories]').replaceChildren(...categories.map((name) => {
            const badge = document.createElement('span');
            badge.className = 'rounded-full bg-[#E8F0EB] px-2 py-0.5 text-[9px] font-bold text-[#123B35] dark:bg-[#203D35] dark:text-[#9AC7B8]';
            badge.textContent = name;
            return badge;
        }));
    };

    const syncGlassSelect = (field, fallbackLabel = '') => {
        const wrapper = field?.closest('[data-glass-select]');
        if (!wrapper) return;
        const label = wrapper.querySelector('[data-glass-select-label]');
        const options = [...wrapper.querySelectorAll('[data-glass-option]')];
        const matched = options.find((opt) => opt.dataset.glassOption === String(field.value));
        options.forEach((opt) => {
            const active = opt === matched;
            opt.setAttribute('aria-selected', active ? 'true' : 'false');
            opt.classList.toggle('bg-[#E8F0EB]/90', active);
            opt.classList.toggle('font-semibold', active);
            opt.classList.toggle('text-[#123B35]', active);
            opt.classList.toggle('dark:bg-white/[.14]', active);
            opt.classList.toggle('dark:text-[#B8DFD1]', active);
            const check = opt.querySelector('[data-glass-check]');
            if (check) {
                check.classList.toggle('opacity-100', active);
                check.classList.toggle('opacity-0', !active);
            }
        });
        if (label) {
            label.textContent = matched ? matched.dataset.glassLabel : (fallbackLabel || field.value || '');
        }
    };

    const recommendedStartForDate = (date) => {
        const dayEnds = schedules
            .filter((visit) => visit.date === date && visit.start && visit.duration)
            .map((visit) => {
                const startMin = parseMinutes(visit.start);
                return startMin === null ? null : startMin + Number(visit.duration);
            })
            .filter((endMin) => endMin !== null && endMin < 1440);
        if (!dayEnds.length) return '08:00';
        const latestEnd = Math.min(Math.max(...dayEnds), 23 * 60 + 45);
        return formatTime(latestEnd);
    };

    const resetVisit = () => {
        form.reset();
        form.action = storeUrl;
        form.dataset.itineraryId = '';
        form.querySelector('[name="_method"]')?.remove();
        form.querySelector('[data-visit-destination]').value = currentDestination?.dataset.destinationId || '';
        form.querySelector('[data-visit-sort-order]').value = '1';
        const firstDate = form.querySelector('[data-glass-select="date"] [data-glass-option]')?.dataset.glassOption || '';
        dateField.value = firstDate;
        startField.value = recommendedStartForDate(firstDate);
        durationField.value = '120';
        manualEnd.value = '';
        manualToggle.checked = false;
        manualField.hidden = true;
        syncGlassSelect(dateField);
        syncGlassSelect(startField);
        syncGlassSelect(durationField);
        syncGlassSelect(manualEnd, '10:00');
        updateScheduleFeedback();
    };

    const openVisit = (source, itinerary = null) => {
        currentDestination = source;
        setDestinationSummary(source);
        resetVisit();
        if (itinerary) {
            form.dataset.itineraryId = itinerary.dataset.itineraryId || '';
            form.action = source.dataset.itineraryUrl || itinerary.dataset.itineraryUrl || storeUrl;
            const method = document.createElement('input');
            method.type = 'hidden';
            method.name = '_method';
            method.value = 'PUT';
            form.append(method);
            dateField.value = source.dataset.date || itinerary.dataset.date || dateField.value;
            startField.value = source.dataset.startTime || itinerary.dataset.startTime || '08:00';
            form.querySelector('[data-visit-sort-order]').value = source.dataset.sortOrder || itinerary.dataset.sortOrder || '1';
            form.querySelector('[data-visit-note]').value = source.dataset.note || itinerary.dataset.note || '';
            const savedDuration = Number(source.dataset.duration || itinerary.dataset.duration) || 120;
            durationField.value = String(savedDuration);
            syncGlassSelect(dateField);
            syncGlassSelect(startField);
            syncGlassSelect(durationField, `${savedDuration} menit`);
        }
        manualToggle.checked = false;
        manualField.hidden = true;
        updateScheduleFeedback();
        previousFocus = document.activeElement;
        previousOverflow = document.body.style.overflow;
        document.body.style.overflow = 'hidden';
        itineraryModal.removeAttribute('hidden');
        itineraryModal.hidden = false;
        itineraryModal.classList.remove('hidden');
        if (!window.matchMedia('(prefers-reduced-motion: reduce)').matches && typeof dialog?.animate === 'function') {
            dialog.animate(
                [
                    { opacity: 0, transform: 'translateY(10px) scale(0.97)' },
                    { opacity: 1, transform: 'translateY(0) scale(1)' },
                ],
                { duration: 220, easing: 'cubic-bezier(0.22, 1, 0.36, 1)' },
            );
        }
        dialog.focus();
    };

    const closeVisit = () => {
        if (itineraryModal.hidden) return;
        itineraryModal.hidden = true;
        itineraryModal.setAttribute('hidden', '');
        itineraryModal.classList.add('hidden');
        document.body.style.overflow = previousOverflow;
        previousFocus?.focus();
    };

    document.addEventListener('click', (event) => {
        const detailCard = event.target.closest('[data-destination-detail]');
        if (detailCard) currentDestination = detailCard;

        const editButton = event.target.closest('[data-itinerary-edit]');
        if (editButton) {
            event.preventDefault();
            openVisit(editButton, editButton.closest('[data-itinerary-id]'));
            return;
        }

        const detailAddButton = event.target.closest('[data-trip-detail-add]');
        if (detailAddButton) {
            const destination = detailAddButton.dataset.destinationId ? detailAddButton : (destinationModal?.dataset.destinationId ? destinationModal : currentDestination);
            if (destinationModal) {
                destinationModal.hidden = true;
                document.body.style.overflow = '';
            }
            if (destination?.dataset.destinationId) openVisit(destination);
            return;
        }
        if (event.target.closest('[data-trip-detail-cancel]')) {
            destinationModal?.querySelector('[data-modal-close]')?.click();
            return;
        }
        if (event.target.closest('[data-itinerary-close], [data-itinerary-cancel], [data-itinerary-overlay]')) closeVisit();
    }, true);

    const detailContent = destinationModal?.querySelector('[data-destination-detail-content]');
    const detailActions = destinationModal?.querySelector('[data-trip-detail-actions]');
    if (detailContent && detailActions) {
        const observer = new MutationObserver(() => {
            const loaded = Boolean(detailContent.querySelector('#destination-modal-title'));
            detailActions.classList.toggle('hidden', !loaded);
            detailActions.classList.toggle('flex', loaded);
        });
        observer.observe(detailContent, { childList: true, subtree: true });
    }

    [dateField, startField, durationField, manualEnd].forEach((field) => field.addEventListener('input', updateScheduleFeedback));
    [dateField, durationField, manualToggle].forEach((field) => field.addEventListener('change', updateScheduleFeedback));
    manualToggle.addEventListener('change', () => {
        manualField.hidden = !manualToggle.checked;
        if (manualToggle.checked && startField.value) {
            const defaultEnd = (parseMinutes(startField.value) ?? 480) + (Number(durationField.value) || 120);
            if (defaultEnd < 1440) {
                manualEnd.value = formatTime(defaultEnd);
                syncGlassSelect(manualEnd);
            }
        }
        updateScheduleFeedback();
    });

    itineraryModal.addEventListener('click', (event) => {
        const option = event.target.closest('[data-glass-option]');
        if (option) {
            const wrapper = option.closest('[data-glass-select]');
            const input = wrapper?.querySelector('input[type="hidden"]');
            const details = wrapper?.querySelector('details');
            if (input) {
                input.value = option.dataset.glassOption;
                if (input === dateField && !form.dataset.itineraryId) {
                    startField.value = recommendedStartForDate(input.value);
                }
                syncGlassSelect(input);
                updateScheduleFeedback();
            }
            if (details) details.open = false;
            return;
        }

        const currentDetails = event.target.closest('[data-glass-select] details');
        itineraryModal.querySelectorAll('[data-glass-select] details[open]').forEach((openDetails) => {
            if (openDetails !== currentDetails) openDetails.open = false;
        });
    });

    form.addEventListener('submit', async (event) => {
        event.preventDefault();
        if (saving) return;

        updateScheduleFeedback();
        if (!durationValue.value || scheduleConflict) {
            showMessage(error, error.textContent || 'Periksa jam selesai dan durasi kunjungan.');
            if (scheduleConflict) showMessage(error, 'Jadwal bertumpang tindih. Ubah waktu mulai atau durasi sebelum menyimpan.');
            return;
        }

        saving = true;
        const saveButton = form.querySelector('[data-itinerary-save]');
        const originalLabel = saveButton.textContent;
        saveButton.disabled = true;
        saveButton.textContent = 'Menyimpan…';
        showMessage(error);

        try {
            const response = await fetch(form.action, {
                method: 'POST',
                headers: {
                    Accept: 'application/json',
                    'X-Requested-With': 'XMLHttpRequest',
                },
                body: new FormData(form),
                credentials: 'same-origin',
            });
            const payload = await response.json();

            if (!response.ok) {
                const firstError = Object.values(payload.errors || {}).flat()[0];
                showMessage(error, firstError || payload.message || 'Destinasi gagal disimpan. Periksa kembali data yang dimasukkan.');
                return;
            }

            closeVisit();
            window.location.reload();
        } catch {
            showMessage(error, 'Terjadi kendala saat menyimpan. Periksa koneksi lalu coba kembali.');
        } finally {
            saving = false;
            saveButton.disabled = false;
            saveButton.textContent = originalLabel;
        }
    });

    document.addEventListener('keydown', (event) => {
        if (!itineraryModal.hidden && event.key === 'Escape') closeVisit();
        if (event.key === 'Enter' || event.key === ' ') {
            const card = event.target.closest('[data-destination-detail][role="button"]');
            if (card) { event.preventDefault(); card.click(); }
        }
    });
}

const discoverSearchInput = document.querySelector('[data-discover-live-search]');
if (discoverSearchInput) {
    const searchForm = discoverSearchInput.closest('form');
    const resultsBox = document.querySelector('[data-discover-results]');
    const countLabel = document.querySelector('[data-discover-count]');
    let discoverTimer = null;
    let discoverController = null;

    const runDiscoverLiveSearch = async () => {
        if (!searchForm || !resultsBox) return;
        const params = new URLSearchParams(new FormData(searchForm));
        params.set('page', '1');
        const targetUrl = `${searchForm.action}?${params.toString()}`;

        discoverController?.abort();
        discoverController = new AbortController();

        try {
            const response = await fetch(targetUrl, {
                headers: { 'X-Requested-With': 'XMLHttpRequest' },
                credentials: 'same-origin',
                signal: discoverController.signal,
            });
            if (!response.ok) return;

            const html = await response.text();
            const doc = new DOMParser().parseFromString(html, 'text/html');
            const nextResults = doc.querySelector('[data-discover-results]');
            const nextCount = doc.querySelector('[data-discover-count]');
            if (nextResults) {
                resultsBox.innerHTML = nextResults.innerHTML;
                if (countLabel && nextCount) countLabel.textContent = nextCount.textContent;
                if (!window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
                    resultsBox.querySelectorAll('article').forEach((card, index) => {
                        if (typeof card.animate !== 'function') return;
                        const anim = card.animate(
                            [
                                { opacity: 0, transform: 'translateY(10px)' },
                                { opacity: 1, transform: 'translateY(0)' },
                            ],
                            { duration: 300, delay: Math.min(index, 8) * 35, easing: 'cubic-bezier(.22, 1, .36, 1)', fill: 'backwards' },
                        );
                        anim.addEventListener('finish', () => anim.cancel(), { once: true });
                    });
                }
                window.history.replaceState({}, '', targetUrl);
            }
        } catch (err) {
            if (err?.name !== 'AbortError') {
                // Ignore transient network errors during typing.
            }
        }
    };

    const scheduleDiscoverSearch = () => {
        window.clearTimeout(discoverTimer);
        discoverTimer = window.setTimeout(runDiscoverLiveSearch, 280);
    };

    discoverSearchInput.addEventListener('input', scheduleDiscoverSearch);
    discoverSearchInput.addEventListener('search', scheduleDiscoverSearch);
}

const animateTripModalOpen = (modal) => {
    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches || typeof modal.animate !== 'function') return;
    modal.animate(
        [
            { opacity: 0, transform: 'translateY(8px) scale(.98)' },
            { opacity: 1, transform: 'translateY(0) scale(1)' },
        ],
        { duration: 160, easing: 'cubic-bezier(0.22, 1, 0.36, 1)' },
    );
};

const closeTripModal = (modal) => {
    if (!modal?.open || modal.dataset.closing === 'true') return;
    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches || typeof modal.animate !== 'function') {
        modal.close();
        return;
    }
    modal.dataset.closing = 'true';
    modal.animate(
        [
            { opacity: 1, transform: 'translateY(0) scale(1)' },
            { opacity: 0, transform: 'translateY(6px) scale(.985)' },
        ],
        { duration: 110, easing: 'ease-in' },
    ).finished.catch(() => {}).finally(() => {
        delete modal.dataset.closing;
        if (modal.open) modal.close();
    });
};

document.addEventListener('click', (event) => {
    const opener = event.target.closest('[data-trip-open]');
    if (opener) {
        const modal = document.querySelector(`[data-trip-detail-modal="${CSS.escape(opener.dataset.tripOpen)}"]`);
        if (modal?.showModal) {
            event.preventDefault();
            modal.showModal();
            animateTripModalOpen(modal);
        }
        return;
    }

    const close = event.target.closest('[data-trip-modal-close]');
    if (close) {
        closeTripModal(close.closest('[data-trip-detail-modal]'));
    }
});

document.addEventListener('click', (event) => {
    const dialog = event.target.closest('[data-trip-detail-modal]');
    if (dialog && event.target === dialog) closeTripModal(dialog);
});

const deleteTripDialog = document.querySelector('[data-trip-delete-dialog]');
let pendingDeleteForm = null;

if (deleteTripDialog) {
    const tripNameTarget = deleteTripDialog.querySelector('[data-trip-delete-name]');
    const confirmBtn = deleteTripDialog.querySelector('[data-trip-delete-confirm]');

    document.addEventListener('submit', (event) => {
        const form = event.target.closest('[data-trip-delete-form]');
        if (!form || form.dataset.confirmed === 'true') return;

        event.preventDefault();
        pendingDeleteForm = form;
        if (tripNameTarget) {
            tripNameTarget.textContent = form.dataset.tripName ? `"${form.dataset.tripName}"` : 'ini';
        }
        if (deleteTripDialog.showModal) {
            deleteTripDialog.showModal();
            animateTripModalOpen(deleteTripDialog);
        }
    });

    deleteTripDialog.addEventListener('click', (event) => {
        if (event.target === deleteTripDialog || event.target.closest('[data-trip-delete-cancel]')) {
            pendingDeleteForm = null;
            closeTripModal(deleteTripDialog);
            return;
        }

        if (event.target.closest('[data-trip-delete-confirm]') && pendingDeleteForm) {
            const formToSubmit = pendingDeleteForm;
            pendingDeleteForm = null;
            if (confirmBtn) confirmBtn.disabled = true;
            formToSubmit.dataset.confirmed = 'true';
            formToSubmit.submit();
        }
    });
} else {
    document.addEventListener('submit', (event) => {
        const form = event.target.closest('[data-trip-delete-form]');
        if (form && !window.confirm('Hapus trip ini beserta seluruh itinerary di dalamnya? Tindakan ini tidak dapat dibatalkan.')) {
            event.preventDefault();
        }
    });
}

let draggedTripItem = null;

document.addEventListener('dragstart', (event) => {
    const item = event.target.closest('[data-trip-sort-item]');
    if (!item) return;
    draggedTripItem = item;
    item.classList.add('opacity-50');
    event.dataTransfer.effectAllowed = 'move';
    event.dataTransfer.setData('text/plain', item.dataset.itineraryId || '');
});

document.addEventListener('dragend', () => {
    draggedTripItem?.classList.remove('opacity-50');
    draggedTripItem = null;
});

document.addEventListener('dragover', (event) => {
    const target = event.target.closest('[data-trip-sort-item]');
    if (!draggedTripItem || !target || target === draggedTripItem || target.parentElement !== draggedTripItem.parentElement) return;
    event.preventDefault();
    const bounds = target.getBoundingClientRect();
    const insertAfter = event.clientY > bounds.top + bounds.height / 2;
    target.parentElement.insertBefore(draggedTripItem, insertAfter ? target.nextElementSibling : target);
});

document.addEventListener('drop', async (event) => {
    const list = event.target.closest('[data-trip-sort-list]');
    if (!draggedTripItem || !list || list !== draggedTripItem.parentElement) return;
    event.preventDefault();
    const form = list.closest('[data-trip-reorder-form]');
    const status = form?.querySelector('[data-trip-reorder-status]');
    if (!form || !status) return;

    const payload = new FormData(form);
    list.querySelectorAll('[data-trip-sort-item]').forEach((item) => payload.append('itinerary_ids[]', item.dataset.itineraryId));
    status.textContent = 'Menyimpan urutan…';
    status.classList.remove('hidden');
    try {
        const response = await fetch(form.action, {
            method: 'POST',
            headers: { Accept: 'text/html', 'X-Requested-With': 'XMLHttpRequest' },
            body: payload,
            credentials: 'same-origin',
        });
        if (!response.ok) throw new Error('Urutan gagal disimpan. Muat ulang halaman untuk memeriksa data.');
        status.textContent = 'Urutan destinasi berhasil disimpan.';
    } catch (error) {
        status.textContent = error.message || 'Urutan gagal disimpan. Coba kembali.';
    }
});
