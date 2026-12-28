// Mandate der Nationalratswahl: Oberfläche zu `mandate-regeln.ts`, auf der Startseite (`#wahl`) und auf der Seite
// „Mandatsrechner“ (`#mandatsrechner`). Schieberegler je Partei; Name, genaue Stimmen und Grundmandate in einem Dialog.
// Ohne JavaScript bleibt das ausgerechnete Beispiel im HTML stehen.
import { MITGLIEDER, drittes, landeswahlkreis, liesZahl, ueberSperrklausel, type Ergebnis, type Partei } from './mandate-regeln';

/** `fest`: Grundmandate und Mandate aus den Ländern stehen im Dialog eingetragen. Sonst nimmt die App sie im Verhältnis `anteile` zum
 *  Stimmenanteil an (`angenommen`); unter 4 % nur, wenn `direkt` gewählt ist. */
interface Zeile extends Partei { name: string; fest: boolean; direkt: boolean; anteile: [number, number] }
interface LandZeile { name: string; regional: number[]; bundesweit: boolean }

const MAX_STIMMEN = 100_000_000;
const esc = (s: string) => s.replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
const zahl = (n: number) => n.toLocaleString('de-AT');
/** Prozent abgeschnitten, damit 3,999 % nicht als 4,00 % erscheint. */
const prozent = (s: number, gesamt: number) =>
  gesamt ? (Math.floor(s * 10000 / gesamt) / 100).toLocaleString('de-AT', { minimumFractionDigits: 2 }) + ' %' : '–';
const mehrzahl = (n: number, eins: string, viele: string) => `${n} ${n === 1 ? eins : viele}`;
const STIFT = '<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2 14l1-4 8-8 3 3-8 8zM9.5 3.5l3 3"/></svg>';

// Erfundene Parteien und erfundene Zahlen (keine Wahlergebnisse). `anteile`: angenommener Teil der Mandate, den die Partei schon als
// Grundmandate und in den ersten beiden Verfahren zusammen gewinnt; große Parteien gewinnen mehr davon.
const ANTEILE: [number, number][] = [[0.55, 0.66], [0.53, 0.65], [0.54, 0.66], [0.35, 0.46], [0.24, 0.36], [0.1, 0.15]];
const partei = (i: number, stimmen: number, name = `Partei ${String.fromCharCode(65 + i)}`): Zeile =>
  ({ name, stimmen, grundmandate: 0, vorher: 0, bundesvorschlag: true, fest: false, direkt: false, anteile: ANTEILE[Math.min(i, 5)]! });
const START = [1290000, 1150000, 1030000, 420000, 395000, 150000];
const VORLAGEN: Record<string, () => Zeile[]> = {
  start: () => START.map((s, i) => partei(i, s)),
  grundmandat: () => START.map((s, i) => ({ ...partei(i, s), direkt: i === 5 })),
  ueberhang: () => START.map((s, i) => (i === 5 ? { ...partei(i, 200000), fest: true, grundmandate: 3, vorher: 12 } : partei(i, s))),
  los: () => [partei(0, 1500000), partei(1, 1500000)],
};
/** Die Zahlen für die Rechnung: angenommene Grundmandate mitgezogen; ohne Stimmen keine. */
function eingabe(ps: Zeile[]): Zeile[] {
  const gesamt = ps.reduce((a, p) => a + p.stimmen, 0);
  return ps.map((p) => {
    if (!p.stimmen) return { ...p, grundmandate: 0, vorher: 0 };
    if (p.fest) return p;
    if (25 * p.stimmen < gesamt) return { ...p, grundmandate: Number(p.direkt), vorher: Number(p.direkt) };
    const teil = (a: number) => Math.floor(a * MITGLIEDER * p.stimmen / gesamt);
    return { ...p, grundmandate: teil(p.anteile[0]), vorher: teil(p.anteile[1]) };
  });
}
const LAND: LandZeile[] = [
  { name: 'Partei A', regional: [52000, 41000], bundesweit: true }, { name: 'Partei B', regional: [38000, 47000], bundesweit: true },
  { name: 'Partei C', regional: [30000, 25000], bundesweit: true }, { name: 'Partei D', regional: [6000, 5000], bundesweit: false },
];

