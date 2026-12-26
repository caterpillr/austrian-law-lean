// Suche über Seiten, einzelne Fragen und Paragraphen (Regeln: ../lib/suchkern.ts). Geladen von grund.ts beim ersten Fokus auf das
// Suchfeld oder beim ersten Tippen; `suche.json` (alle Seiten) kommt im selben Zug, die Fragen ab drei Zeichen, die Paragraphen, sobald
// eine Ziffer in der Eingabe steht.
import { fragenSuchen, seitenSuchen, stellenSuchen, stelleLesen, type FragenSeite, type Gesetz, type Seite } from '../lib/suchkern';
import { stelleAnker } from '../lib/stelle';

export function einrichten(feld: HTMLElement, basis: string): void {
  const ein = feld.firstChild as HTMLInputElement, liste = feld.lastChild as HTMLUListElement;
  let wahl = -1;
  const lader = <T,>(datei: string) => {
    let daten: Promise<T | null> | undefined;
    return () => daten ??= fetch(basis + datei).then((r) => (r.ok ? r.json() as Promise<T> : Promise.reject(new Error(datei))))
      .catch(() => { daten = undefined; return null; });  // beim nächsten Tippen neu versuchen
  };
  const roh = lader<[string, string, string, string?][]>('suche.json');
  const fragen = lader<FragenSeite[]>('suche-fragen.json'), gesetze = lader<Gesetz[]>('suche-paragraphen.json');
  let seiten: Seite[] | undefined;
  const laden = async () => seiten ??= (await roh())?.map(([titel, pfad, bereich, stichworte]) => ({ titel, pfad, bereich, stichworte }));
  const zeile = (text: string, klasse = 'leer') => Object.assign(document.createElement('li'), { className: klasse, textContent: text });
  const link = (titel: string, pfad: string, bereich: string) => {
    const li = document.createElement('li'), a = document.createElement('a'), k = document.createElement('small');
    a.href = basis + pfad; a.textContent = titel; k.textContent = bereich; a.append(k); li.append(a); return li;
  };
  async function suchen() {
    const eingabe = ein.value;
    wahl = -1;
    if (!eingabe.trim()) { liste.hidden = true; return; }
    const stelle = stelleLesen(eingabe);
    const [verzeichnis, f, g] = await Promise.all([laden(), eingabe.trim().length > 2 ? fragen() : null, stelle ? gesetze() : null]);
    if (ein.value !== eingabe) return;  // inzwischen weitergetippt oder geleert
    if (!verzeichnis) {
      liste.replaceChildren(zeile('Das Verzeichnis der Seiten ließ sich nicht laden. Bitte noch einmal tippen.')); liste.hidden = false; return;
    }
    const aus: HTMLLIElement[] = [];
    const gruppe = <T,>(name: string, alle: T[], n: number, bau: (t: T) => HTMLLIElement, mehr: string) => {
      if (!alle.length) return;
      aus.push(zeile(name, 'kopf'), ...alle.slice(0, n).map(bau));
      if (alle.length > n) aus.push(zeile(`${alle.length - n} weitere, ${mehr}`));
    };
    if (g) gruppe('Paragraphen', stellenSuchen(g, eingabe), 6, (s) => link(`${s.nr} ${s.kurz}`, `${s.pfad}#${stelleAnker(s.nr)}`, ''),
      'bitte das Gesetz dazuschreiben');
    gruppe('Seiten', seitenSuchen(verzeichnis, eingabe), 8, (s) => link(s.titel, s.pfad, s.bereich), 'bitte genauer suchen');
    if (f) gruppe('Fragen', fragenSuchen(f, eingabe), 6, (s) => link(s.titel, s.pfad, ''), 'bitte genauer suchen');
    liste.replaceChildren(...(aus.length ? aus : [zeile('Nichts gefunden. Versuchen Sie ein Thema (Miete), ein Gesetz (ABGB) oder einen Paragraphen (§ 1319a ABGB).')]));
    liste.scrollTop = 0;
    liste.hidden = false;
  }
  ein.addEventListener('input', suchen);
  ein.addEventListener('focus', () => { laden(); if (ein.value) suchen(); });
  ein.addEventListener('keydown', (e) => {
    const a = liste.hidden ? [] : [...liste.querySelectorAll('a')];
    if (e.key === 'Escape') { liste.hidden = true; return; }
    if (e.key === 'Enter' && a.length) { location.href = a[Math.max(wahl, 0)]!.href; liste.hidden = true; return; }
    if (e.key !== 'ArrowDown' && e.key !== 'ArrowUp' || !a.length) return;
    e.preventDefault();
    wahl = (wahl + (e.key === 'ArrowDown' ? 1 : -1) + a.length) % a.length;
    a.forEach((x, i) => x.classList.toggle('wahl', i === wahl));
    a[wahl]!.scrollIntoView({ block: 'nearest' });
  });
  document.addEventListener('click', (e) => { if (!feld.contains(e.target as Node) || (e.target as Element).closest('a')) liste.hidden = true; });
  // geladen beim ersten Fokus oder Tippen: das Verzeichnis gleich holen, was schon dasteht gleich suchen
  laden();
  if (ein.value) suchen();
}
