const { logger, MAX_RECONNECT_ATTEMPTS } = require('./config');
const { getSettings, updateSettings } = require('./db');
const { usePostgresAuthState, clearPostgresSession } = require('./pg-auth');

const WA_VERSION_TTL_MS = 6 * 60 * 60 * 1000; // Refresh cached WA Web version every 6 hours

let globalSocket = null;
let isSocketOpen = false;
let isInitializing = false;
let cachedWaVersion = null; // { version: number[], fetchedAt: number } | null
let globalConnectionTimeout = null;
let reconnectTimer = null;
let reconnectAttempts = 0;

async function resolveWaVersion(baileys) {
  const { fetchLatestWaWebVersion, fetchLatestBaileysVersion } = baileys;

  if (cachedWaVersion && Date.now() - cachedWaVersion.fetchedAt < WA_VERSION_TTL_MS) {
    console.log(`📱 Using cached WhatsApp protocol v${cachedWaVersion.version.join('.')}`);
    return cachedWaVersion.version;
  }

  // Tier 1: Live WhatsApp Web sw.js
  if (typeof fetchLatestWaWebVersion === 'function') {
    const waWebRes = await fetchLatestWaWebVersion();
    if (waWebRes?.isLatest && Array.isArray(waWebRes.version)) {
      cachedWaVersion = { version: waWebRes.version, fetchedAt: Date.now() };
      console.log(`📱 Fetched live WhatsApp Web protocol v${waWebRes.version.join('.')}`);
      return waWebRes.version;
    }
    console.warn('⚠️ fetchLatestWaWebVersion failed, falling back to Baileys GitHub version:', waWebRes?.error?.message || 'unknown');
  }

  // Tier 2: Baileys GitHub Defaults/index.ts
  const baileysRes = await fetchLatestBaileysVersion();
  if (baileysRes?.isLatest && Array.isArray(baileysRes.version)) {
    cachedWaVersion = { version: baileysRes.version, fetchedAt: Date.now() };
    console.log(`📱 Fetched WhatsApp protocol v${baileysRes.version.join('.')}, isLatest: true`);
    return baileysRes.version;
  }

  // Tier 3: Bundled fallback (do not cache so next attempt retries online)
  cachedWaVersion = null;
  console.warn(`⚠️ Using bundled WhatsApp protocol fallback v${baileysRes.version.join('.')} (not cached)`);
  return baileysRes.version;
}

