// Grundmodul jeder Seite (aus site/seite.js, konzepte/astro-umstieg.md Abschnitt 3e): Inhaltsverzeichnis, Menü, Hell/Dunkel,
// Suchfeld und gestapelte Tabellen. Alles Weitere lädt es nur, wenn die Seite es braucht: den Code der Suche beim ersten Fokus,
// Sortieren und Filtern bei Tabellen mit Klasse `sortierbar`, die Bildansicht bei Bildern im Text, die Suche über alle Tabellen einer Seite, die Vergrößerung eingebetteter Diagramme (Lupenknopf), die Beispiele der Startseite,
// die Umfangskarte samt Daten, wenn sie sichtbar wird.
// Ohne JavaScript bleiben Menü und alle Seiten benutzbar.
const basis = import.meta.env.BASE_URL;
const menue = document.getElementById('menue')!;
const breit = matchMedia('(min-width: 72rem)');

// Inhaltsverzeichnis: kommt offen aus dem Bau; über dem Text (schmal) zugeklappt
const toc = document.querySelector<HTMLDetailsElement>('details.toc');
const platz = matchMedia('(min-width: 80rem)');
const tocStellen = () => { if (toc) toc.open = platz.matches; };
tocStellen(); platz.addEventListener('change', tocStellen);

// Menügruppen im Kopf schließen sich bei Klick daneben und mit Escape
const zu = () => menue.querySelectorAll<HTMLDetailsElement>('details[open]').forEach((d) => { d.open = false; });
const alsKopf = () => breit.matches;
// Untermenü (dritte Ebene): Knopf klappt auf und zu (aria-expanded); im Kopf öffnet es auch beim Überfahren und bei Tastaturfokus (CSS),
// Escape schließt es und gibt den Fokus an den Knopf zurück. Ohne JavaScript steht es mobil immer offen, im Kopf öffnet es per Maus/Fokus.
menue.classList.add('js');
menue.querySelectorAll<HTMLElement>('.mit-unter').forEach((m) => {
  const knopf = m.querySelector<HTMLButtonElement>('.unter-knopf')!;
  const anzeigen = () => {
    const offen = m.classList.contains('offen')
      || (breit.matches && !m.classList.contains('geschlossen') && (m.matches(':hover') || m.matches(':focus-within')));
    knopf.setAttribute('aria-expanded', String(offen));
  };
  knopf.addEventListener('click', () => { m.classList.remove('geschlossen'); m.classList.toggle('offen'); anzeigen(); });
  m.addEventListener('mouseenter', anzeigen);
  m.addEventListener('mouseleave', () => { m.classList.remove('geschlossen'); anzeigen(); });
  m.addEventListener('focusin', anzeigen);
  m.addEventListener('focusout', () => setTimeout(() => { if (!m.matches(':focus-within')) m.classList.remove('geschlossen'); anzeigen(); }));
  m.addEventListener('keydown', (e) => {
    if (e.key !== 'Escape' || !(m.classList.contains('offen') || knopf.getAttribute('aria-expanded') === 'true')) return;
    m.classList.remove('offen'); m.classList.add('geschlossen'); anzeigen();
    if (m.querySelector('.unter')!.contains(document.activeElement)) knopf.focus();
    e.stopPropagation();
  });
  breit.addEventListener('change', () => { m.classList.remove('offen', 'geschlossen'); anzeigen(); });
});
document.addEventListener('click', (e) => { if (alsKopf() && !(e.target as Element).closest('#menue details')) zu(); });
document.addEventListener('keydown', (e) => { if (e.key === 'Escape' && alsKopf()) zu(); });
document.addEventListener('click', (e) => {
  if (!alsKopf()) return;
  menue.querySelectorAll('.mit-unter.offen').forEach((m) => {
    if (!m.contains(e.target as Node)) { m.classList.remove('offen'); m.querySelector('.unter-knopf')!.setAttribute('aria-expanded', 'false'); }
  });
});

// Links ins RIS: Tooltip erst beim Überfahren oder Fokus gesetzt, damit er nicht in jeder Tabellenzeile im HTML steht (Aussehen: site/style.css)
const risTitel = (e: Event) => {
  const a = (e.target as Element).closest?.('a[href*="ris.bka.gv.at/"]');
  if (a && !a.hasAttribute('title')) a.setAttribute('title', 'Quelle im RIS, dem Rechtsinformationssystem des Bundes (externe Seite)');
};
document.addEventListener('mouseover', risTitel);
document.addEventListener('focusin', risTitel);

// Hell, Dunkel oder wie das System: Sonne oder Mond zeigt, was gerade gilt
const sonne = '<svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="4.2"/><path d="M12 2.8v2.4M12 18.8v2.4M2.8 12h2.4M18.8 12h2.4M5.5 5.5l1.7 1.7M16.8 16.8l1.7 1.7M5.5 18.5l1.7-1.7M16.8 7.2l1.7-1.7"/></svg>';
const mond = '<svg viewBox="0 0 24 24"><path d="M20 14.2A8.3 8.3 0 0 1 9.8 4a8.3 8.3 0 1 0 10.2 10.2z"/></svg>';
const modus = document.createElement('details');
modus.className = 'modus';
modus.innerHTML = '<summary></summary><div>' + [['light', 'Hell'], ['dark', 'Dunkel'], ['system', 'System']]
  .map(([w, n]) => `<button type="button" value="${w}">${n}</button>`).join('') + '</div>';
