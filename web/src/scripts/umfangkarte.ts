// Umfangskarte auf karte.html (aus dem Skript in tools/umfang_karte.py): Treemap aller geltenden RIS-Bestimmungen je Gesetz mit
// Hover, Klick-Zoom und Suche. grund.ts lädt dieses Modul, wenn die Karte sichtbar wird; die Daten (`data-daten`, gut 1 MB)
// kommen erst dann (konzepte/astro-umstieg.md, Abschnitt 3e).

/** Ein Kasten: Kreis (Bund oder Land), Gesetzesnummer, Titel, Bestimmungen (nur die dieses Kastens, siehe `Daten`), davon im Modell, Kürzel, davon nur als Instanz einer
 *  formal erfassten Gruppe im Modell (`stand/` nennt sie nicht; tools/gruppen_erfasst.py). */
type Gesetz = [string, string, string, number, number, string, number];
interface Anteil { x: number; n: number }
/** `gesetze`: was zum Ziel zählt, `nicht`: was nicht nachgebaut wird (Verträge, Kataloge; ein Gesetz kann in beiden stehen, felder in
 *  tools/umfang_karte.py), `z`: die Summen (tools/katalog.py), `o`: Satz dazu, was nicht mitzählt, `k`: "Kreis|Gesetzesnummer" → je eingestuftem
 *  Katalog oder Vordruck [Zahl, Art, geschätzt], `v`: Seite → Gesetzesnummern der Staatsverträge, die dort verzeichnet sind. */
interface Daten { stand: string | null; gesetze: Gesetz[]; nicht: Gesetz[]; d?: Record<string, string>; z: { gehalt: Anteil }; o: string; k: Record<string, [number, 'katalog' | 'vordruck', boolean][]>; v?: Record<string, string[]> }
type Kasten = [number, number, number, number];

/** Zone für alles, was nicht zum Ziel zählt (`NICHT` in tools/umfang_karte.py). */
const NICHT = 'Nicht mitgezählt';
const NS = 'http://www.w3.org/2000/svg';
const LR: Record<string, string> = { 'Burgenland': 'LrBgld', 'Kärnten': 'LrK', 'Niederösterreich': 'LrNO', 'Oberösterreich': 'LrOO',
  'Salzburg': 'LrSbg', 'Steiermark': 'LrStmk', 'Tirol': 'LrT', 'Vorarlberg': 'LrVbg', 'Wien': 'LrW' };

/** Squarified Treemap (Bruls, Huizing, van Wijk 2000); dieselbe Rechnung wie `squarify` in tools/umfang_karte.py. */
function squarify(v: number[], x: number, y: number, w: number, h: number): Kasten[] {
  const t = v.reduce((a, b) => a + b, 0), out: Kasten[] = [];
  if (t <= 0 || w <= 0 || h <= 0) return v.map(() => [x, y, 0, 0]);
  const a = v.map((e) => e / t * w * h);
  let i = 0;
  while (i < a.length) {
    const k = Math.min(w, h), z = [a[i]!];
    let j = i + 1;
    const schlecht = (z: number[]) => {
      const s = z.reduce((p, q) => p + q, 0);
      return Math.max(...z.map((e) => Math.max(k * k * e / (s * s), s * s / (k * k * e))));
    };
    while (j < a.length && schlecht([...z, a[j]!]) <= schlecht(z)) { z.push(a[j]!); j++; }
    const s = z.reduce((p, q) => p + q, 0);
    if (w >= h) { const bw = s / h; let yy = y; z.forEach((e) => { const bh = e / bw; out.push([x, yy, bw, bh]); yy += bh; }); x += bw; w -= bw; }
    else { const bh = s / w; let xx = x; z.forEach((e) => { const bw = e / bh; out.push([xx, y, bw, bh]); xx += bw; }); y += bh; h -= bh; }
    i = j;
  }
  return out;
}

function el(n: string, a: Record<string, string | number>, t?: string): SVGElement {
  const e = document.createElementNS(NS, n) as SVGElement;
  for (const k in a) e.setAttribute(k, String(a[k]));
  if (t != null) e.textContent = t;
  return e;
}
const farbe = (p: number) => {
  const t = Math.min(1, Math.sqrt(p));
  return 'rgb(' + Math.round(165 - 125 * t) + ',' + Math.round(214 - 94 * t) + ',' + Math.round(167 - 110 * t) + ')';
};
const fmt = (n: number) => String(n).replace(/\B(?=(\d{3})+(?!\d))/g, '\u00a0');
const kurz = (s: string, w: number, f: number) => { const n = Math.floor(w / (f * 0.56)); return n < 4 ? '' : s.length <= n ? s : s.slice(0, n - 1) + '…'; };
const sum = (l: Gesetz[]) => l.reduce((a, g) => a + g[3], 0);
const cov = (l: Gesetz[]) => l.reduce((a, g) => a + Math.min(g[4], g[3]), 0);
const davonGruppe = (g: Gesetz) => Math.min(g[6], g[3]);
/** Alles im Modell zählt nur über eine Gruppe: gestrichelter Rand. */
const nurGruppe = (g: Gesetz) => g[6] > 0 && g[6] >= g[4];
const prozent = (a: Anteil) => (a.n ? (100 * a.x / a.n).toFixed(2).replace('.', ',') : '0') + ' %';
const rislink = (g: Gesetz) =>
  'https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage=' + (g[0] === 'Bund' ? 'Bundesnormen' : LR[g[0]]) + '&Gesetzesnummer=' + g[1];

