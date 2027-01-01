// Startseite: mehrere Beispiele, je ein Reiter (Leiste in site/abstimmung.html); ohne JavaScript stehen sie untereinander. Jeder Rechner lädt
// sein Skript erst, wenn er sichtbar wird (IntersectionObserver und import(), konzepte/astro-umstieg.md Abschnitt 3e).
const rechner: Record<string, () => Promise<{ einrichten: (e: HTMLElement) => void }>> = {
  abstimmung: () => import('./rechner/nationalrat'),
  umlaufbeschluss: () => import('./rechner/wohnhaus'),
  einkommensteuer: () => import('./rechner/einkommensteuer'),
  wahl: () => import('./rechner/wahl'),
};

export function einrichten(rahmen: HTMLElement): void {
  const leiste = rahmen.querySelector<HTMLElement>('.reiter')!;
  const reiter = [...leiste.querySelectorAll('button')];
  const felder = reiter.map((b) => document.getElementById(b.getAttribute('aria-controls')!)!);
  reiter.forEach((b, i) => b.addEventListener('click', () => waehlen(felder[i]!)));
  function waehlen(feld: HTMLElement) {
    felder.forEach((f, i) => {
      f.hidden = f !== feld; reiter[i]!.setAttribute('aria-selected', String(f === feld)); reiter[i]!.tabIndex = f === feld ? 0 : -1;
    });
  }
  leiste.addEventListener('keydown', (e) => {
    if (e.key !== 'ArrowRight' && e.key !== 'ArrowLeft') return;
    const i = (reiter.indexOf(document.activeElement as HTMLButtonElement) + (e.key === 'ArrowRight' ? 1 : -1) + reiter.length) % reiter.length;
    waehlen(felder[i]!); reiter[i]!.focus();
  });
  const ausAdresse = () => felder.find((f) => '#' + f.id === location.hash);
  waehlen(ausAdresse() || felder[0]!);
  rahmen.classList.add('bereit');  // ab jetzt gilt `hidden` statt der Vorauswahl in style.css
  addEventListener('hashchange', () => { const f = ausAdresse(); if (f) { waehlen(f); f.scrollIntoView(); } });

  // Rechner erst bei Sichtbarkeit laden (ein verborgener Reiter wird erst sichtbar, wenn man ihn wählt)
  const beobachter = new IntersectionObserver((eintraege) => {
    for (const e of eintraege) {
      if (!e.isIntersecting) continue;
      beobachter.unobserve(e.target);
      const feld = e.target as HTMLElement;
      rechner[feld.id]!().then((m) => m.einrichten(feld));
    }
  }, { rootMargin: '200px' });
  felder.filter((f) => rechner[f.id]).forEach((f) => beobachter.observe(f));
}
