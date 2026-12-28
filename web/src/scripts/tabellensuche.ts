// Ein Suchfeld für alle Tabellen einer Seite (AGENTS.md 3c). Die Seite setzt dafür
// `<div class="tabellensuche" data-ohne="Spalte|Spalte" data-dauer="Spalte"></div>` vor die erste Tabelle; ohne JavaScript bleibt das
// Element leer. `data-ohne` nennt Spalten, die nicht durchsucht werden, `data-dauer` (wahlweise) die Spalte für die Auswahl nach Dauer.
// Abschnitte (Überschrift h2/h3 bis zur nächsten gleich hohen) ohne Treffer verschwinden, solange gesucht wird. Versteckt wird mit der
// Klasse `suche-weg`, damit sich das mit den Spaltenfiltern aus tabelle.ts (`hidden`) verträgt. Regeln: ../lib/tabellensuche.ts.
import { DAUERN, dauerMonate, passt, woerter } from '../lib/tabellensuche';

interface Zeile { z: HTMLTableRowElement; text: string; dauer: number | null }

export function einrichten(ort: HTMLElement): void {
  const rahmen = ort.parentElement!;
  const ohne = new Set((ort.dataset.ohne ?? '').split('|'));
  const zeilen: Zeile[] = [];
  for (const t of rahmen.querySelectorAll<HTMLTableElement>('table')) {
    const koepfe = [...(t.tHead?.rows[0]?.cells ?? [])].map((c) => c.textContent!.trim());
    const d = koepfe.indexOf(ort.dataset.dauer ?? '');
    for (const z of t.tBodies[0]?.rows ?? []) {
      const text = [...z.cells].filter((_, i) => !ohne.has(koepfe[i] ?? '')).map((c) => c.textContent).join(' | ').replaceAll('· Modell', '');
      zeilen.push({ z, text, dauer: d < 0 ? null : dauerMonate(z.cells[d]!.textContent!) });
    }
  }

  const auswahl = ort.dataset.dauer
    ? '<label>Dauer <select><option value="">alle</option>'
      + Object.entries(DAUERN).map(([wert, [name]]) => `<option value="${wert}">${name}</option>`).join('') + '</select></label>'
    : '';
  ort.setAttribute('role', 'search');
  ort.innerHTML = '<label>In allen Tabellen suchen <input type="search" autocomplete="off" placeholder="z. B. Miete, 2 Wochen, § 49"></label>'
    + auswahl + '<p class="tabellenstand" role="status"></p>';
  const ein = ort.querySelector('input')!, dauer = ort.querySelector('select'), stand = ort.querySelector('p')!;

  const anwenden = () => {
    const gesucht = woerter(ein.value), grenze = dauer?.value ? DAUERN[dauer.value]![1] : null;
    const aktiv = gesucht.length > 0 || grenze !== null;
    let treffer = 0;
    for (const { z, text, dauer: m } of zeilen) {
      const ja = passt(text, gesucht) && (!grenze || (m !== null && grenze(m)));
      z.classList.toggle('suche-weg', !ja); treffer += +ja;
    }
    const teile = [...rahmen.children] as HTMLElement[];
    const da = (e: Element) => e.querySelector('tbody tr:not(.suche-weg)') !== null;
    const stufe = (e: Element) => (e.tagName === 'H2' ? 2 : e.tagName === 'H3' ? 3 : 0);
    const ab = teile.findIndex((e) => stufe(e) > 0);
    let offen: { stufe: number; da: boolean }[] = [];  // die Überschriften, unter denen ein Element steht
    teile.forEach((e, i) => {
      if (ab < 0 || i < ab) { e.classList.toggle('suche-weg', aktiv && e.matches('.table-wrap') && !da(e)); return; }
      const s = stufe(e);
      if (s) {
        let j = i + 1;
        while (j < teile.length && !(stufe(teile[j]!) && stufe(teile[j]!) <= s)) j++;
        offen = [...offen.filter((o) => o.stufe < s), { stufe: s, da: teile.slice(i + 1, j).some(da) }];
      }
      e.classList.toggle('suche-weg', aktiv && (offen.some((o) => !o.da) || (e.matches('.table-wrap') && !da(e))));
    });
    stand.textContent = !aktiv ? '' : treffer === 1 ? '1 Treffer' : treffer ? `${treffer} Treffer`
      : 'Keine Treffer. Versuchen Sie ein kürzeres Wort oder eine andere Dauer.';
  };

  ein.addEventListener('input', anwenden);
  ein.addEventListener('keydown', (e) => { if (e.key === 'Escape' && ein.value) { e.preventDefault(); ein.value = ''; anwenden(); } });
  dauer?.addEventListener('change', anwenden);
  anwenden();  // der Browser füllt die Felder beim Zurückgehen wieder aus
}