const modusKnopf = modus.firstChild as HTMLElement;
const modusZeigen = () => {
  const dunkel = document.documentElement.dataset.theme === 'dark';
  modusKnopf.innerHTML = dunkel ? mond : sonne;
  modusKnopf.title = 'Farbschema: ' + (dunkel ? 'dunkel' : 'hell') + (modusWahl() === 'system' ? ' (wie das System)' : '');
  modusKnopf.setAttribute('aria-label', modusKnopf.title);
  modus.querySelectorAll('button').forEach((b) => b.setAttribute('aria-pressed', String(b.value === modusWahl())));
};
modus.addEventListener('click', (e) => {
  const b = (e.target as Element).closest('button');
  if (b) { modusSetzen(b.value); modus.open = false; modusKnopf.focus(); }
});
addEventListener('modus', modusZeigen); modusZeigen();
const marke = document.querySelector('header .brand')!;
marke.after(modus);
document.addEventListener('click', (e) => { if (!modus.contains(e.target as Node)) modus.open = false; });
document.addEventListener('keydown', (e) => { if (e.key === 'Escape') modus.open = false; });

// Suche über die Titel aller Seiten: das Feld steht sofort da, Code und Verzeichnis kommen erst beim ersten Fokus
const feld = document.createElement('div');
feld.className = 'suche';
feld.innerHTML = '<input type="search" placeholder="Suchen" aria-label="Seiten, Fragen und Paragraphen suchen" autocomplete="off"><ul hidden></ul>';
marke.after(feld);
const ein = feld.firstChild as HTMLInputElement;
let suche: Promise<unknown> | undefined;
const sucheLaden = () => {
  suche ??= import('./suche').then((m) => m.einrichten(feld, basis)).catch(() => { suche = undefined; });
};
ein.addEventListener('focus', sucheLaden);
ein.addEventListener('input', sucheLaden);
document.addEventListener('keydown', (e) => {
  if (e.key === '/' && !/INPUT|TEXTAREA/.test(document.activeElement?.tagName ?? '')) { e.preventDefault(); ein.focus(); }
});

// Tabellen, die am Telefon nicht in die Breite passen, werden gestapelt (style.css, `.stapel`)
const schmal = matchMedia('(max-width: 45rem)');
const tabellen = [...document.querySelectorAll<HTMLTableElement>('.table-wrap > table')].filter((t) => t.tHead);
const stapeln = () => tabellen.forEach((t) => {
  t.classList.remove('stapel');
  const rahmen = t.parentNode as HTMLElement;
  if (!schmal.matches || rahmen.scrollWidth <= rahmen.clientWidth + 2) return;
  const namen = [...t.tHead!.rows[0]!.cells].map((c) => c.textContent!.trim());
  for (const zeile of t.tBodies[0]!.rows) {
    [...zeile.cells].forEach((z, i) => { if (namen[i] && !z.dataset.label) z.dataset.label = namen[i]; });
  }
  t.classList.add('stapel');
});
stapeln(); schmal.addEventListener('change', stapeln);

// Startzeilen für KI-Agenten (Startseite): Knopf „Kopieren“ nur mit Zwischenablage; ohne JavaScript bleibt die Zeile markierbar
if (navigator.clipboard) document.querySelectorAll<HTMLElement>('.startzeile').forEach((z) => {
  const zeile = z.querySelector('code'), knopf = z.querySelector('button');
  if (!zeile || !knopf) return;
  knopf.hidden = false;
  knopf.addEventListener('click', () => {
    navigator.clipboard.writeText(zeile.textContent!.trim()).then(
      () => { knopf.textContent = 'Kopiert'; },
      () => { knopf.textContent = 'Bitte markieren'; },
    ).finally(() => setTimeout(() => { knopf.textContent = 'Kopieren'; }, 2000));
  });
});

// Nur wo nötig nachladen
const bilder = [...document.querySelectorAll<HTMLImageElement>('main img')].filter((b) => !b.closest('a'));
if (bilder.length) import('./bild').then((m) => m.einrichten(bilder));
const diagramme = [...document.querySelectorAll<HTMLElement>('main .dot-bild')];
if (diagramme.length) import('./diagramm').then((m) => m.einrichten(diagramme));
const sortierbar = document.querySelectorAll<HTMLTableElement>('table.sortierbar');
if (sortierbar.length) import('./tabelle').then((m) => m.einrichten(sortierbar));
const tabellenSuche = document.querySelector<HTMLElement>('main .tabellensuche');  // ein Suchfeld für alle Tabellen der Seite
if (tabellenSuche) import('./tabellensuche').then((m) => m.einrichten(tabellenSuche));
const beispiele = document.getElementById('beispiele');
if (beispiele) import('./beispiele').then((m) => m.einrichten(beispiele));
const mandate = document.getElementById('mandatsrechner');  // Seite „Mandatsrechner“
if (mandate) import('./rechner/wahl').then((m) => { m.einrichten(mandate); m.landEinrichten(document.getElementById('landesrechner')!); });
const gruppenKarte = document.querySelector<HTMLElement>('.gruppen-karte');  // Karte einer Gesetzesgruppe: Hover und Fokus
if (gruppenKarte) import('./gruppenkarte').then((m) => m.einrichten(gruppenKarte));
const karte = document.getElementById('umfang-karte');
if (karte?.dataset.daten) {  // Umfangskarte: Skript und Daten erst, wenn sie sichtbar wird
  const beobachter = new IntersectionObserver((e) => {
    if (!e.some((x) => x.isIntersecting)) return;
    beobachter.disconnect();
    import('./umfangkarte').then((m) => m.einrichten(karte));
  }, { rootMargin: '200px' });
  beobachter.observe(karte);
}
