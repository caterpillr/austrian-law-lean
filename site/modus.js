// Läuft vor dem ersten Zeichnen, damit die Seite nicht hell aufblitzt. Der Schlüssel „theme“ (light, dark, system) ist
// derselbe wie in der API-Dokumentation (doc-gen4, color-scheme.js): Eine Wahl gilt für beide.
document.documentElement.classList.add('js');  // style.css: Aufbau mit JavaScript gleich beim ersten Zeichnen
addEventListener('load', () => document.documentElement.classList.add('bereit'));  // falls das Grundmodul nicht lädt
const dunkelImSystem = matchMedia('(prefers-color-scheme: dark)');
let modusMerker = 'system';
try { modusMerker = localStorage.getItem('theme') || 'system'; } catch { /* Speicher gesperrt: wie das System */ }
function modusWahl() { return modusMerker; }
function modusAnwenden() {
  const dunkel = modusMerker === 'dark' || modusMerker !== 'light' && dunkelImSystem.matches;
  document.documentElement.dataset.theme = dunkel ? 'dark' : 'light';
  dispatchEvent(new Event('modus'));
}
function modusSetzen(wahl) {
  modusMerker = wahl;
  try { localStorage.setItem('theme', wahl); } catch { /* gilt dann nur für diese Seite */ }
  modusAnwenden();
}
dunkelImSystem.addEventListener('change', modusAnwenden);
modusAnwenden();