// --- Dialog ---------------------------------------------------------------------------------------------------------------

interface Feld { k: string; label: string; wert: string | number | boolean; hinweis?: string; hoechstens?: number }
/** Zeigt die Felder in einem Dialog. `fertig` bekommt die gelesenen Werte und kann eine Meldung zurückgeben; dann bleibt er offen. */
function bearbeiten(titel: string, felder: Feld[], fertig: (w: Record<string, string | number | boolean>) => string | void, loeschen?: () => void): void {
  const d = document.createElement('dialog');
  d.className = 'eingabe'; d.setAttribute('aria-labelledby', 'eingabe-titel');
  d.innerHTML = `<form method="dialog" novalidate><h3 id="eingabe-titel">${esc(titel)}</h3>`
    + felder.map((f, i) => {
      const hilfe = f.hinweis ? `<small id="hinweis-${i}">${esc(f.hinweis)}</small>` : '', zu = f.hinweis ? ` aria-describedby="hinweis-${i}"` : '';
      return typeof f.wert === 'boolean'
        ? `<label class="haken"><input type="checkbox" name="${f.k}"${f.wert ? ' checked' : ''}${zu}> ${esc(f.label)}</label>${hilfe}`
        : `<label>${esc(f.label)}<input type="text" name="${f.k}" value="${esc(typeof f.wert === 'number' ? zahl(f.wert) : f.wert)}"`
          + `${typeof f.wert === 'number' ? ' inputmode="numeric"' : ' maxlength="30"'}${zu} autocomplete="off"></label>${hilfe}`;
    }).join('')
    + '<p class="fehler" role="alert"></p><div class="knoepfe">'
    + (loeschen ? '<button type="button" class="weg">Partei löschen</button>' : '')
    + '<button type="button" class="abbruch">Abbrechen</button><button type="submit" class="haupt">Übernehmen</button></div></form>';
  const form = d.querySelector('form')!, meldung = d.querySelector<HTMLElement>('.fehler')!;
  form.addEventListener('submit', (e) => {
    const w: Record<string, string | number | boolean> = {};
    for (const f of felder) {
      const t = form.elements.namedItem(f.k) as HTMLInputElement;
      t.removeAttribute('aria-invalid');
      if (typeof f.wert === 'boolean') w[f.k] = t.checked;
      else if (typeof f.wert === 'string') w[f.k] = t.value.trim() || f.wert;
      else {
        const l = liesZahl(t.value, f.hoechstens ?? MAX_STIMMEN);
        if ('fehler' in l) {
          e.preventDefault(); meldung.textContent = `${f.label}: ${l.fehler}.`; t.setAttribute('aria-invalid', 'true'); t.focus(); return;
        }
        w[f.k] = l.wert;
      }
    }
    const m = fertig(w);
    if (m) { e.preventDefault(); meldung.textContent = m; }
  });
  d.querySelector('.abbruch')!.addEventListener('click', () => d.close());
  d.querySelector('.weg')?.addEventListener('click', () => { d.close(); loeschen!(); });
  d.addEventListener('click', (e) => { if (e.target === d) d.close(); });  // neben den Dialog geklickt
  d.addEventListener('close', () => d.remove());
  document.body.append(d); d.showModal();
  d.querySelector<HTMLInputElement>('input')!.select();
}

// --- Schieberegler ----------------------------------------------------------------------------------------------------------

/** Ende der Skala: ein runder Wert, der alle Stimmen fasst. */
function skala(werte: number[], mindestens: number): number {
  let m = mindestens; while (m < Math.max(...werte)) m *= 2; return m;
}
const regler = (daten: string, wert: number, ende: number, schritt: number, label: string) =>
  `<input type="range" ${daten} min="0" max="${ende}" step="${schritt}" value="${wert}" aria-label="${esc(label)}">`;