export async function einrichten(karte: HTMLElement): Promise<void> {
  const D = await fetch(karte.dataset.daten!).then((r) => r.json() as Promise<Daten>);
  const G = D.gesetze, W = 1200, H = 720;
  const svg = document.getElementById('uk-svg')!, tip = document.getElementById('uk-tip')!, info = document.getElementById('uk-info')!;
  const zur = document.getElementById('uk-zurueck')!, pfad = document.getElementById('uk-pfad')!;
  const such = document.getElementById('uk-suche') as HTMLInputElement, tr = document.getElementById('uk-treffer')!;
  let fokus: string | null = null, q = '';
  const kreise: Record<string, Gesetz[]> = {};
  G.forEach((g) => { (kreise[g[0]] ??= []).push(g); });
  if (D.nicht.length) kreise[NICHT] = D.nicht;
  const reihe = Object.keys(kreise).sort((a, b) => Number(a === NICHT) - Number(b === NICHT) || sum(kreise[b]!) - sum(kreise[a]!));

  const liste = new Map(Object.entries(D.v ?? {}).flatMap(([seite, nrn]) => nrn.map((n) => [n, seite] as const)));
  const uebersicht = (g: Gesetz) => (g[0] === 'Bund' ? liste.get(g[1]) : undefined);

  /** Hinweis im Kasten des Ziels: was vom selben Gesetz nicht mitzählt; im blauen Kasten: warum. */
  const hinweis = (g: Gesetz, blau: boolean) => (blau ? ' · ' + (D.k[g[0] + '|' + g[1]] ? 'Lehrplan, anderer Katalog oder Vordruck' : 'Staatsvertrag')
    + ', wird nicht nachgebaut' : katalog(g));
  const katalog = (g: Gesetz) => (D.k[g[0] + '|' + g[1]] ?? []).map(([n, art, geschaetzt]) => {
    const was = art === 'vordruck' ? (n === 1 ? 'Vordruck' : 'Vordrucke') : 'Katalog';
    return ' · weitere ' + (geschaetzt ? 'etwa ' : '') + fmt(n) + (n === 1 ? ' Bestimmung ist ' : ' Bestimmungen sind ') + was
      + ' (' + (n === 1 ? 'zählt' : 'zählen') + ' nicht mit)';
  }).join('');

  function zeichneKreis(kn: string, x: number, y: number, w: number, h: number, gross: boolean) {
    const blau = kn === NICHT, l = kreise[kn]!.slice().sort((a, b) => b[3] - a[3]), top = gross ? 0 : (h > 40 && w > 90 ? 15 : 0);
    const z = squarify(l.map((g) => g[3]), x, y + top, w, h - top);
    l.forEach((g, i) => {
      const r = z[i]!;
      if (r[2] * r[3] < 0.4) return;
      const c = g[4] > 0, treffer = !!q && (g[2] + ' ' + g[5]).toLowerCase().includes(q);
      const e = el('rect', { x: r[0].toFixed(1), y: r[1].toFixed(1), width: r[2].toFixed(1), height: r[3].toFixed(1),
        class: (c ? 'zm' : 'zk') + (c && nurGruppe(g) ? ' zq' : '') + (treffer ? ' zs' : ''), fill: c ? farbe(Math.min(g[4], g[3]) / g[3]) : blau ? 'var(--liste)' : 'var(--zelle)' });
      e.addEventListener('mousemove', (ev) => {
        const m = ev as MouseEvent;
        tip.style.display = 'block'; tip.style.left = Math.min(m.clientX + 14, innerWidth - 420) + 'px'; tip.style.top = (m.clientY + 14) + 'px';
        tip.textContent = (g[5] || g[2] || g[1]) + ' — ' + g[2] + ' · ' + fmt(g[3]) + (g[3] === 1 ? ' Bestimmung' : ' Bestimmungen')
          + (c ? ' · ' + g[4] + ' im Modell (' + Math.round(100 * Math.min(g[4], g[3]) / g[3]) + ' %)'
            + (g[6] > 0 ? nurGruppe(g) ? ', als Gruppe erfasst' : ', davon ' + davonGruppe(g) + ' als Gruppe erfasst' : '') : '') + hinweis(g, blau);
      });
      e.addEventListener('mouseleave', () => { tip.style.display = 'none'; });
      e.addEventListener('click', (ev) => {
        ev.stopPropagation(); info.innerHTML = ''; info.appendChild(document.createElement('b')).textContent = g[2] || g[1];
        info.appendChild(document.createElement('br'));
        info.appendChild(document.createTextNode(g[0] + ' · Gesetzesnummer ' + g[1] + ' · ' + fmt(g[3]) + (g[3] === 1 ? ' geltende Bestimmung' : ' geltende Bestimmungen') + ' im RIS · im Modell: '
          + (c ? g[4] + (g[5] ? ' (' + g[5] + ')' : '') + (g[6] > 0 ? nurGruppe(g) ? ', als Instanz einer erfassten Gruppe' : ', davon ' + davonGruppe(g) + ' als Instanz einer erfassten Gruppe' : '') : 'nichts') + hinweis(g, blau) + ' · '));
        const a = document.createElement('a'); a.href = rislink(g); a.textContent = 'Gesetz im RIS'; a.target = '_blank'; a.rel = 'noopener';
        info.appendChild(a);
        const u = blau ? uebersicht(g) : undefined;
        if (u) {
          info.appendChild(document.createTextNode(' · '));
          const b = document.createElement('a'); b.href = import.meta.env.BASE_URL + u; b.textContent = 'Übersicht mit diesem Vertrag'; info.appendChild(b);
        }
        const s = D.d?.[g[1]];
        if (g[0] === 'Bund' && s) {
          info.appendChild(document.createTextNode(' · '));
          const b = document.createElement('a'); b.href = import.meta.env.BASE_URL + s; b.textContent = 'Paragraph für Paragraph'; info.appendChild(b);
        }
      });
      svg.appendChild(e);
      if (c || treffer || r[2] * r[3] > (gross ? 3200 : 5200)) {
        const f = gross ? 12 : 10;
        if (r[2] > 46 && r[3] > f + 3) {
          const t = kurz(c && g[5] ? g[5] : g[2], r[2] - 4, f);
          if (t) svg.appendChild(el('text', { x: (r[0] + 3).toFixed(1), y: (r[1] + f).toFixed(1), 'font-size': f, 'font-weight': c ? 700 : 400, class: c ? '' : 'sub' }, t));
        }
      }
    });
    svg.appendChild(el('rect', { class: 'zg', x, y, width: w, height: h }));
    if (top) svg.appendChild(el('text', { x: x + 4, y: y + 11.5, 'font-size': 12, 'font-weight': 700 }, kurz(kn + ' · ' + fmt(sum(l)) + ' Bestimmungen', w, 12)));
  }
  function neu() {
    while (svg.firstChild) svg.removeChild(svg.firstChild);
    q = such.value.trim().toLowerCase(); tip.style.display = 'none';
    if (fokus) {
      zeichneKreis(fokus, 6, 6, W - 12, H - 12, true); zur.hidden = false;
      pfad.textContent = fokus + ' · ' + fmt(sum(kreise[fokus]!)) + ' Bestimmungen, ' + cov(kreise[fokus]!) + ' im Modell';
    } else {
      zur.hidden = true; pfad.textContent = 'Gesamtbild';
      const z = squarify(reihe.map((k) => sum(kreise[k]!)), 6, 6, W - 12, H - 12);
      reihe.forEach((k, i) => {
        const r = z[i]!;
        zeichneKreis(k, r[0], r[1], r[2], r[3], false);
        const c = el('rect', { x: r[0], y: r[1], width: r[2], height: 15, fill: 'transparent', style: 'cursor:zoom-in' });
        c.addEventListener('click', () => { fokus = k; neu(); }); svg.appendChild(c);
      });
    }
    const n = q ? new Set([...G, ...D.nicht].filter((g) => (g[2] + ' ' + g[5]).toLowerCase().includes(q)).map((g) => g[0] + g[1])).size : 0;
    tr.textContent = q ? n + ' Treffer (rot umrandet)' : '';
  }
  zur.addEventListener('click', () => { fokus = null; neu(); }); such.addEventListener('input', neu);
  const mg = G.filter((g) => g[4] > 0).length;
  const gv = G.reduce((a, g) => a + davonGruppe(g), 0), gn = G.filter((g) => g[6] > 0).length;
  const { gehalt } = D.z;
  info.insertAdjacentHTML('afterend', '<p><b>Erfasst: ' + fmt(gehalt.x) + ' von ' + fmt(gehalt.n) + ' Bestimmungen (' + prozent(gehalt) + ')</b> in ' + fmt(mg)
    + ' von ' + fmt(G.length) + ' Gesetzen, darunter ' + fmt(gv) + ' Bestimmungen in ' + fmt(gn) + ' kleinen Vorschriften, die als Gruppe erfasst sind. Stand ' + D.stand
    + '.' + (D.o ? '<br>' + D.o + '. <a href="#was-nicht-mitzahlt">Mehr dazu</a>' : '') + '</p>');
  neu();
}
