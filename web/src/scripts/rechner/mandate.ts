// Mandatsrechner der Seite „Nationalratswahl“: Oberfläche zu `mandate-regeln.ts`. Ohne JavaScript bleiben die Erklärung
// und die ausgerechnete Beispieltabelle der Seite stehen; mit JavaScript ersetzt der Rechner die Tabelle.
import { MITGLIEDER, drittes, landeswahlkreis, liesZahl, ueberSperrklausel, type Ergebnis, type Partei } from './mandate-regeln';

/** Ungültige Eingaben je Feld (Schlüssel `data-k`): der Text bleibt stehen, die Meldung wird gezeigt. */
type Fehler = Map<string, { text: string; meldung: string }>;
interface Zeile extends Partei { name: string; fehler?: Fehler }
interface LandZeile { name: string; regional: number[]; bundesweit: boolean; fehler?: Fehler }

// Erfundene Parteien und erfundene Zahlen (keine Wahlergebnisse)
const BUND: Zeile[] = [
  ['A', 1290000, 30, 36], ['B', 1150000, 26, 32], ['C', 1030000, 24, 29], ['D', 420000, 6, 8], ['E', 395000, 4, 6],
  ['F', 150000, 0, 0],
].map(([name, stimmen, grundmandate, vorher]) => ({ name: `Partei ${name as string}`, stimmen: stimmen as number,
  grundmandate: grundmandate as number, vorher: vorher as number, bundesvorschlag: true }));
const LAND: LandZeile[] = [
  { name: 'Partei A', regional: [52000, 41000], bundesweit: true },
  { name: 'Partei B', regional: [38000, 47000], bundesweit: true },
  { name: 'Partei C', regional: [30000, 25000], bundesweit: true },
  { name: 'Partei D', regional: [6000, 5000], bundesweit: false },
];
const LAND_MANDATE = 12;

const esc = (s: string) => s.replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
const zahl = (n: number) => n.toLocaleString('de-AT');
/** Prozent auf zwei Stellen abgeschnitten, damit 3,999 % nicht als 4,00 % erscheint. */
const prozent = (s: number, gesamt: number) =>
  gesamt ? (Math.floor(s * 10000 / gesamt) / 100).toLocaleString('de-AT', { minimumFractionDigits: 2 }) + ' %' : '–';
const MAX_STIMMEN = 100_000_000;
const feld = (i: number, k: string, wert: number | string, label: string, fehler?: Fehler) => {
  const f = fehler?.get(k);
  return `<input type="text" data-i="${i}" data-k="${k}" value="${esc(f ? f.text : String(wert))}" aria-label="${esc(label)}"`
    + (k === 'name' ? '' : ' inputmode="numeric"') + (f ? ' aria-invalid="true">' : '>');
};

/** Liest ein Zahlenfeld; bei ungültiger Eingabe bleibt der alte Wert, und die Meldung wird gemerkt. */
function uebernehmen(t: HTMLInputElement, p: { fehler?: Fehler }, k: string, hoechstens: number, setzen: (n: number) => void): void {
  const l = liesZahl(t.value, hoechstens);
  p.fehler ??= new Map();
  if ('fehler' in l) p.fehler.set(k, { text: t.value, meldung: l.fehler }); else { p.fehler.delete(k); setzen(l.wert); }
  t.setAttribute('aria-invalid', String('fehler' in l));
}

const meldungen = (ps: { name: string; fehler?: Fehler }[], weitere: string[] = []) => {
  const alle = [...weitere, ...ps.flatMap((p) => [...(p.fehler?.values() ?? [])].map((f) => `${p.name}: ${f.meldung}`))];
  return alle.length ? `<p class="warnung">Nicht gerechnet. ${alle.map(esc).join('. ')}.</p>` : '';
};

/** Die Beschriftungen für Bildschirmleser nach einer Änderung des Namens. */
function beschriften(feldsatz: Element, alt: string, neu: string): void {
  feldsatz.querySelectorAll('[aria-label]').forEach((e) => {
    const l = e.getAttribute('aria-label')!;
    if (!l.startsWith('Name der') && alt !== neu) e.setAttribute('aria-label', l.replace(alt, () => neu));
  });
}

/** Nach dem Löschen der Partei `i`: Fokus auf den nächsten Löschen-Knopf, sonst auf „Partei hinzufügen“. */
function fokusNachLoeschen(wurzel: Element, i: number, anzahl: number): void {
  const b = wurzel.querySelector<HTMLButtonElement>(`[data-weg="${Math.min(i, anzahl - 1)}"]`);
  (b && !b.disabled ? b : wurzel.querySelector<HTMLButtonElement>('.neu'))?.focus();
}

