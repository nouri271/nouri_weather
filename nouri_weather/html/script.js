// ─────────────────────────────────────────────────────────────────
//  Raytrix Weather Manager  –  Rewritten UI Script
// ─────────────────────────────────────────────────────────────────

// FiveM NUI native – falls back to hardcoded name
const RESOURCE_NAME = (typeof GetParentResourceName === 'function')
    ? GetParentResourceName()
    : 'nouri_weather';

let currentWeather = 'CLEAR';
let currentHour    = 12;
let currentMinute  = 0;
let isFrozen       = false;
let weatherConfig  = null;

// ── NUI message listener ─────────────────────────────────────────
window.addEventListener('message', (e) => {
    const d = e.data;
    if      (d.action === 'openPanel')  openPanel(d);
    else if (d.action === 'closePanel') closePanel();
});

// ── Open / close ─────────────────────────────────────────────────
function openPanel(data) {
    weatherConfig  = data.config;
    currentWeather = data.weather  || 'CLEAR';
    currentHour    = Math.floor((data.time || 12) % 24);
    currentMinute  = 0;
    isFrozen       = data.frozen   || false;

    buildWeatherGrid();
    buildTimePresets();

    document.getElementById('freezeToggle').checked = isFrozen;
    updateStatus();

    document.getElementById('weatherPanel').classList.add('show');
    document.body.classList.add('ui-open');
}

function closePanel() {
    document.getElementById('weatherPanel').classList.remove('show');
    document.body.classList.remove('ui-open');
}

