const homeBody = document.getElementById('user-home-body');
const prefersReducedMotion = typeof window.matchMedia === 'function'
    && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

if (homeBody && !prefersReducedMotion && 'IntersectionObserver' in window) {
    document.querySelectorAll('[data-home-stagger]').forEach((group) => {
        Array.from(group.children)
            .filter((child) => child.hasAttribute('data-home-reveal'))
            .forEach((child, index) => child.style.setProperty('--home-reveal-delay', `${index * 90}ms`));
    });

    const revealItems = document.querySelectorAll('[data-home-reveal]');

    if (revealItems.length) {
        document.documentElement.classList.add('home-motion-ready');

        const observer = new IntersectionObserver((entries) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('home-visible');
                    observer.unobserve(entry.target);
                }
            });
        }, {
            threshold: 0.12,
            rootMargin: '0px 0px -6% 0px',
        });

        revealItems.forEach((item) => observer.observe(item));
    }
}

const favoriteStorageKey = (userId) => `denpasar-trip:favorites:user:${userId || 'guest'}`;
const readFavorites = (userId) => {
    try {
        const value = JSON.parse(window.localStorage.getItem(favoriteStorageKey(userId)) || '[]');
        return Array.isArray(value) ? value.filter((item) => item && item.id) : [];
    } catch {
        return [];
    }
};

const syncFavoriteButtons = () => {
    document.querySelectorAll('[data-destination-favorite]').forEach((button) => {
        const isFavorite = readFavorites(button.dataset.userId).some((item) => String(item.id) === String(button.dataset.destinationId));
        button.setAttribute('aria-pressed', String(isFavorite));
        button.setAttribute('aria-label', `${isFavorite ? 'Hapus' : 'Tambahkan'} ${button.dataset.name} ${isFavorite ? 'dari' : 'ke'} favorit`);
        button.classList.toggle('text-[#B94C4C]', isFavorite);
        button.classList.toggle('dark:text-[#FF8A8A]', isFavorite);
        const heart = button.querySelector('svg');
        if (heart) {
            heart.setAttribute('fill', isFavorite ? 'currentColor' : 'none');
            heart.setAttribute('stroke-width', isFavorite ? '1.4' : '1.8');
        }
    });
};

