const DRAFT_PREFIX = 'denpasar-trip:form-draft:';
const PENDING_KEY = 'denpasar-trip:pending-submit';
const ALLOWED_HIDDEN_NAMES = new Set([
    'start_date',
    'end_date',
    'opening_hours',
    'entrance_fee',
    'average_spending',
]);

function getMetaFlag(name) {
    return document.querySelector(`meta[name="${name}"]`)?.getAttribute('content') === '1';
}

function getFormKey(form) {
    const rawAction = form.getAttribute('action') || window.location.pathname;
    try {
        const url = new URL(rawAction, window.location.origin);
        return `${window.location.pathname}::${url.pathname}`;
    } catch {
        return `${window.location.pathname}::${rawAction}`;
    }
}

function isEligibleForm(form) {
    if (!(form instanceof HTMLFormElement)) return false;
    const method = (form.getAttribute('method') || 'GET').toUpperCase();
    if (method === 'GET') return false;
    if (form.matches('[data-itinerary-form], [data-review-form], .delete-destination-form, [data-trip-delete-form]')) {
        return false;
    }

    const overrideMethod = form.querySelector('input[name="_method"]')?.value?.toUpperCase();
    if (overrideMethod === 'DELETE') return false;

    const action = form.getAttribute('action') || '';
    if (action.endsWith('/logout')) return false;

    return true;
}

function shouldPersistField(field) {
    if (!field || !field.name) return false;
    if (field.name === '_token' || field.name === '_method') return false;

    const tag = field.tagName;
    if (tag === 'INPUT') {
        const type = (field.type || 'text').toLowerCase();
        if (type === 'password' || type === 'file' || type === 'submit' || type === 'button' || type === 'reset') {
            return false;
        }
        if (type === 'hidden' && !ALLOWED_HIDDEN_NAMES.has(field.name)) {
            return false;
        }
        return true;
    }

    return tag === 'TEXTAREA' || tag === 'SELECT';
}

function serializeForm(form) {
    const fields = {};
    const checks = {};

    for (const element of form.elements) {
        if (!shouldPersistField(element)) continue;

        const name = element.name;
        const type = element.tagName === 'INPUT' ? (element.type || 'text').toLowerCase() : '';

        if (type === 'checkbox' || type === 'radio') {
            if (!checks[name]) checks[name] = [];
            if (element.checked) {
                checks[name].push(element.value);
            }
            continue;
        }

        if (element.tagName === 'SELECT' && element.multiple) {
            fields[name] = [...element.selectedOptions].map((opt) => opt.value);
            continue;
        }

        fields[name] = element.value;
    }

    return { fields, checks, savedAt: Date.now() };
}

function restoreFieldSet(form, draft, { onlyMissing = false } = {}) {
    if (!draft) return;

    const { fields = {}, checks = {} } = draft;

    for (const [name, value] of Object.entries(fields)) {
        const element = form.elements.namedItem(name);
        if (!element || element instanceof RadioNodeList) continue;
        if (!shouldPersistField(element)) continue;

        if (element.tagName === 'SELECT' && element.multiple && Array.isArray(value)) {
            const hasSelection = [...element.options].some((opt) => opt.selected);
            if (onlyMissing && hasSelection) continue;
            for (const opt of element.options) {
                opt.selected = value.includes(opt.value);
            }
            element.dispatchEvent(new Event('change', { bubbles: true }));
            continue;
        }

        if (onlyMissing && element.value !== '') continue;
        if (element.value !== value) {
            element.value = value;
            element.dispatchEvent(new Event('input', { bubbles: true }));
            element.dispatchEvent(new Event('change', { bubbles: true }));
        }
    }

    for (const [name, selectedValues] of Object.entries(checks)) {
        const nodes = [...form.querySelectorAll(`[name="${CSS.escape(name)}"]`)];
        if (!nodes.length) continue;

        const anyAlreadyChecked = nodes.some((node) => node.checked);
        if (onlyMissing && anyAlreadyChecked) continue;

        const targetSet = new Set(Array.isArray(selectedValues) ? selectedValues : []);
        nodes.forEach((node) => {
            const nextChecked = targetSet.has(node.value);
            if (node.checked !== nextChecked) {
                node.checked = nextChecked;
                node.dispatchEvent(new Event('change', { bubbles: true }));
            }
        });
    }
}