async function initWhatsappSocket() {
  clearTimeout(reconnectTimer);
  clearTimeout(globalConnectionTimeout);

  if (isInitializing) {
    console.log('⏳ WhatsApp initialization already in progress, skipping...');
    return;
  }

  isInitializing = true;
  console.log('🚀 Starting WhatsApp connection...');

  try {
    const baileys = await import('@whiskeysockets/baileys');
    const makeWASocket = baileys.default;
    const { DisconnectReason, Browsers } = baileys;

    const settings = await getSettings();

    // Dead-man switch: do not auto-start if explicitly disconnected
    if (settings.status === 'disconnected') {
      console.log('🛑 DB is set to disconnected. Aborting startup to prevent zombie loops.');
      isInitializing = false;
      reconnectAttempts = 0;
      return;
    }

    await updateSettings(settings.id, { status: 'connecting', qr_code: null });

    const { state, saveCreds } = await usePostgresAuthState(baileys);

    const versionToUse = await resolveWaVersion(baileys);

    const sock = makeWASocket({
      version: versionToUse,
      auth: state,
      browser: Browsers.ubuntu('Chrome'),
      logger: logger,
      fireInitQueries: false,
      syncFullHistory: false, // Prevent high memory usage / OOM
      markOnlineOnConnect: false,
    });

    globalSocket = sock;

    // 90-second watchdog timer for scanning QR code
    globalConnectionTimeout = setTimeout(async () => {
      if (globalSocket === sock) {
        console.log('⏱️ WhatsApp QR pairing timed out after 90s. Terminating socket...');
        const prev = globalSocket;
        globalSocket = null;
        isSocketOpen = false;
        reconnectAttempts = 0;
        cachedWaVersion = null;
        try { prev.end(undefined); } catch (e) { /* ignore */ }
        await clearPostgresSession();
        await updateSettings(settings.id, { status: 'disconnected', qr_code: null });
      }
    }, 90000);

    sock.ev.on('creds.update', saveCreds);

    // Ignore history sync to avoid memory pressure
    sock.ev.on('messaging-history.set', () => {});

    sock.ev.on('connection.update', async (update) => {
      const { connection, lastDisconnect, qr } = update;

      if (qr) {
        console.log('📱 New WhatsApp QR code generated!');
        await updateSettings(settings.id, { status: 'connecting', qr_code: qr });
      }

      if (connection === 'open') {
        if (globalSocket !== sock) return;
        clearTimeout(globalConnectionTimeout);
        isSocketOpen = true;
        reconnectAttempts = 0;
        console.log('✅ WhatsApp connected successfully!');

        let ownerPhone = undefined;
        let ownerName = undefined;

        if (sock.user && sock.user.id) {
          const rawJid = sock.user.id;
          const numOnly = rawJid.split(':')[0].split('@')[0];
          // Normalize Indian 12-digit number (91xxxxxxxxxx -> xxxxxxxxxx)
          ownerPhone = (numOnly.length === 12 && numOnly.startsWith('91')) ? numOnly.slice(2) : numOnly;
          ownerName = sock.user.name || sock.user.notify || sock.user.verifiedName || '';
          console.log(`👤 Paired WhatsApp account: ${ownerName ? ownerName + ' ' : ''}(${ownerPhone})`);
        }

        await updateSettings(settings.id, {
          status: 'connected',
          qr_code: null,
          ...(ownerPhone ? { owner_phone: ownerPhone } : {}),
          ...(ownerName !== undefined ? { owner_name: ownerName } : {}),
        });
      }

      if (connection === 'close') {
        clearTimeout(globalConnectionTimeout);
        const statusCode = lastDisconnect?.error?.output?.statusCode;
        console.log(`❌ WhatsApp disconnected (code: ${statusCode}).`);

        if (globalSocket !== sock) {
          console.log('🛑 Stale/replaced socket closed; ignoring DB update.');
          return;
        }

        isSocketOpen = false;

        if (statusCode === 405) {
          console.log('⚠️ WhatsApp rejected protocol version (code: 405). Invalidating cached version.');
          cachedWaVersion = null;
        }

        if (statusCode === DisconnectReason.loggedOut) {
          console.log('🛑 Session logged out from device. Clearing session from PostgreSQL.');
          globalSocket = null;
          isInitializing = false;
          reconnectAttempts = 0;
          cachedWaVersion = null;
          await clearPostgresSession();
          await updateSettings(settings.id, { status: 'disconnected', qr_code: null });
        } else {
          // Transient disconnect or 515 handshake restart: retry without wiping DB session
          reconnectAttempts++;
          if (reconnectAttempts > MAX_RECONNECT_ATTEMPTS) {
            console.log(`🛑 Max reconnect attempts (${MAX_RECONNECT_ATTEMPTS}) reached (code: ${statusCode}). Stopping reconnects.`);
            globalSocket = null;
            isInitializing = false;
            reconnectAttempts = 0;
            await updateSettings(settings.id, { status: 'disconnected', qr_code: null });
          } else {
            console.log(`🔄 Reconnecting in 5s (code: ${statusCode}, attempt ${reconnectAttempts}/${MAX_RECONNECT_ATTEMPTS})...`);
            isInitializing = false;
            reconnectTimer = setTimeout(() => initWhatsappSocket(), 5000);
          }
        }
      }
    });

    isInitializing = false;
  } catch (error) {
    isInitializing = false;
    console.error('❌ WhatsApp initialization failed:', error);
    throw error;
  }
}

async function connectWhatsapp() {
  if (isInitializing) {
    console.log('⏳ WhatsApp connection already initializing...');
    return;
  }

  clearTimeout(globalConnectionTimeout);
  clearTimeout(reconnectTimer);
  reconnectAttempts = 0;
  isSocketOpen = false;

  const prevSocket = globalSocket;
  globalSocket = null;
  if (prevSocket) {
    try { prevSocket.end(undefined); } catch (e) { /* ignore */ }
  }

  const settings = await getSettings();
  if (settings.status !== 'connected') {
    await clearPostgresSession();
  }
  await updateSettings(settings.id, { status: 'connecting', qr_code: null });

  initWhatsappSocket().catch((err) => {
    console.error('WhatsApp startup error:', err.message);
  });
}

async function disconnectWhatsapp() {
  clearTimeout(globalConnectionTimeout);
  clearTimeout(reconnectTimer);
  reconnectAttempts = 0;
  isSocketOpen = false;

  const prevSocket = globalSocket;
  globalSocket = null;
  if (prevSocket) {
    try {
      prevSocket.end(undefined);
    } catch (e) {
      console.error('Error closing socket:', e.message);
    }
  }

  isInitializing = false;
  cachedWaVersion = null;

  const settings = await getSettings();
  await updateSettings(settings.id, { status: 'disconnected', qr_code: null });
  await clearPostgresSession();
  console.log('✅ WhatsApp disconnected and PostgreSQL session cleared.');
}

function getGlobalSocket() {
  return globalSocket;
}

function isWhatsappReady() {
  return Boolean(globalSocket && isSocketOpen);
}

module.exports = {
  initWhatsappSocket,
  connectWhatsapp,
  disconnectWhatsapp,
  getGlobalSocket,
  isWhatsappReady,
  clearPostgresSession,
};