// ── Build weather buttons ────────────────────────────────────────
function buildWeatherGrid() {
    if (!weatherConfig?.weatherTypes) return;

    const grid = document.getElementById('weatherGrid');
    grid.innerHTML = '';

    weatherConfig.weatherTypes.forEach(w => {
        const btn = document.createElement('button');
        btn.className = 'weather-btn' + (w.value === currentWeather ? ' active' : '');
        btn.innerHTML = `<span class="wi">${w.icon}</span><span>${w.label}</span>`;

        btn.addEventListener('click', () => {
            document.querySelectorAll('.weather-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            setWeather(w.value);
        });

        grid.appendChild(btn);
    });
}

// ── Build time preset buttons ────────────────────────────────────
function buildTimePresets() {
    if (!weatherConfig?.timePresets) return;

    const container = document.getElementById('timePresets');
    container.innerHTML = '';

    weatherConfig.timePresets.forEach(p => {
        const btn = document.createElement('button');
        btn.className = 'time-preset-btn' + (p.value === currentHour ? ' active' : '');
        btn.innerHTML = `<span>${p.label}</span>`;

        btn.addEventListener('click', () => {
            document.querySelectorAll('.time-preset-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            setTimePreset(p.value);
        });

        container.appendChild(btn);
    });
}

// ── Fetch helpers ─────────────────────────────────────────────────
function nuiFetch(endpoint, payload) {
    return fetch(`https://${RESOURCE_NAME}/${endpoint}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
    }).then(r => r.json()).catch(() => {});
}

// ── Actions ───────────────────────────────────────────────────────
function setWeather(weather) {
    currentWeather = weather;
    updateStatus();
    nuiFetch('setWeather', { weather });
    showNotification('info', 'Weer gewijzigd', `Ingesteld op ${weather}`);;
}

function setTime(hour, minute) {
    currentHour   = hour;
    currentMinute = minute;
    updateStatus();
    nuiFetch('setTime', { hour, minute });
    showNotification('success', 'Tijd gewijzigd', `Ingesteld op ${fmtTime(hour, minute)}`);;
}

function setTimePreset(hour) {
    setTime(hour, 0);
}

function toggleFreezeTime(freeze) {
    isFrozen = freeze;
    updateStatus();
    nuiFetch('freezeTime', { freeze });
    showNotification(freeze ? 'info' : 'success',
        freeze ? 'Tijd bevroren' : 'Tijd hervat',
        freeze ? 'De tijd staat nu stil' : 'De tijd loopt weer normaal');
}

// ── Status update ─────────────────────────────────────────────────
function updateStatus() {
    document.getElementById('currentWeather').textContent = currentWeather;
    document.getElementById('currentTime').textContent    = fmtTime(currentHour, currentMinute);

    const freezeTxt = document.getElementById('freezeStatusText');
    if (freezeTxt) {
        freezeTxt.textContent = isFrozen ? 'Ja' : 'Nee';
        freezeTxt.classList.toggle('is-frozen', isFrozen);
    }
}

function fmtTime(h, m) {
    return `${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}`;
}

// ── Toast notifications ───────────────────────────────────────────
function showNotification(type, title, message, duration = 4000) {
    const container = document.getElementById('notification-container');
    if (!container) return;

    const existing = container.querySelectorAll('.notification');
    if (existing.length >= 5) removeNotification(existing[0]);

    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.innerHTML = `
        <div class="notification-left-bar"></div>
        <div class="notification-content">
            <div class="notification-title">${title}</div>
            <div class="notification-message">${message}</div>
        </div>
        <div class="notification-close"></div>
    `;

    notification.querySelector('.notification-close').onclick = () => removeNotification(notification);
    container.appendChild(notification);

    if (duration > 0) setTimeout(() => removeNotification(notification), duration);
}

function removeNotification(notification) {
    notification.classList.add('removing');
    setTimeout(() => { if (notification.parentNode) notification.parentNode.removeChild(notification); }, 300);
}

// ── DOM ready ─────────────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', () => {

    // Close button
    document.getElementById('closeBtn').addEventListener('click', () => {
        closePanel();
        nuiFetch('closePanel', {});
    });

    // Apply time button
    document.getElementById('setTimeBtn').addEventListener('click', () => {
        const hour   = Math.max(0, Math.min(23, parseInt(document.getElementById('hourInput').value) || 0));
        const minute = Math.max(0, Math.min(59, parseInt(document.getElementById('minuteInput').value) || 0));
        document.getElementById('hourInput').value   = hour;
        document.getElementById('minuteInput').value = minute;
        setTime(hour, minute);
    });

    // Freeze toggle
    document.getElementById('freezeToggle').addEventListener('change', (e) => {
        toggleFreezeTime(e.target.checked);
    });

    // Input clamp
    document.getElementById('hourInput').addEventListener('input', (e) => {
        let v = parseInt(e.target.value);
        if (v > 23) e.target.value = 23;
        if (v < 0)  e.target.value = 0;
    });

    document.getElementById('minuteInput').addEventListener('input', (e) => {
        let v = parseInt(e.target.value);
        if (v > 59) e.target.value = 59;
        if (v < 0)  e.target.value = 0;
    });

    // ESC to close
    document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape') {
            const panel = document.getElementById('weatherPanel');
            if (panel.classList.contains('show')) {
                closePanel();
                nuiFetch('closePanel', {});
            }
        }
    });
});

// ── Dev preview (F5) ─────────────────────────────────────────────
if (window.location.protocol === 'file:' || window.location.hostname === 'localhost') {
    document.addEventListener('keydown', (e) => {
        if (e.key === 'F5') {
            e.preventDefault();
            openPanel({
                weather: 'CLEAR',
                time: 12,
                frozen: false,
                config: {
                    weatherTypes: [
                        { value: 'EXTRASUNNY', label: 'Extra Zonnig',   icon: '☀️'  },
                        { value: 'CLEAR',      label: 'Helder',         icon: '🌤️' },
                        { value: 'CLOUDS',     label: 'Bewolkt',        icon: '☁️'  },
                        { value: 'OVERCAST',   label: 'Zwaar Bewolkt',  icon: '🌥️' },
                        { value: 'RAIN',       label: 'Regen',          icon: '🌧️' },
                        { value: 'CLEARING',   label: 'Opklarend',      icon: '⛅'  },
                        { value: 'THUNDER',    label: 'Onweer',         icon: '⛈️' },
                        { value: 'SMOG',       label: 'Smog',           icon: '🌫️' },
                        { value: 'FOGGY',      label: 'Mistig',         icon: '🌁'  },
                        { value: 'XMAS',       label: 'Sneeuw',         icon: '❄️'  },
                        { value: 'SNOWLIGHT',  label: 'Lichte Sneeuw',  icon: '🌨️' },
                        { value: 'BLIZZARD',   label: 'Sneeuwstorm',    icon: '🌨️' },
                    ],
                    timePresets: [
                        { value: 6,  label: 'Ochtend (06:00)' },
                        { value: 12, label: 'Middag (12:00)'  },
                        { value: 18, label: 'Avond (18:00)'   },
                        { value: 0,  label: 'Nacht (00:00)'   },
                    ]
                }
            });
        }
    });
}