function grund(p: Zeile, i: number, ps: Zeile[], e: Ergebnis): string {
  const gesamt = ps.reduce((a, x) => a + x.stimmen, 0);
  const vier = gesamt > 0 && gesamt <= 25 * p.stimmen;
  if (!ueberSperrklausel(p.stimmen, gesamt, p.grundmandate)) return 'draußen: unter 4 % und kein Grundmandat';
  if (!p.bundesvorschlag) return 'kein Bundeswahlvorschlag: keine Mandate im 3. Verfahren';
  const drin = vier ? 'drin: mindestens 4 %' : 'drin: nur durch Grundmandat';
  if (e.art === 'verteilt' && !e.teilnahme[i]) return `${drin}; behält wegen Überhang die Mandate aus dem 1. und 2. Verfahren`;
  return drin;
}

/** Halbkreis der 183 Sitze: je Partei ein Block, geloste Sitze als offene Kreise am Ende. */
function halbkreis(mandate: number[], offen: number, namen: string[]): string {
  const reihen = 7, r0 = 46, dr = 13, radien = Array.from({ length: reihen }, (_, i) => r0 + i * dr);
  const laenge = radien.reduce((a, b) => a + b);
  const anz = radien.map((r) => Math.round(MITGLIEDER * r / laenge));
  anz[reihen - 1]! += MITGLIEDER - anz.reduce((a, b) => a + b);
  const punkte: [number, number, number][] = [];
  anz.forEach((n, i) => {
    for (let k = 0; k < n; k++) {
      const w = Math.PI * (1 - k / (n - 1));
      punkte.push([w, 130 + radien[i]! * Math.cos(w), 130 - radien[i]! * Math.sin(w)]);
    }
  });
  punkte.sort((a, b) => b[0] - a[0]);
  const farben: string[] = [];
  mandate.forEach((m, i) => { for (let k = 0; k < m; k++) farben.push(`p${i % 8}`); });
  for (let k = 0; k < offen; k++) farben.push('offen');
  const titel = 'Sitzverteilung: ' + mandate.map((m, i) => `${namen[i]} ${m}`).join(', ')
    + (offen ? `, ${offen} werden gelost` : '');
  return `<svg viewBox="0 0 260 136" role="img" aria-label="${esc(titel)}">`
    + punkte.map((p, i) => `<circle class="${farben[i] ?? ''}" cx="${p[1].toFixed(1)}" cy="${p[2].toFixed(1)}" r="4.4"/>`).join('')
    + '</svg>';
}

const FEHLER: Record<string, string> = {
  unstimmig: 'Die Eingaben passen nicht zum Gesetz: Ein Grundmandat zählt zu den Mandaten aus dem 1. und 2. Verfahren; solche Mandate hat nur, wer die 4-Prozent-Hürde oder ein Grundmandat schafft; zusammen sind es höchstens 183.',
  keinePartei: 'Keine Partei kann im dritten Verfahren Mandate erhalten (keine Hürde genommen oder kein Bundeswahlvorschlag). Was dann gilt, sagt das Gesetz nicht.',
  losUeberAbs7: 'Offen: Das Los entscheidet, welche Partei unter die Überhang-Regel fällt (§ 107 Abs 6 und 7). Danach wird neu gerechnet.',
};

