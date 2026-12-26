// Einkommensteuer 2026: EStG/Tarif.lean (`steuerGenau`, `tarif2026`) und EStG/Absetzbetraege.lean (`steuerNachAbsetzbetraegen`,
// `avabEuro`, `verkehrsabsetzbetragCent`). Das Einkommen steht in Euro, jede Steuer in Cent. Aus site/seite.js; geladen, wenn der
// Rechner sichtbar wird (beispiele.ts).
import { ENDE as ende, GRENZEN as grenzen, SAETZE as saetze, steuer, stufenteil } from './regeln';

export function einrichten(est: HTMLElement): void {
  const zahl = (n: number) => String(n).replace(/\B(?=(\d{3})+$)/g, '\u00a0');
  const euro = (c: number) => zahl(Math.floor(Math.abs(c) / 100)) + ',' + String(Math.abs(c) % 100).padStart(2, '0');
  const g = (i: number) => grenzen[i]!, s = (i: number) => saetze[i]!;
  // bis zu welchem Einkommen reicht eine Steuer von c Cent? So wird aus einem Absetzbetrag eine Fläche
  const bis = (c: number) => {
    let i = 0;
    while (i < 4 && c > s(i) * (g(i + 1) - g(i))) { c -= s(i) * (g(i + 1) - g(i)); i++; }
    return Math.min(g(i) + c / s(i), ende);
  };
  const X = (x: number) => 8 + x * 384 / ende, flaeche = (a: number, b: number, art?: string) => saetze.map((p, i) => {
    const von = Math.max(a, g(i)), zu = Math.min(b, g(i + 1));
    return zu > von ? `<rect class="${art || 's' + (i + 1)}" x="${X(von).toFixed(1)}" y="${154 - p * 2.6}" width="${(X(zu) - X(von)).toFixed(1)}" height="${p * 2.6}"/>` : '';
  }).join('');
  const muster = (id: string, d: string) => `<pattern id="${id}" width="5" height="5" patternUnits="userSpaceOnUse"><path d="${d}"/></pattern>`;
  const fest = '<defs>' + muster('streif1', 'M-1 1L1 -1M0 5L5 0M4 6L6 4') + muster('streif2', 'M-1 4L1 6M0 0L5 5M4 -1L6 1') + '</defs>' + flaeche(0, ende, 'frei')
    + saetze.map((p, i) => `<text x="${((X(g(i)) + X(g(i + 1))) / 2).toFixed(1)}" y="${149 - p * 2.6}" text-anchor="middle">${p} %</text>`).join('')
    + [0, 3, 6, 9, 12].map((t) => `<text x="${X(t * 1e4)}" y="168" text-anchor="${t % 12 ? 'middle' : t ? 'end' : 'start'}">${zahl(t * 1e4)}</text>`).join('');
  const bild = est.querySelector<HTMLElement>('.treppe')!;
  const [schieber, feld] = est.querySelectorAll('[type=range], [type=number]') as unknown as [HTMLInputElement, HTMLInputElement];
  const betraege = est.querySelectorAll('.abzug output'), klein = est.querySelectorAll('.abzug small'), schnitt = est.querySelectorAll('.saetze b');
  const allein = est.querySelector<HTMLInputElement>('[name=allein]')!, arbeit = est.querySelector<HTMLInputElement>('[name=arbeit]')!;
  const zeilen = est.querySelectorAll('.probe li');
  let x = +feld.value;
  function rechnen() {
    const kinder = +est.querySelector<HTMLInputElement>('[name=kinder]:checked')!.value, ohneKind = !kinder;
    allein.disabled = ohneKind;
    const { T, bonus, wirkt, ae, va, zuschlag, S } = steuer(x, kinder, allein.checked, arbeit.checked);
    const a = bis(wirkt), b = Math.min(bis(wirkt + ae + va), x);  // Streifen nur, wo Steuer ist
    bild.innerHTML = '<svg viewBox="0 0 400 172">' + fest + flaeche(0, x)
      + (wirkt ? flaeche(0, a, 'weg') + flaeche(0, a, 'bonus') : '') + (ae + va ? flaeche(a, b, 'weg') + flaeche(a, b, 'absetz') : '')
      + `<path class="griff" d="M${X(x).toFixed(1)} 6V154"/><circle class="griff" cx="${X(x).toFixed(1)}" cy="6" r="5"/></svg>`;
    schieber.value = String(x); schieber.setAttribute('aria-valuetext', zahl(x) + ' Euro');
    const stufe = saetze.findIndex((_, i) => x < g(i + 1) || i === 4), satz = x < g(0) ? 0 : s(stufe);  // Satz für den nächsten Euro
    const oben = saetze.findIndex((_, i) => x <= g(i + 1));  // Stufe des letzten Euro
    schnitt[0]!.textContent = satz + ' %'; schnitt[1]!.textContent = (x ? T / x : 0).toFixed(1).replace('.', ',') + ' %';
    const minus = (c: number) => c ? '− ' + euro(c) : '0,00';
    [euro(T), minus(wirkt), minus(ae), minus(va), (S < 0 ? '− ' : '') + euro(S)].forEach((t, i) => { betraege[i]!.textContent = t; });
    betraege[5]!.textContent = (x && S > 0 ? S / x : 0).toFixed(1).replace('.', ',') + ' %';  // Cent je Euro = Prozent
    est.querySelector('.summe div')!.textContent = S < 0 ? 'Steuer, rechnerisch' : 'Steuer';
    klein[0]!.textContent = wirkt < bonus ? `Familienbonus Plus: ${euro(bonus)}, aber nie unter null` : 'Familienbonus Plus';
    klein[2]!.textContent = va && zuschlag ? 'Verkehrsabsetzbetrag mit Zuschlag' + (x > 19761 ? ', der mit dem Einkommen sinkt' : '') : 'Verkehrsabsetzbetrag';
    est.querySelector('.ergebnis')!.innerHTML = S > 0
      ? `<b>${euro(S)} Euro Steuer.</b> ` + (T > S ? `Die Absetzbeträge nehmen ${euro(T - S)} Euro von der Steuer weg. Das Einkommen bleibt bei ${zahl(x)} Euro.`
        : `${s(oben)} % gelten nur für den Teil über ${zahl(g(oben))} Euro (${zahl(x - g(oben))} Euro), nicht für das ganze Einkommen.`)
      : S < 0 ? `<b>Keine Steuer.</b> Rechnerisch liegt sie ${euro(S)} Euro unter null. Ob davon etwas ausbezahlt wird, regelt § 33 Abs 8; das rechnet dieses Bild nicht.`
      : '<b>Keine Steuer.</b> ' + (T ? ae + va ? 'Die Absetzbeträge sind genau so hoch wie die Steuer nach dem Tarif.' : 'Der Familienbonus Plus drückt sie auf null, aber nicht darunter.'
        : `Die ersten ${zahl(g(0))} Euro sind frei${bonus ? ', da hat der Familienbonus Plus nichts abzuziehen' : ''}.`);
    // rechts: die Summanden von `steuerGenau` und der Satz, den Lean für genau diese Wahl prüft
    saetze.forEach((p, i) => {
      const t = stufenteil(x, i);
      zeilen[i]!.classList.toggle('leer', !t); zeilen[i]!.firstChild!.textContent = `${p} * ${t * 100}`;
      zeilen[i]!.lastChild!.textContent = t ? `${p} % von ${zahl(t)} Euro` : `${p} % ab ${zahl(g(i))} Euro`;
    });
    const uebrige = [ae && `100 * avabEuro betraege2026 ${kinder}`, va && `verkehrsabsetzbetragCent betraege2026\n    true false ${x * 100}`]
      .filter(Boolean).join('\n    + ') || '0';
    est.querySelector('.beispiel pre')!.innerHTML = '<b class="k">example</b> : ' + (bonus || va
      ? `steuerNachAbsetzbetraegen\n  (steuerGenau tarif2026 ${x * 100} / 100)\n  (${kinder} * fbpJahrCent false)\n  (${uebrige})\n  = ${S}`
      : `steuerGenau tarif2026 ${x * 100} = ${T * 100}`) + ' := <b class="k">by</b> decide';
  }
  const setzen = (wert: number | string) => { x = Math.min(Math.max(Math.round(+wert) || 0, 0), ende); rechnen(); };
  schieber.addEventListener('input', () => { setzen(schieber.value); feld.value = String(x); });
  feld.addEventListener('input', () => setzen(feld.value)); feld.addEventListener('change', () => { feld.value = String(x); });
  est.querySelectorAll('.abzug input').forEach((e) => e.addEventListener('change', rechnen));
  const ziehen = (e: PointerEvent) => {
    const r = (bild.firstChild as Element).getBoundingClientRect();
    setzen(Math.round(((e.clientX - r.left) / r.width * 400 - 8) / 384 * ende / 100) * 100); feld.value = String(x);
  };
  bild.addEventListener('pointerdown', (e) => { bild.setPointerCapture(e.pointerId); ziehen(e); });
  bild.addEventListener('pointermove', (e) => { if (e.buttons) ziehen(e); });
  rechnen();
}