const renderProfileFavorites = () => {
    const section = document.querySelector('[data-profile-favorites]');
    if (!section) return;

    const list = section.querySelector('[data-profile-favorites-list]');
    const empty = section.querySelector('[data-profile-favorites-empty]');
    const favorites = readFavorites(section.dataset.userId);
    list.querySelectorAll('[data-profile-favorite-card]').forEach((card) => card.remove());
    if (empty) empty.hidden = favorites.length > 0;

    const categoryBadgeClasses = {
        Nature: 'bg-nature-bg text-nature-text dark:bg-[rgba(37,82,52,.6)] dark:text-[#A7D9A8] dark:ring-1 dark:ring-[#A7D9A8]/20',
        Culture: 'bg-culture-bg text-culture-text dark:bg-[rgba(111,78,24,.58)] dark:text-[#F0D08C] dark:ring-1 dark:ring-[#F0D08C]/20',
        Art: 'bg-art-bg text-art-text dark:bg-[rgba(92,61,125,.58)] dark:text-[#D9B8F3] dark:ring-1 dark:ring-[#D9B8F3]/20',
        Culinary: 'bg-culinary-bg text-culinary-text dark:bg-[rgba(132,65,39,.58)] dark:text-[#FFC09E] dark:ring-1 dark:ring-[#FFC09E]/20',
        Shopping: 'bg-shopping-bg text-shopping-text dark:bg-[rgba(35,82,117,.58)] dark:text-[#AED7F5] dark:ring-1 dark:ring-[#AED7F5]/20',
    };

    favorites.forEach((destination) => {
        const card = document.createElement('article');
        card.dataset.profileFavoriteCard = '';
        card.className = 'group relative flex min-w-0 min-h-[340px] flex-col overflow-hidden rounded-[22px] border border-white/75 bg-[linear-gradient(145deg,rgba(255,255,255,.82),rgba(255,252,248,.68))] shadow-[0_10px_26px_rgba(20,31,40,.09),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-xl transition duration-200 hover:-translate-y-1.5 hover:scale-[1.015] hover:border-[#E4D2C1] hover:shadow-[0_20px_36px_rgba(20,31,40,.16)] dark:border-[#A4D4C3]/15 dark:bg-[linear-gradient(145deg,rgba(34,56,51,.86),rgba(20,35,32,.78))] dark:shadow-[0_14px_30px_rgba(0,0,0,.3)] dark:hover:border-[#E38B6D]/45';

        const imageWrap = document.createElement('div');
        imageWrap.className = 'relative h-[174px] shrink-0 overflow-hidden bg-[#EEE8E0] dark:bg-[#14211F]';
        if (destination.image) {
            const image = document.createElement('img');
            image.src = destination.image;
            image.alt = destination.name || 'Destinasi favorit';
            image.loading = 'lazy';
            image.className = 'h-full w-full object-cover transition duration-500 group-hover:scale-[1.035]';
            imageWrap.append(image);
        } else {
            const emptyImg = document.createElement('div');
            emptyImg.className = 'grid h-full w-full place-items-center text-xs text-[#777] dark:text-[#C5CBC8]';
            emptyImg.textContent = 'Gambar belum tersedia';
            imageWrap.append(emptyImg);
        }
        card.append(imageWrap);

        if (destination.detailUrl) {
            const detailBtn = document.createElement('button');
            detailBtn.type = 'button';
            detailBtn.className = 'absolute inset-0 z-10 cursor-pointer rounded-[inherit] border-0 bg-transparent focus-visible:outline-2 focus-visible:outline-offset-[-4px] focus-visible:outline-[#C66A4A]';
            detailBtn.dataset.destinationDetail = '';
            detailBtn.dataset.detailUrl = destination.detailUrl;
            detailBtn.setAttribute('aria-label', `Lihat detail ${destination.name || 'destinasi'}`);
            card.append(detailBtn);
        }

        const remove = document.createElement('button');
        remove.type = 'button';
        remove.className = 'absolute right-4 top-4 z-20 grid h-11 w-11 place-items-center rounded-full border border-white/80 bg-white/90 text-[#B94C4C] shadow-[0_4px_14px_rgba(20,31,40,.18)] backdrop-blur transition duration-200 hover:scale-105 active:scale-95 dark:border-white/20 dark:bg-[#14211F]/90 dark:text-[#FF8A8A]';
        remove.dataset.destinationFavoriteRemove = destination.id;
        remove.setAttribute('aria-label', `Hapus ${destination.name || 'destinasi'} dari favorit`);
        remove.innerHTML = '<svg class="h-5 w-5" viewBox="0 0 24 24" fill="currentColor" stroke="currentColor" stroke-width="1.4" aria-hidden="true"><path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.7l-1.1-1.1a5.5 5.5 0 0 0-7.8 7.8l1.1 1.1L12 21l7.8-7.5 1.1-1.1a5.5 5.5 0 0 0-.1-7.8Z"></path></svg>';
        card.append(remove);

        const content = document.createElement('div');
        content.className = 'flex min-h-0 flex-1 flex-col p-4';

        const badgeRow = document.createElement('div');
        badgeRow.className = 'mb-2 flex min-h-[28px] flex-wrap items-start gap-1.5';
        const catNames = (destination.categories || '').split(',').map((c) => c.trim()).filter(Boolean);
        (catNames.length ? catNames : ['Destinasi']).forEach((catName) => {
            const badge = document.createElement('span');
            badge.className = `inline-flex min-h-[24px] items-center rounded-full px-3 py-0.5 text-[11px] font-bold leading-tight whitespace-nowrap ${categoryBadgeClasses[catName] || 'bg-gray-100 text-gray-600 dark:bg-white/10 dark:text-[#D5DDD9]'}`;
            badge.textContent = catName;
            badgeRow.append(badge);
        });

        const title = document.createElement('h3');
        title.className = 'm-0 font-display text-[14px] font-bold leading-tight tracking-[-.02em] text-[#111820] dark:text-[#F5F2EB]';
        title.textContent = destination.name || 'Destinasi';

        const description = document.createElement('p');
        description.className = 'mt-2 line-clamp-2 text-[12px] leading-[1.45] text-[#666A6E] dark:text-[#C5CBC8]';
        description.textContent = destination.description || '';

        const footer = document.createElement('span');
        footer.className = 'ml-auto mt-auto inline-flex min-h-[28px] items-center justify-end gap-1.5 self-end pt-4 text-[12px] font-bold text-[#123B35] transition-colors duration-200 group-hover:text-[#B96142] dark:text-[#9AC7B8] dark:group-hover:text-[#E38B6D]';
        footer.innerHTML = 'Lihat Detail <svg class="h-3.5 w-3.5 transition-transform duration-200 group-hover:translate-x-1" viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M3 10h13M11 5l5 5-5 5"></path></svg>';

        content.append(badgeRow, title, description, footer);
        card.append(content);
        list.append(card);
    });

    if (!prefersReducedMotion && !window.__restoringScrollY) {
        list.querySelectorAll('[data-profile-favorite-card]').forEach((card, index) => {
            if (typeof card.animate !== 'function') return;
            const anim = card.animate(
                [
                    { opacity: 0, transform: 'translateY(12px) scale(0.98)' },
                    { opacity: 1, transform: 'translateY(0) scale(1)' },
                ],
                { duration: 340, delay: Math.min(index, 8) * 55, easing: 'cubic-bezier(.22, 1, .36, 1)', fill: 'backwards' },
            );
            anim.addEventListener('finish', () => anim.cancel(), { once: true });
        });
    }
};