function ensureDynamicScheduleRows(form, draft) {
    const container = form.querySelector('#operating-hours-container');
    const addButton = form.querySelector('#add-operating-hours');
    if (!container || !addButton || !draft) return;

    const indices = new Set();
    const pattern = /^operating_hours\[(\d+)\]/;

    for (const name of [...Object.keys(draft.fields || {}), ...Object.keys(draft.checks || {})]) {
        const match = pattern.exec(name);
        if (match) indices.add(Number(match[1]));
    }

    const maxIndex = indices.size ? Math.max(...indices) : 0;
    let currentCount = container.querySelectorAll('.operating-hours-item').length;

    while (currentCount <= maxIndex) {
        addButton.click();
        const nextCount = container.querySelectorAll('.operating-hours-item').length;
        if (nextCount <= currentCount) break;
        currentCount = nextCount;
    }
}

function clearDraftsForPath(pathname) {
    try {
        const keysToRemove = [];
        for (let i = 0; i < window.sessionStorage.length; i += 1) {
            const key = window.sessionStorage.key(i);
            if (key && key.startsWith(`${DRAFT_PREFIX}${pathname}::`)) {
                keysToRemove.push(key);
            }
        }
        keysToRemove.forEach((key) => window.sessionStorage.removeItem(key));
    } catch {
        // Ignore storage errors.
    }
}

function readJson(key) {
    try {
        const raw = window.sessionStorage.getItem(key);
        return raw ? JSON.parse(raw) : null;
    } catch {
        return null;
    }
}

function writeJson(key, value) {
    try {
        window.sessionStorage.setItem(key, JSON.stringify(value));
    } catch {
        // Ignore storage errors.
    }
}

function removeKey(key) {
    try {
        window.sessionStorage.removeItem(key);
    } catch {
        // Ignore storage errors.
    }
}

function initFormPersistence() {
    const hasErrors = getMetaFlag('app-form-errors');
    const hasSuccess = getMetaFlag('app-form-success');
    const pending = readJson(PENDING_KEY);

    if (hasSuccess) {
        clearDraftsForPath(window.location.pathname);
        if (pending?.key) removeKey(`${DRAFT_PREFIX}${pending.key}`);
        removeKey(PENDING_KEY);
    } else if (pending && pending.path !== window.location.pathname) {
        if (pending.key) removeKey(`${DRAFT_PREFIX}${pending.key}`);
        removeKey(PENDING_KEY);
    } else if (pending && pending.path === window.location.pathname) {
        const draft = readJson(`${DRAFT_PREFIX}${pending.key}`);
        const matchingForm = [...document.querySelectorAll('form')].find(
            (form) => isEligibleForm(form) && getFormKey(form) === pending.key,
        );

        if (matchingForm && draft) {
            restoreFieldSet(matchingForm, draft, { onlyMissing: hasErrors });

            document.addEventListener('DOMContentLoaded', () => {
                window.setTimeout(() => {
                    ensureDynamicScheduleRows(matchingForm, draft);
                    restoreFieldSet(matchingForm, draft, { onlyMissing: hasErrors });
                }, 0);
            });
        }

        removeKey(PENDING_KEY);
    }

    document.addEventListener(
        'submit',
        (event) => {
            const form = event.target;
            if (!isEligibleForm(form)) return;
            const key = getFormKey(form);
            writeJson(`${DRAFT_PREFIX}${key}`, serializeForm(form));
        },
        { capture: true },
    );

    document.addEventListener('submit', (event) => {
        const form = event.target;
        if (!isEligibleForm(form) || event.defaultPrevented) return;
        writeJson(PENDING_KEY, {
            path: window.location.pathname,
            key: getFormKey(form),
            at: Date.now(),
        });
    });
}

initFormPersistence();