/** Halbkreis der 183 Sitze, von links nach rechts nummeriert. */
function halbkreis(): string {
  const reihen = 7, radien = Array.from({ length: reihen }, (_, i) => 46 + i * 13), laenge = radien.reduce((a, b) => a + b);
  const anz = radien.map((r) => Math.round(MITGLIEDER * r / laenge));
  anz[reihen - 1]! += MITGLIEDER - anz.reduce((a, b) => a + b);
  const punkte = anz.flatMap((n, i) => Array.from({ length: n }, (_, k) => {
    const w = Math.PI * (1 - k / (n - 1)); return [w, 130 + radien[i]! * Math.cos(w), 130 - radien[i]! * Math.sin(w)] as const;
  })).sort((a, b) => b[0] - a[0]);
  return '<svg viewBox="0 0 260 136" role="img">' + punkte.map((p) => { const o = `cx="${p[1].toFixed(1)}" cy="${p[2].toFixed(1)}"`; return `<g><title></title><circle ${o} r="4.4"/><circle class="kern" ${o} r="1.9"/></g>`; }).join('') + '</svg>';
}

// --- Ganzes Bundesgebiet ------------------------------------------------------------------------------------------------------

const FEHLER: Record<string, [string, string]> = {
  unstimmig: ['Das passt nicht zusammen.', 'Mandate aus dem ersten und zweiten Verfahren hat nur, wer 4 % oder ein Grundmandat hat, und zusammen sind es höchstens 183.'],
  keinePartei: ['Niemand bekommt Mandate.', 'Keine Partei schafft 4 % oder ein Grundmandat. Was dann gilt, sagt das Gesetz nicht.'],
  losUeberAbs7: ['Offen.', 'Das Los entscheidet, welche Partei weniger Mandate hätte als schon gewonnen (§ 107 Abs 6 und 7). Danach wird neu gerechnet.'],
};

function begruendung(ps: Zeile[], e: Ergebnis, gesamt: number): string {
  if (e.art !== 'verteilt') return FEHLER[e.art]!.join('|');
  const [wz, wn] = e.wahlzahl, satz: string[] = [];
  const draussen = ps.filter((p) => p.stimmen > 0 && !ueberSperrklausel(p.stimmen, gesamt, p.grundmandate));
  const gerettet = ps.filter((p, i) => 25 * p.stimmen < gesamt && p.grundmandate > 0 && e.mandate[i]! > 0);
  const ueberhang = ps.filter((p, i) => !e.teilnahme[i] && p.vorher > 0 && p.bundesvorschlag);
  const liste = (x: Zeile[]) => x.map((p) => p.name).join(' und ');
  satz.push(`Ein Mandat kostet rund ${zahl(Math.floor(wz / wn))} Stimmen.`);
  if (draussen.length) satz.push(`${liste(draussen)} ${draussen.length > 1 ? 'scheitern' : 'scheitert'} an der Vier-Prozent-Hürde.`);
  if (gerettet.length) satz.push(`${liste(gerettet)} ${gerettet.length > 1 ? 'liegen' : 'liegt'} unter 4 %, ${gerettet.length > 1 ? 'kommen' : 'kommt'} aber mit einem Grundmandat hinein.`);
  if (ueberhang.length) satz.push(`${liste(ueberhang)} ${ueberhang.length > 1 ? 'behalten' : 'behält'} mehr Mandate, als bundesweit zustünden; der Rest wird unter den anderen neu verteilt.`);
  const titel = e.losMandate ? `Gleichstand: ${mehrzahl(e.losMandate, 'Mandat wird', 'Mandate werden')} gelost.` : '183 Mandate sind verteilt.';
  return titel + '|' + satz.join(' ');
}

