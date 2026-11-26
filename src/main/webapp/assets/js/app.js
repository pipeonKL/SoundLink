document.addEventListener('DOMContentLoaded', () => {
    const toggle = document.getElementById('navToggle');
    const links = document.getElementById('navLinks');
    const actions = document.getElementById('navActions');
    if (toggle) {
        toggle.addEventListener('click', () => {
            links.classList.toggle('open');
            actions.classList.toggle('open');
        });
    }

    const params = new URLSearchParams(window.location.search);
    const msg = params.get('msg');
    if (msg === 'login_ok') showToast('✅ Sesión iniciada correctamente en SoundLink');
    if (msg === 'register_ok') showToast('🎉 ¡Cuenta creada y guardada en PostgreSQL!');
    if (msg === 'logout') showToast('👋 Has cerrado sesión');
    if (msg === 'cotizacion_ok') showToast('📩 Solicitud y oferta guardadas en PostgreSQL');
    if (msg === 'solicitud_ok') showToast('🏟️ Solicitud de fecha guardada en PostgreSQL');

    initVenueFilters();
    initArtistFilters();
});

function showToast(text) {
    const toast = document.getElementById('toastMsg');
    if (!toast) return;
    toast.textContent = text;
    toast.classList.add('show');
    setTimeout(() => toast.classList.remove('show'), 4200);
}

function openModal(id) {
    const el = document.getElementById(id);
    if (el) el.classList.add('open');
}

function closeModal(id) {
    const el = document.getElementById(id);
    if (el) el.classList.remove('open');
}

function enviarAnomalia(e) {
    e.preventDefault();
    closeModal('modalAnomalia');
    e.target.reset();
    showToast('🛡️ Reporte de anomalía enviado al administrador del sistema');
}

function togglePassword(inputId, btn) {
    const input = document.getElementById(inputId);
    if (!input) return;
    if (input.type === 'password') {
        input.type = 'text';
        btn.textContent = 'Ocultar';
    } else {
        input.type = 'password';
        btn.textContent = 'Ver';
    }
}

function selectRole(el, roleValue) {
    document.querySelectorAll('.role-option').forEach(opt => opt.classList.remove('selected'));
    el.classList.add('selected');
    const hidden = document.getElementById('rolInput');
    if (hidden) hidden.value = roleValue;
}

function switchTab(btn, paneId) {
    const container = btn.closest('.modal-box');
    container.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
    container.querySelectorAll('.tab-pane').forEach(p => p.classList.remove('active'));
    btn.classList.add('active');
    const pane = document.getElementById(paneId);
    if (pane) pane.classList.add('active');
}

function initVenueFilters() {
    const cards = document.querySelectorAll('.venue-card');
    if (!cards.length) return;

    const searchInput = document.getElementById('venueSearch');
    const citySelect = document.getElementById('venueCity');
    const typeSelect = document.getElementById('venueType');
    const capacitySelect = document.getElementById('venueCapacity');
    const genreSelect = document.getElementById('venueGenre');
    const modalitySelect = document.getElementById('venueModality');
    const equipChecks = document.querySelectorAll('.venue-equip-check');
    const countLabel = document.getElementById('venuesCount');

    function applyFilters() {
        const q = (searchInput?.value || '').toLowerCase();
        const city = citySelect?.value || '';
        const type = typeSelect?.value || '';
        const cap = capacitySelect?.value || '';
        const genre = genreSelect?.value || '';
        const mod = modalitySelect?.value || '';
        const reqEquips = Array.from(equipChecks).filter(c => c.checked).map(c => c.value);

        let visible = 0;
        cards.forEach(card => {
            const name = card.dataset.name.toLowerCase();
            const cCity = card.dataset.city;
            const cType = card.dataset.type;
            const cCap = card.dataset.capacity;
            const cGenres = card.dataset.genres;
            const cMod = card.dataset.modality;
            const cEquip = card.dataset.equip;

            const matchQ = !q || name.includes(q) || cCity.toLowerCase().includes(q);
            const matchCity = !city || cCity === city;
            const matchType = !type || cType === type;
            const matchCap = !cap || cCap === cap;
            const matchGenre = !genre || cGenres.includes(genre);
            const matchMod = !mod || cMod === mod;
            const matchEquip = reqEquips.every(eq => cEquip.includes(eq));

            if (matchQ && matchCity && matchType && matchCap && matchGenre && matchMod && matchEquip) {
                card.style.display = 'flex';
                visible++;
            } else {
                card.style.display = 'none';
            }
        });
        if (countLabel) countLabel.textContent = `${visible} venues encontrados`;
    }

    [searchInput, citySelect, typeSelect, capacitySelect, genreSelect, modalitySelect].forEach(el => {
        if (el) el.addEventListener('input', applyFilters);
    });
    equipChecks.forEach(c => c.addEventListener('change', applyFilters));
}