document.addEventListener('click', (event) => {
    const favBtn = event.target instanceof Element
        ? event.target.closest('[data-destination-favorite], [data-destination-favorite-remove]')
        : null;
    if (!favBtn || prefersReducedMotion || typeof favBtn.animate !== 'function') return;
    favBtn.animate(
        [
            { transform: 'scale(1)' },
            { transform: 'scale(1.28)' },
            { transform: 'scale(0.92)' },
            { transform: 'scale(1)' },
        ],
        { duration: 320, easing: 'cubic-bezier(.22, 1, .36, 1)' },
    );
}, true);

window.addEventListener('denpasar:favorites-sync', syncFavoriteButtons);

syncFavoriteButtons();
renderProfileFavorites();

document.addEventListener('click', (event) => {
    const favoriteButton = event.target.closest('[data-destination-favorite]');
    const removeButton = event.target.closest('[data-destination-favorite-remove]');
    if (!favoriteButton && !removeButton) return;

    const section = favoriteButton?.closest('[data-destination-favorites]')
        || document.querySelector('[data-profile-favorites]');
    const userId = favoriteButton?.dataset.userId || section?.dataset.userId;
    const destinationId = favoriteButton?.dataset.destinationId || removeButton?.dataset.destinationFavoriteRemove;
    const favorites = readFavorites(userId);
    const existingIndex = favorites.findIndex((item) => String(item.id) === String(destinationId));

    if (existingIndex >= 0) {
        favorites.splice(existingIndex, 1);
    } else if (favoriteButton) {
        favorites.push({
            id: favoriteButton.dataset.destinationId,
            name: favoriteButton.dataset.name,
            image: favoriteButton.dataset.image,
            categories: favoriteButton.dataset.categories,
            description: favoriteButton.dataset.description,
            detailUrl: favoriteButton.dataset.detailUrl,
        });
    }

    try {
        window.localStorage.setItem(favoriteStorageKey(userId), JSON.stringify(favorites));
    } catch {
        return;
    }

    syncFavoriteButtons();
    renderProfileFavorites();
});
