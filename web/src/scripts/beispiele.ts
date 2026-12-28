// Startseite: mehrere Beispiele, je ein Reiter; ohne JavaScript stehen sie untereinander (aus site/seite.js). Jeder Rechner lädt
// sein Skript erst, wenn er sichtbar wird (IntersectionObserver und import(), konzepte/astro-umstieg.md Abschnitt 3e).
const rechner: Record<string, () => Promise<{ einrichten: (e: HTMLElement) => void }>> = {
  abstimmung: () => import('./rechner/nationalrat'),
  umlaufbeschluss: () => import('./rechner/wohnhaus'),
  einkommensteuer: () => import('./rechner/einkommensteuer'),
  wahl: () => import('./rechner/wahl'),
};

export function einrichten(rahmen: HTMLElement): void {
  const felder = [...rahmen.children] as HTMLElement[], leiste = document.createElement('div');
  leiste.className = 'reiter'; leiste.setAttribute('role', 'tablist'); leiste.setAttribute('aria-label', 'Beispiele');
  const reiter = felder.map((f) => {
    const b = document.createElement('button');
    b.type = 'button'; b.id = 'reiter-' + f.id; b.textContent = f.dataset.reiter!;
    b.setAttribute('role', 'tab'); b.setAttribute('aria-controls', f.id);
    f.setAttribute('role', 'tabpanel'); f.setAttribute('aria-labelledby', b.id);
    b.addEventListener('click', () => waehlen(f));
    leiste.append(b); return b;
  });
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
  rahmen.prepend(leiste);
  const ausAdresse = () => felder.find((f) => '#' + f.id === location.hash);
  waehlen(ausAdresse() || felder[0]!);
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