export function einrichten(wurzel: HTMLElement): void {
  let ps = VORLAGEN.start!(), ende = 0;
  const sitze = wurzel.querySelector<HTMLElement>('.sitze')!, liste = wurzel.querySelector<HTMLElement>('.parteien')!;
  const aus = wurzel.querySelector<HTMLElement>('.ergebnis')!, probe = wurzel.querySelector<HTMLElement>('.probe');
  const beispiel = wurzel.querySelector<HTMLElement>('.beispiel pre'), womit = wurzel.querySelector<HTMLElement>('.womit');
  sitze.innerHTML = halbkreis(); sitze.removeAttribute('aria-hidden');
  const kreise = [...sitze.querySelectorAll('g')], bild = sitze.querySelector('svg')!;
  const legende = document.createElement('p'); legende.className = 'legende'; sitze.append(legende);

  function zeilen() {
    ende = skala(ps.map((p) => p.stimmen), 2_000_000);
    liste.innerHTML = ps.map((p, i) => `<li class="p${i % 8}"><button type="button" class="name" data-i="${i}" aria-haspopup="dialog" aria-label="${esc(p.name)} bearbeiten">`
      + `<span>${esc(p.name)}</span>${STIFT}</button><span class="stimmen"></span>`
      + `<button type="button" class="chip" data-i="${i}" title="Ein Mandat direkt in einem Regionalwahlkreis gewonnen" hidden>Grundmandat</button>`
      + `<span class="anteil"></span><output></output><span class="schiene"><i title="4-Prozent-Hürde"></i>${regler(`data-i="${i}"`, p.stimmen, ende, 5000, `Stimmen ${p.name}`)}</span></li>`).join('');
  }
  function rechnen() {
    const ein = eingabe(ps), gesamt = ein.reduce((a, p) => a + p.stimmen, 0), e = drittes(ein);
    const mandate = e.art === 'verteilt' ? e.mandate : ps.map(() => 0);
    // je Partei ein Block, die Grundmandate zuerst (heller Kern); geloste Sitze am Ende
    const belegt = mandate.flatMap((m, i) => Array.from({ length: m }, (_, k) => {
      const g = k < ein[i]!.grundmandate; return [`p${i % 8}${g ? ' grund' : ''}`, `${ein[i]!.name}: ${g ? 'Grundmandat' : 'weiteres Mandat'}`];
    }));
    const los = e.art === 'verteilt' ? e.losMandate : 0;
    for (let k = 0; k < los; k++) belegt.push(['los', 'wird gelost']);
    kreise.forEach((c, k) => { const [klasse, titel] = belegt[k] ?? ['', 'nicht vergeben']; c.setAttribute('class', klasse!); c.firstChild!.textContent = titel!; });
    const g = e.art === 'verteilt' ? ein.reduce((a, p) => a + p.grundmandate, 0) : 0;
    legende.innerHTML = `<span><i class="grund"></i>${mehrzahl(g, 'Grundmandat', 'Grundmandate')}</span><span><i></i>${mehrzahl(mandate.reduce((a, m) => a + m, 0) - g, 'weiteres Mandat', 'weitere Mandate')}</span>`
      + (los ? `<span><i class="los"></i>${los} gelost</span>` : '');
    bild.setAttribute('aria-label', 'Sitzverteilung: ' + ein.map((p, i) => `${p.name} ${mandate[i]}, davon ${mehrzahl(p.grundmandate, 'Grundmandat', 'Grundmandate')}`).join('; '));
    [...liste.children].forEach((z, i) => {
      const p = ein[i]!, unter = p.stimmen > 0 && 25 * p.stimmen < gesamt, draussen = !ueberSperrklausel(p.stimmen, gesamt, p.grundmandate);
      z.classList.toggle('draussen', draussen);
      z.querySelector('.stimmen')!.textContent = `${zahl(p.stimmen)} Stimmen`;
      z.querySelector<HTMLElement>('.stimmen')!.hidden = unter;
      const chip = z.querySelector<HTMLElement>('.chip')!; chip.hidden = !unter; chip.setAttribute('aria-pressed', String(p.grundmandate > 0));
      chip.setAttribute('aria-label', `${p.name}: Grundmandat`);
      z.querySelector('.anteil')!.textContent = prozent(p.stimmen, gesamt);
      z.querySelector('output')!.textContent = e.art === 'verteilt' ? mandate[i] + (e.los[i] ? '+?' : '') : '–';
      z.querySelector('input')!.setAttribute('aria-valuetext', `${zahl(p.stimmen)} Stimmen, ${prozent(p.stimmen, gesamt)}, ${mehrzahl(mandate[i]!, 'Mandat', 'Mandate')}`);
      // 4 % aller Stimmen, die eigenen mitgezählt: ein Vierundzwanzigstel der übrigen
      z.querySelector<HTMLElement>('i')!.style.setProperty('--h', String(Math.min((gesamt - p.stimmen) / 24 / ende, 1)));
    });
    const [titel, text] = begruendung(ein, e, gesamt).split('|');
    aus.innerHTML = `<b>${esc(titel!)}</b> ${esc(text!)}`;
    if (!probe || !beispiel || !womit) return;
    probe.innerHTML = ein.map((p, i) => {
      const drin = ueberSperrklausel(p.stimmen, gesamt, p.grundmandate), g = drin && 25 * p.stimmen < gesamt;
      return `<li${drin ? '' : ' class="nein"'}><code>${g ? `0 &lt; ${p.grundmandate}` : `${gesamt} ≤ 25 * ${p.stimmen}`}</code><span>${esc(p.name)}${g ? ': Grundmandat' : ''}</span></li>`;
    }).join('');
    const fest = e.art === 'verteilt' && !e.losMandate;
    beispiel.innerHTML = '<b class="k">example</b> : mandateOhneLos (ermittlung [\n'
      + ein.map((p) => `    ⟨${p.stimmen}, ${p.grundmandate}, ${p.vorher}, ${p.bundesvorschlag}⟩`).join(',\n')
      + `]) =\n  ${fest ? `some [${mandate.join(', ')}]` : 'none'} := <b class="k">by</b> decide +kernel`;
    womit.textContent = fest ? 'Je Partei: Stimmen, Grundmandate, Mandate aus den ersten beiden Verfahren, Bundeswahlvorschlag. Lean rechnet diesen einen Fall aus.'
      : 'Hier steht kein Ergebnis fest, daher none (nichts).';
  }
  const neu = () => { zeilen(); rechnen(); };

  liste.addEventListener('input', (ev) => {
    const t = ev.target as HTMLInputElement;
    ps[Number(t.dataset.i)]!.stimmen = Number(t.value); rechnen();
  });
  liste.addEventListener('click', (ev) => {
    const b = (ev.target as HTMLElement).closest<HTMLButtonElement>('button');
    if (!b) return;
    const i = Number(b.dataset.i), p = ps[i]!;
    if (b.classList.contains('chip')) { p.direkt = b.getAttribute('aria-pressed') !== 'true'; p.fest = false; rechnen(); return; }
    const jetzt = eingabe(ps)[i]!;
    bearbeiten(p.name, [
      { k: 'name', label: 'Name', wert: p.name },
      { k: 'stimmen', label: 'Gültige Stimmen', wert: p.stimmen },
      { k: 'grundmandate', label: 'Grundmandate', wert: jetzt.grundmandate, hoechstens: MITGLIEDER,
        hinweis: 'Direkt in einem Regionalwahlkreis gewonnen (1. Verfahren). Eines genügt, um auch unter 4 % hineinzukommen. Ohne eigene Angabe schätzt die App sie nach den Stimmen.' },
      { k: 'vorher', label: 'Mandate aus dem 1. und 2. Verfahren zusammen', wert: jetzt.vorher, hoechstens: MITGLIEDER,
        hinweis: 'Samt den Grundmandaten. Diese behält die Partei jedenfalls.' },
      { k: 'bundesvorschlag', label: 'Bundeswahlvorschlag eingebracht', wert: p.bundesvorschlag, hinweis: 'Nur damit nimmt sie an der bundesweiten Verteilung teil.' },
    ], (w) => {
      if (Number(w.vorher) < Number(w.grundmandate)) return 'Die Grundmandate zählen mit: Aus dem 1. und 2. Verfahren können es nicht weniger sein.';
      const { grundmandate, vorher, ...rest } = w;
      Object.assign(p, rest);
      if (grundmandate !== jetzt.grundmandate || vorher !== jetzt.vorher) Object.assign(p, { grundmandate, vorher, fest: true });
      neu(); fokus(i);
    }, ps.length > 1 ? () => { ps.splice(i, 1); neu(); fokus(Math.min(i, ps.length - 1)); } : undefined);
  });
  const fokus = (i: number) => requestAnimationFrame(() => liste.querySelectorAll<HTMLElement>('.name')[i]?.focus());
  wurzel.querySelector('.neu')?.addEventListener('click', () => {
    const frei = Array.from({ length: 26 }, (_, k) => `Partei ${String.fromCharCode(65 + k)}`).find((n) => ps.every((p) => p.name !== n));
    ps.push(partei(5, 200000, frei ?? `Partei ${ps.length + 1}`));
    neu(); fokus(ps.length - 1);
  });
  wurzel.querySelectorAll<HTMLElement>('[data-vorlage]').forEach((b) =>
    b.addEventListener('click', () => { ps = VORLAGEN[b.dataset.vorlage!]!(); neu(); }));
  wurzel.classList.add('laeuft'); neu();
}

