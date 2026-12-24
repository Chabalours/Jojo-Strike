const { app, BrowserWindow, shell, session } = require('electron');
const path = require('path');
app.commandLine.appendSwitch('autoplay-policy', 'no-user-gesture-required');
app.commandLine.appendSwitch('force_high_performance_gpu');
if (!app.requestSingleInstanceLock()) app.quit();
let w;
app.on('second-instance', () => { if (w) { if (w.isMinimized()) w.restore(); w.focus(); } });
app.whenReady().then(() => {
  // le jeu est entièrement hors ligne : aucune requête réseau
  session.defaultSession.webRequest.onBeforeRequest({ urls: ['http://*/*', 'https://*/*'] }, (d, cb) => cb({ cancel: true }));
  session.defaultSession.setPermissionRequestHandler((wc, p, cb) => cb(p === 'fullscreen' || p === 'pointerLock'));
  w = new BrowserWindow({ width: 1280, height: 760, minWidth: 720, minHeight: 480, backgroundColor: '#10261f', show: false, autoHideMenuBar: true, icon: path.join(__dirname, 'icon.png'), webPreferences: { contextIsolation: true, nodeIntegration: false, sandbox: true } });
  w.removeMenu();
  w.once('ready-to-show', () => { w.maximize(); w.show(); });
  w.webContents.setWindowOpenHandler(() => ({ action: 'deny' }));
  w.webContents.on('will-navigate', e => e.preventDefault());
  w.webContents.on('before-input-event', (e, i) => { if (i.type === 'keyDown' && i.key === 'F11') { w.setFullScreen(!w.isFullScreen()); e.preventDefault(); } });
  w.loadFile(path.join(__dirname, 'index.html'));
  if (process.env.JOJO_TEST) w.webContents.on('did-finish-load', () => setTimeout(async () => {
    const r = await w.webContents.executeJavaScript("(async()=>{localStorage.essai='ok';await document.fonts.ready;return JSON.stringify({menu:!document.getElementById('menu').hidden,titre:document.fonts.check(\"40px 'Bowlby One'\"),boutons:[...document.querySelectorAll('#menu .btns button')].filter(b=>!b.hidden).map(b=>b.textContent),ls:localStorage.essai,gl:!!document.getElementById('c').getContext('webgl2')})})()");
    require('fs').writeFileSync(process.env.JOJO_TEST, r); app.quit();
  }, 15000));
});
app.on('window-all-closed', () => app.quit());