function resetVenueFilters() {
    document.querySelectorAll('#venuesFilters input[type="text"], #venuesFilters select').forEach(el => el.value = '');
    document.querySelectorAll('#venuesFilters input[type="checkbox"]').forEach(el => el.checked = false);
    document.querySelectorAll('.venue-card').forEach(c => c.style.display = 'flex');
    const countLabel = document.getElementById('venuesCount');
    if (countLabel) countLabel.textContent = `${document.querySelectorAll('.venue-card').length} venues encontrados`;
}

function openVenueDetail(card) {
    document.getElementById('vModalTitle').textContent = card.dataset.name;
    document.getElementById('vModalMeta').textContent = `${card.dataset.type} • ${card.dataset.location} • Aforo: ${card.dataset.aforo} personas`;
    document.getElementById('vModalDesc').textContent = card.dataset.desc;
    document.getElementById('vModalMod').textContent = card.dataset.modality;
    document.getElementById('vModalEquip').textContent = card.dataset.equip;
    document.getElementById('vModalGenres').textContent = card.dataset.genres;
    document.getElementById('vDestinoInput').value = card.dataset.name;
    openModal('modalVenueDetail');
}

function initArtistFilters() {
    const cards = document.querySelectorAll('.artist-card');
    if (!cards.length) return;

    const availCheck = document.getElementById('artAvailable');
    const budgetSelect = document.getElementById('artBudget');
    const formatSelect = document.getElementById('artFormat');
    const genreSelect = document.getElementById('artGenre');
    const citySelect = document.getElementById('artCity');
    const eventSelect = document.getElementById('artEvent');
    const modelSelect = document.getElementById('artModel');
    const ratingSelect = document.getElementById('artRating');
    const countLabel = document.getElementById('artistsCount');

    function applyFilters() {
        const onlyAvail = availCheck?.checked || false;
        const budget = budgetSelect?.value || '';
        const format = formatSelect?.value || '';
        const genre = genreSelect?.value || '';
        const city = citySelect?.value || '';
        const evType = eventSelect?.value || '';
        const model = modelSelect?.value || '';
        const minRating = parseFloat(ratingSelect?.value || '0');

        let visible = 0;
        cards.forEach(card => {
            const isAvail = card.dataset.available === 'true';
            const cBudget = card.dataset.budget;
            const cFormat = card.dataset.format;
            const cGenres = card.dataset.genres;
            const cCity = card.dataset.city;
            const cEvent = card.dataset.event;
            const cModel = card.dataset.model;
            const cRating = parseFloat(card.dataset.rating || '0');

            const matchAvail = !onlyAvail || isAvail;
            const matchBudget = !budget || cBudget === budget;
            const matchFormat = !format || cFormat === format;
            const matchGenre = !genre || cGenres.includes(genre);
            const matchCity = !city || cCity === city;
            const matchEvent = !evType || cEvent === evType;
            const matchModel = !model || cModel === model;
            const matchRating = cRating >= minRating;

            if (matchAvail && matchBudget && matchFormat && matchGenre && matchCity && matchEvent && matchModel && matchRating) {
                card.style.display = 'flex';
                visible++;
            } else {
                card.style.display = 'none';
            }
        });
        if (countLabel) countLabel.textContent = `${visible} artistas encontrados`;
    }

    [availCheck, budgetSelect, formatSelect, genreSelect, citySelect, eventSelect, modelSelect, ratingSelect].forEach(el => {
        if (el) el.addEventListener('change', applyFilters);
    });
}

function resetArtistFilters() {
    document.querySelectorAll('#artistsFilters select').forEach(el => el.value = '');
    const avail = document.getElementById('artAvailable');
    if (avail) avail.checked = false;
    document.querySelectorAll('.artist-card').forEach(c => c.style.display = 'flex');
    const countLabel = document.getElementById('artistsCount');
    if (countLabel) countLabel.textContent = `${document.querySelectorAll('.artist-card').length} artistas encontrados`;
}

function openArtistDetail(card) {
    document.getElementById('aModalName').textContent = card.dataset.name;
    document.getElementById('aModalSub').textContent = `${card.dataset.format} • ${card.dataset.city} • ${card.dataset.rating} ⭐ (${card.dataset.reviews} reseñas)`;
    document.getElementById('aModalBio').textContent = card.dataset.bio;
    document.getElementById('aBasePrice').textContent = card.dataset.price;
    document.getElementById('aIdMusicoInput').value = card.dataset.id;
    document.getElementById('aDestinoInput').value = card.dataset.name;
    document.getElementById('aQrCodeName').textContent = `soundlink.com.co/perfil/${card.dataset.name.toLowerCase().replace(/\s+/g, '-')}`;
    openModal('modalArtistDetail');
}