// --- Ein Bundesland -------------------------------------------------------------------------------------------------------------

export function landEinrichten(wurzel: HTMLElement): void {
  const ps = LAND.map((p) => ({ ...p, regional: [...p.regional] }));
  let mandate = 12;
  wurzel.innerHTML = '<label class="mandate-zahl">Mandate des Landes <output></output><input type="range" min="1" max="40" value="12"></label>'
    + '<div class="streifen" role="img"></div><p class="ergebnis" role="status"></p><div class="kreise"></div>'
    + '<p class="knoepfe"><button type="button" class="neu">Partei hinzufügen</button><button type="button" class="kreis-neu">Regionalwahlkreis hinzufügen</button>'
    + '<button type="button" class="kreis-weg">Letzten Regionalwahlkreis entfernen</button></p>';
  const kreise = wurzel.querySelector<HTMLElement>('.kreise')!, streifen = wurzel.querySelector<HTMLElement>('.streifen')!;
  const aus = wurzel.querySelector<HTMLElement>('.ergebnis')!, weg = wurzel.querySelector<HTMLButtonElement>('.kreis-weg')!;
  const anzahl = () => ps[0]!.regional.length;
  function aufbauen() {
    const ende = skala(ps.flatMap((p) => p.regional), 100_000);
    kreise.innerHTML = Array.from({ length: anzahl() }, (_, k) => `<section><h4>Regionalwahlkreis ${k + 1}</h4><ul class="parteien">`
      + ps.map((p, i) => `<li class="p${i % 8}"><button type="button" class="name" data-i="${i}" aria-haspopup="dialog" aria-label="${esc(p.name)} bearbeiten"><span>${esc(p.name)}</span>${STIFT}</button>`
        + `<span class="stimmen"></span><span class="anteil"></span><output></output><span class="schiene">`
        + `${regler(`data-i="${i}" data-kreis="${k}"`, p.regional[k]!, ende, 500, `Stimmen ${p.name} im Regionalwahlkreis ${k + 1}`)}</span></li>`).join('') + '</ul></section>').join('');
    weg.disabled = anzahl() === 1; rechnen();
  }
  function rechnen() {
    const e = landeswahlkreis(ps, mandate)!;
    wurzel.querySelector('.mandate-zahl output')!.textContent = String(mandate);
    kreise.querySelectorAll('section').forEach((s, k) => {
      const summe = ps.reduce((a, p) => a + p.regional[k]!, 0);
      [...s.querySelectorAll('li')].forEach((z, i) => {
        const st = ps[i]!.regional[k]!, m = e.zeilen[i]!.regional[k]!;
        z.querySelector('.stimmen')!.textContent = `${zahl(st)} Stimmen`; z.querySelector('.anteil')!.textContent = prozent(st, summe);
        z.querySelector('output')!.textContent = String(m);
        z.querySelector('input')!.setAttribute('aria-valuetext', `${zahl(st)} Stimmen, ${mehrzahl(m, 'Grundmandat', 'Grundmandate')}`);
      });
    });
    streifen.innerHTML = e.zeilen.map((z, i) => `<i class="p${i % 8} grund"></i>`.repeat(z.grundmandate) + `<i class="p${i % 8}"></i>`.repeat(z.zweites)).join('')
      + '<i></i>'.repeat(e.restmandate);
    streifen.setAttribute('aria-label', ps.map((p, i) => `${p.name}: ${mehrzahl(e.zeilen[i]!.grundmandate, 'Grundmandat', 'Grundmandate')}, ${e.zeilen[i]!.zweites} im zweiten Verfahren`).join('; '));
    const g = e.zeilen.reduce((a, z) => a + z.grundmandate, 0), zw = e.zeilen.reduce((a, z) => a + z.zweites, 0);
    const ohne = ps.filter((p, i) => !e.zeilen[i]!.teilnahme && p.regional.some(Boolean)).map((p) => p.name).join(' und ');
    aus.innerHTML = `<b>Ein Mandat kostet hier ${zahl(e.wahlzahl)} Stimmen.</b> ${mehrzahl(g, 'Grundmandat', 'Grundmandate')} (heller Kern), ${zw} im zweiten Verfahren (ganz gefüllt), `
      + `${mehrzahl(e.restmandate, 'Mandat bleibt', 'Mandate bleiben')} für die bundesweite Verteilung (grau).${ohne ? ` Am zweiten Verfahren nicht dabei: ${esc(ohne)}.` : ''}`;
  }
  const fokus = (i: number) => requestAnimationFrame(() => kreise.querySelectorAll<HTMLElement>('.name')[i]?.focus());
  wurzel.addEventListener('input', (ev) => {
    const t = ev.target as HTMLInputElement;
    if (t.dataset.i) ps[Number(t.dataset.i)]!.regional[Number(t.dataset.kreis)] = Number(t.value); else mandate = Number(t.value);
    rechnen();
  });
  kreise.addEventListener('click', (ev) => {
    const b = (ev.target as HTMLElement).closest<HTMLButtonElement>('.name');
    if (!b) return;
    const i = Number(b.dataset.i), p = ps[i]!;
    bearbeiten(p.name, [{ k: 'name', label: 'Name', wert: p.name },
      ...p.regional.map((s, k) => ({ k: `r${k}`, label: `Stimmen im Regionalwahlkreis ${k + 1}`, wert: s })),
      { k: 'bundesweit', label: 'bundesweit mindestens 4 % oder ein Grundmandat in einem anderen Land', wert: p.bundesweit,
        hinweis: 'Dann nimmt sie am zweiten Verfahren teil, auch ohne Grundmandat in diesem Land.' }],
    (w) => { p.name = String(w.name); p.bundesweit = Boolean(w.bundesweit); p.regional = p.regional.map((_, k) => Number(w[`r${k}`])); aufbauen(); fokus(i); },
    ps.length > 1 ? () => { ps.splice(i, 1); aufbauen(); fokus(0); } : undefined);
  });
  wurzel.querySelector('.neu')!.addEventListener('click', () => {
    ps.push({ name: `Partei ${String.fromCharCode(65 + ps.length % 26)}`, regional: Array<number>(anzahl()).fill(10000), bundesweit: false }); aufbauen(); fokus(ps.length - 1);
  });
  wurzel.querySelector('.kreis-neu')!.addEventListener('click', () => { ps.forEach((p) => p.regional.push(20000)); aufbauen(); });
  weg.addEventListener('click', () => { if (anzahl() > 1) { ps.forEach((p) => p.regional.pop()); aufbauen(); } });
  aufbauen();
}