function bund(wurzel: HTMLElement, ps: Zeile[]): void {
  wurzel.innerHTML = '<div class="eingaben"></div><p><button type="button" class="neu">Partei hinzufügen</button></p>'
    + '<div class="ergebnis-block" aria-live="polite"></div>';
  const eingaben = wurzel.querySelector('.eingaben')!, aus = wurzel.querySelector('.ergebnis-block')!;
  function formular() {
    eingaben.innerHTML = ps.map((p, i) => `<fieldset class="partei"><legend><span class="marke p${i % 8}"></span>Partei ${i + 1}</legend>`
      + `<label>Name ${feld(i, 'name', p.name, `Name der Partei ${i + 1}`)}</label>`
      + `<label>Gültige Stimmen ${feld(i, 'stimmen', p.stimmen, `Gültige Stimmen ${p.name}`, p.fehler)}</label>`
      + `<label>Grundmandate (1. Verfahren) ${feld(i, 'grundmandate', p.grundmandate, `Grundmandate ${p.name}`, p.fehler)}</label>`
      + `<label>Mandate aus 1. und 2. Verfahren ${feld(i, 'vorher', p.vorher, `Mandate aus dem ersten und zweiten Verfahren ${p.name}`, p.fehler)}</label>`
      + `<label class="haken"><input type="checkbox" data-i="${i}" data-k="bundesvorschlag"${p.bundesvorschlag ? ' checked' : ''}> Bundeswahlvorschlag eingebracht</label>`
      + `<button type="button" data-weg="${i}" aria-label="${esc(p.name)} löschen"${ps.length === 1 ? ' disabled' : ''}>Löschen</button></fieldset>`).join('');
  }
  function rechnen() {
    const falsch = meldungen(ps);
    if (falsch) { aus.innerHTML = falsch; return; }
    const e = drittes(ps), gesamt = ps.reduce((a, x) => a + x.stimmen, 0);
    const namen = ps.map((p) => p.name);
    let out = `<p>Gültige Stimmen insgesamt: <b>${zahl(gesamt)}</b>.</p>`;
    if (e.art !== 'verteilt') out += `<p class="warnung">${FEHLER[e.art]}</p>`;
    const [wz, wn] = e.art === 'verteilt' ? e.wahlzahl : [0, 1];
    if (e.art === 'verteilt') {
      out += `<div class="sitze">${halbkreis(e.mandate, e.losMandate, namen)}</div>`
        + `<p>Wahlzahl: <b>${(wz / wn).toLocaleString('de-AT', { maximumFractionDigits: 3 })}</b>`
        + ` (${zahl(wz)} geteilt durch ${wn})${e.runden > 1 ? `; ${e.runden} Durchgänge wegen Überhang` : ''}.</p>`;
      if (e.losMandate) out += `<p class="warnung">Gleichstand: ${e.losMandate === 1 ? 'Ein Mandat wird' : `${e.losMandate} Mandate werden`} gelost (§ 107 Abs 6).</p>`;
    }
    out += '<div class="table-wrap"><table><thead><tr><th>Partei</th><th>Anteil</th><th>Warum</th><th>Mandate</th></tr></thead><tbody>'
      + ps.map((p, i) => `<tr><th scope="row"><span class="marke p${i % 8}"></span>${esc(p.name)}</th><td>${prozent(p.stimmen, gesamt)}</td>`
        + `<td>${grund(p, i, ps, e)}</td><td>${e.art === 'verteilt'
          ? e.mandate[i]! + (e.los[i] ? ' (+ Los)' : '') : '–'}</td></tr>`).join('')
      + '</tbody></table></div>';
    aus.innerHTML = out;
  }
  eingaben.addEventListener('input', (ev) => {
    const t = ev.target as HTMLInputElement, p = ps[Number(t.dataset.i)];
    if (!p) return;
    const k = t.dataset.k!;
    if (k === 'name') { beschriften(t.closest('fieldset')!, p.name, t.value); p.name = t.value; }
    else if (k === 'bundesvorschlag') p.bundesvorschlag = t.checked;
    else uebernehmen(t, p, k, k === 'stimmen' ? MAX_STIMMEN : MITGLIEDER, (n) => { p[k as 'stimmen' | 'grundmandate' | 'vorher'] = n; });
    rechnen();
  });
  eingaben.addEventListener('click', (ev) => {
    const b = (ev.target as HTMLElement).closest<HTMLElement>('[data-weg]');
    if (!b) return;
    const i = Number(b.dataset.weg);
    ps.splice(i, 1); formular(); rechnen(); fokusNachLoeschen(wurzel, i, ps.length);
  });
  wurzel.querySelector('.neu')!.addEventListener('click', () => {
    ps.push({ name: `Partei ${ps.length + 1}`, stimmen: 0, grundmandate: 0, vorher: 0, bundesvorschlag: true });
    formular(); rechnen();
    eingaben.querySelector<HTMLInputElement>(`input[data-i="${ps.length - 1}"]`)!.focus();
  });
  formular(); rechnen();
}

