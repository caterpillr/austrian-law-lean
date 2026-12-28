// Die Mandatsverteilung der Nationalratswahl, abgeschrieben aus den Lean-Dateien (ohne DOM, damit ein Test sie mit Lean
// vergleichen kann): `NRWO/DrittesVerfahren.lean` (§§ 106, 107) und `NRWO/Landeswahlkreis.lean` (§§ 96 Abs 7, 97, 100,
// 101). Alles in ganzen Zahlen; die Produkte bleiben bei Stimmen bis 100 Millionen weit unter 2^53.

/** § 1 Abs 1 NRWO: Zahl der Mitglieder des Nationalrates. */
export const MITGLIEDER = 183;

export interface Partei { stimmen: number; grundmandate: number; vorher: number; bundesvorschlag: boolean }
export interface Verteilung {
  mandate: number[]; los: boolean[]; losMandate: number; teilnahme: boolean[]; wahlzahl: [number, number]; runden: number;
}
export type Ergebnis =
  | { art: 'unstimmig' } | { art: 'keinePartei' } | { art: 'losUeberAbs7' } | ({ art: 'verteilt' } & Verteilung);

const summe = (xs: number[]): number => xs.reduce((a, b) => a + b, 0);

/** Eine eingegebene ganze Zahl lesen: „420000“, „420.000“ oder „420 000“; leer zählt als 0. Alles andere (Kommazahl,
 *  Minus, falsch gesetzte Punkte, über `hoechstens`) wird gemeldet und nie umgedeutet oder gekappt. */
export function liesZahl(text: string, hoechstens: number): { wert: number } | { fehler: string } {
  const t = text.trim();
  if (t === '') return { wert: 0 };
  if (!/^(\d+|[1-9]\d{0,2}([. \u00a0\u202f])\d{3}(\2\d{3})*)$/.test(t)) {
    return { fehler: `„${t}“ ist keine ganze Zahl ab 0 (Tausender mit Punkt oder Leerzeichen)` };
  }
  const wert = Number(t.replace(/\D/g, ''));
  if (wert > hoechstens) return { fehler: `„${t}“ ist zu groß: höchstens ${hoechstens.toLocaleString('de-AT')}` };
  return { wert };
}

/** § 100 Abs 1, § 107 Abs 2: ein Grundmandat oder mindestens 4 % aller gültigen Stimmen. */
export const ueberSperrklausel = (stimmen: number, gesamt: number, grundmandate: number): boolean =>
  grundmandate > 0 || (gesamt > 0 && gesamt <= 25 * stimmen);

/** Schrittweises D'Hondt wie `dhondtListe`; bei gleichem Quotienten gewinnt der kleinere Index. */
export function dhondt(stimmen: number[], sitze: number): number[] {
  const m = stimmen.map(() => 0);
  if (!m.length) return m;
  for (let k = 0; k < sitze; k++) {
    let b = 0;
    for (let i = 1; i < stimmen.length; i++) if (stimmen[b]! * (m[i]! + 1) < stimmen[i]! * (m[b]! + 1)) b = i;
    m[b]!++;
  }
  return m;
}

export function qualifiziert(ps: Partei[], i: number): boolean {
  return ueberSperrklausel(ps[i]!.stimmen, summe(ps.map((p) => p.stimmen)), ps[i]!.grundmandate);
}

export function stimmig(ps: Partei[]): boolean {
  return ps.every((p, i) => p.grundmandate <= p.vorher && (p.vorher === 0 || qualifiziert(ps, i)))
    && summe(ps.map((p) => p.vorher)) <= MITGLIEDER;
}

/** Das dritte Ermittlungsverfahren samt Wiederholung bei Überhang (§ 107 Abs 2 bis 8). */
export function drittes(ps: Partei[]): Ergebnis {
  if (!stimmig(ps)) return { art: 'unstimmig' };
  let aktiv = ps.map((p, i) => qualifiziert(ps, i) && p.bundesvorschlag);
  for (let runde = 1; runde <= ps.length + 1; runde++) {
    const abzug = summe(ps.map((p, i) => (aktiv[i] ? 0 : p.vorher)));
    const sitze = Math.max(MITGLIEDER - abzug, 0);
    const f = ps.map((p, i) => (aktiv[i] ? p.stimmen : 0));
    if (sitze > 0 && summe(f) === 0) return { art: 'keinePartei' };
    const m = dhondt(f, sitze);
    // die Wahlzahl ist die kleinste zugeteilte Teilzahl
    let w: [number, number] = [0, 1], erste = true;
    m.forEach((mi, i) => {
      if (mi > 0 && (erste || f[i]! * w[1] < w[0] * mi)) { w = [f[i]!, mi]; erste = false; }
    });
    const [wz, wn] = w;
    const grund = m.map((mi, i) => (mi > 0 && f[i]! * wn === wz * mi ? mi - 1 : mi));
    const gleich = grund.map((g, i) => aktiv[i]! && f[i]! * wn === wz * (g + 1));
    const rest = Math.max(sitze - summe(grund), 0);
    const anzahlGleich = gleich.filter(Boolean).length;
    let mindestens: number[], los: boolean[], losMandate = 0;
    if (anzahlGleich <= rest) {
      mindestens = grund.map((g, i) => g + (gleich[i] ? 1 : 0));
      los = ps.map(() => false);
    } else {
      // § 107 Abs 6 Satz 3 und 4: zuerst wer sonst unter Abs 7 fiele
      const vorrang = gleich.map((g, i) => g && grund[i]! + 1 === ps[i]!.vorher);
      const anzahlVorrang = vorrang.filter(Boolean).length;
      if (rest < anzahlVorrang) return { art: 'losUeberAbs7' };
      mindestens = grund.map((g, i) => g + (vorrang[i] ? 1 : 0));
      los = gleich.map((g, i) => g && !vorrang[i] && anzahlVorrang < rest);
      losMandate = rest - anzahlVorrang;
    }
    const unter = ps.map((p, i) => aktiv[i]! && mindestens[i]! < p.vorher);
    if (unter.some(Boolean)) { aktiv = aktiv.map((a, i) => a && !unter[i]); continue; }
    return {
      art: 'verteilt', mandate: ps.map((p, i) => (aktiv[i] ? mindestens[i]! : p.vorher)), los, losMandate,
      teilnahme: aktiv, wahlzahl: w, runden: runde,
    };
  }
  return { art: 'keinePartei' }; // nie erreicht (`nie_erschoepft`)
}

export interface LandPartei { regional: number[]; bundesweit: boolean }
export interface Zeile { regional: number[]; grundmandate: number; teilnahme: boolean; zweites: number }
export interface Land { wahlzahl: number; zeilen: Zeile[]; restmandate: number }

/** Erstes und zweites Ermittlungsverfahren in einem Landeswahlkreis; `null` ohne Mandate. */
export function landeswahlkreis(ps: LandPartei[], mandate: number): Land | null {
  if (mandate === 0) return null;
  const parteisumme = ps.map((p) => summe(p.regional));
  const w = Math.floor(summe(parteisumme) / mandate) + 1;
  const zeilen = ps.map((p, i) => {
    const regional = p.regional.map((s) => Math.floor(s / w));
    const grundmandate = summe(regional);
    const teilnahme = grundmandate > 0 || p.bundesweit;
    const zweites = teilnahme ? Math.max(Math.floor(parteisumme[i]! / w) - grundmandate, 0) : 0;
    return { regional, grundmandate, teilnahme, zweites };
  });
  return { wahlzahl: w, zeilen, restmandate: Math.max(mandate - summe(zeilen.map((z) => z.grundmandate + z.zweites)), 0) };
}
