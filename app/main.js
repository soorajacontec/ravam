const { app, BrowserWindow, Menu, shell, screen, nativeTheme } = require('electron');
const fs = require('fs');
const path = require('path');

app.commandLine.appendSwitch('autoplay-policy', 'no-user-gesture-required');
if (!app.requestSingleInstanceLock()) app.quit();

const stateFile = path.join(app.getPath('userData'), 'window-state.json');
const loadState = () => { try { return JSON.parse(fs.readFileSync(stateFile, 'utf8')); } catch { return {}; } };
const saveState = (win) => {
  try {
    const b = win.getNormalBounds();
    fs.writeFileSync(stateFile, JSON.stringify({ ...b, max: win.isMaximized() }));
  } catch {}
};

function createWindow() {
  const wa = screen.getPrimaryDisplay().workAreaSize;
  const st = loadState();
  // Desktop layout kicks in above 860px wide, so keep the minimum above it.
  const win = new BrowserWindow({
    width: st.width || Math.min(1280, wa.width),
    height: st.height || Math.min(820, wa.height),
    x: st.x, y: st.y,
    minWidth: 900, minHeight: 620,
    title: 'RAVAM', show: false,
    backgroundColor: nativeTheme.shouldUseDarkColors ? '#09121F' : '#E9EFF7',
    icon: path.join(__dirname, 'icons', 'icon-512.png'),
    autoHideMenuBar: true,
    webPreferences: { backgroundThrottling: false, spellcheck: false }
  });

  // Hidden menu keeps desktop shortcuts: F11 fullscreen, Ctrl+/-/0 zoom, Ctrl+Q quit, F5 reload.
  Menu.setApplicationMenu(Menu.buildFromTemplate([
    ...(process.platform === 'darwin' ? [{ role: 'appMenu' }, { role: 'editMenu' }, { role: 'windowMenu' }] : []),
    { label: 'View', submenu: [
      { role: 'togglefullscreen' }, { role: 'resetZoom' }, { role: 'zoomIn' }, { role: 'zoomOut' }, { role: 'reload' }
    ] },
    ...(process.platform === 'darwin' ? [] : [{ label: 'App', submenu: [{ role: 'quit' }] }])
  ]));
  win.setMenuBarVisibility(false);

  win.once('ready-to-show', () => { if (st.max) win.maximize(); win.show(); });
  win.on('close', () => saveState(win));
  win.loadFile(path.join(__dirname, 'index.html'));
  win.webContents.setWindowOpenHandler(({ url }) => { shell.openExternal(url); return { action: 'deny' }; });
  win.webContents.on('will-navigate', (e, url) => { if (!url.startsWith('file:')) { e.preventDefault(); shell.openExternal(url); } });
  return win;
}

let main;
app.whenReady().then(() => { main = createWindow(); });
app.on('second-instance', () => { if (main) { if (main.isMinimized()) main.restore(); main.focus(); } });
app.on('window-all-closed', () => app.quit());