function land(wurzel: HTMLElement, ps: LandZeile[]): void {
  let mandate = LAND_MANDATE, mandateFehler = '';
  wurzel.innerHTML = `<p><label>Mandate im Landeswahlkreis <input type="text" class="mandate-zahl" value="${mandate}" inputmode="numeric"></label></p>`
    + '<div class="eingaben"></div><p><button type="button" class="neu">Partei hinzufügen</button> '
    + '<button type="button" class="kreis-neu">Regionalwahlkreis hinzufügen</button> '
    + '<button type="button" class="kreis-weg">Letzten Regionalwahlkreis löschen</button></p><div class="ergebnis-block" aria-live="polite"></div>';
  const eingaben = wurzel.querySelector('.eingaben')!, aus = wurzel.querySelector('.ergebnis-block')!;
  const kreisWeg = wurzel.querySelector<HTMLButtonElement>('.kreis-weg')!;
  const kreise = () => ps[0]!.regional.length;
  const kreisName = (k: number) => `Regionalwahlkreis ${k + 1}`;
  function formular() {
    eingaben.innerHTML = ps.map((p, i) => `<fieldset class="partei"><legend>Partei ${i + 1}</legend>`
      + `<label>Name ${feld(i, 'name', p.name, `Name der Partei ${i + 1}`)}</label>`
      + p.regional.map((s, k) => `<label>Stimmen ${kreisName(k)} ${feld(i, `r${k}`, s, `Stimmen ${p.name} im ${kreisName(k)}`, p.fehler)}</label>`).join('')
      + `<label class="haken"><input type="checkbox" data-i="${i}" data-k="bundesweit"${p.bundesweit ? ' checked' : ''}> bundesweit mindestens 4 % oder Grundmandat anderswo</label>`
      + `<button type="button" data-weg="${i}" aria-label="${esc(p.name)} löschen"${ps.length === 1 ? ' disabled' : ''}>Löschen</button></fieldset>`).join('');
    kreisWeg.disabled = kreise() === 1;
  }
  function rechnen() {
    const falsch = meldungen(ps, mandateFehler ? [`Mandate: ${mandateFehler}`] : []);
    if (falsch) { aus.innerHTML = falsch; return; }
    const e = landeswahlkreis(ps, mandate);
    if (!e) { aus.innerHTML = '<p class="warnung">Bitte mindestens ein Mandat angeben.</p>'; return; }
    aus.innerHTML = `<p>Wahlzahl: <b>${zahl(e.wahlzahl)}</b> (alle Stimmen geteilt durch ${mandate}, auf die nächste ganze Zahl erhöht).</p>`
      + '<div class="table-wrap"><table><thead><tr><th>Partei</th>' + ps[0]!.regional.map((_, k) => `<th>${kreisName(k)}</th>`).join('')
      + '<th>Grundmandate</th><th>2. Verfahren</th></tr></thead><tbody>'
      + ps.map((p, i) => { const z = e.zeilen[i]!; return `<tr><th scope="row">${esc(p.name)}</th>`
        + z.regional.map((m) => `<td>${m}</td>`).join('') + `<td>${z.grundmandate}</td><td>${z.teilnahme ? z.zweites : 'nimmt nicht teil'}</td></tr>`; }).join('')
      + '</tbody></table></div>'
      + `<p>Nicht vergeben, sie gehen ins dritte Verfahren (Restmandate): <b>${e.restmandate}</b>.</p>`;
  }
  wurzel.addEventListener('input', (ev) => {
    const t = ev.target as HTMLInputElement;
    if (t.classList.contains('mandate-zahl')) {
      const l = liesZahl(t.value, MITGLIEDER);
      mandateFehler = 'fehler' in l ? l.fehler : '';
      if ('wert' in l) mandate = l.wert;
      t.setAttribute('aria-invalid', String('fehler' in l));
      rechnen(); return;
    }
    const p = ps[Number(t.dataset.i)];
    if (!p) return;
    const k = t.dataset.k!;
    if (k === 'name') { beschriften(t.closest('fieldset')!, p.name, t.value); p.name = t.value; }
    else if (k === 'bundesweit') p.bundesweit = t.checked;
    else uebernehmen(t, p, k, MAX_STIMMEN, (n) => { p.regional[Number(k.slice(1))] = n; });
    rechnen();
  });
  eingaben.addEventListener('click', (ev) => {
    const b = (ev.target as HTMLElement).closest<HTMLElement>('[data-weg]');
    if (!b) return;
    const i = Number(b.dataset.weg);
    ps.splice(i, 1); formular(); rechnen(); fokusNachLoeschen(wurzel, i, ps.length);
  });
  wurzel.querySelector('.neu')!.addEventListener('click', () => {
    ps.push({ name: `Partei ${ps.length + 1}`, regional: Array(kreise()).fill(0), bundesweit: false }); formular(); rechnen();
    eingaben.querySelector<HTMLInputElement>(`input[data-i="${ps.length - 1}"]`)!.focus();
  });
  wurzel.querySelector('.kreis-neu')!.addEventListener('click', () => { ps.forEach((p) => p.regional.push(0)); formular(); rechnen(); });
  kreisWeg.addEventListener('click', () => {
    if (kreise() > 1) { ps.forEach((p) => { p.regional.pop(); p.fehler?.delete(`r${p.regional.length}`); }); formular(); rechnen(); }
  });
  formular(); rechnen();
}

export function einrichten(ab: HTMLElement): void {
  const b = ab.querySelector<HTMLElement>('[data-teil=bund]'), l = ab.querySelector<HTMLElement>('[data-teil=land]');
  if (b) bund(b, BUND.map((p) => ({ ...p })));
  if (l) land(l, LAND.map((p) => ({ ...p, regional: [...p.regional] })));
}
