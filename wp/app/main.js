const { app, BrowserWindow } = require('electron'); const fs = require('fs');
app.whenReady().then(() => {
  const w = new BrowserWindow({ width: 600, height: 400 });
  w.loadURL('about:blank');
  w.webContents.once('did-finish-load', () => {
    const first = w.isVisible();
    if (process.env.FIX && !w.isVisible()) w.show();
    setTimeout(() => { fs.writeFileSync(process.env.OUT, JSON.stringify({ first, later: w.isVisible(), focused: w.isFocused() })); setTimeout(() => app.quit(), 3000); }, 1500);
  });
});
