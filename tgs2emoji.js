// Положи .tgs (или .json) анимации Telegram в папку и назови файл эмодзи или его кодом:
//   🎰.tgs   или   1f3b0.tgs
// Запуск:  node tgs2emoji.js ПАПКА     -> создаст assets/e-<код>.json и обновит assets/e-index.json
const fs = require('fs'), path = require('path'), zlib = require('zlib');
const dir = process.argv[2]; if (!dir) { console.log('node tgs2emoji.js ПАПКА_С_TGS'); process.exit(1); }
const out = path.join(__dirname, 'assets'), idxF = path.join(out, 'e-index.json');
let idx = []; try { idx = JSON.parse(fs.readFileSync(idxF)); } catch {}
const hex = s => /^[0-9a-f-]+$/i.test(s) ? s.toLowerCase() : Array.from(s).map(c => c.codePointAt(0).toString(16)).filter(h => h !== 'fe0f').join('-');
for (const f of fs.readdirSync(dir)) {
  const ext = path.extname(f).toLowerCase(); if (ext !== '.tgs' && ext !== '.json') continue;
  const name = path.basename(f, ext); let buf = fs.readFileSync(path.join(dir, f));
  try { if (ext === '.tgs') buf = zlib.gunzipSync(buf); JSON.parse(buf.toString()); } catch { console.log('пропущен (не Lottie):', f); continue; }
  const h = hex(name); fs.writeFileSync(path.join(out, 'e-' + h + '.json'), buf); if (!idx.includes(h)) idx.push(h); console.log('ok', f, '->', 'e-' + h + '.json');
}
fs.writeFileSync(idxF, JSON.stringify(idx)); console.log('Готово. Всего своих анимаций:', idx.length);
