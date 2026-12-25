import AustrianLawLean.Landespolizeistrafrecht.Rahmen

/-!
# Steiermärkisches Landes-Sicherheitsgesetz (StLSG): Strafrahmen der Verwaltungsübertretungen

Fassung: RIS, Landesrecht Steiermark, konsolidierte Fassung vom 15. Dezember 2026, Gesetzesnummer
20000211. Dokumentnummern: § 4 `LST40034594` (Fassung 13. August 2025), § 4a `LST40003196`,
§ 3a `LST40034593` (13. August 2025). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 4 Abs 1 StLSG:** „Verwaltungsübertretungen nach § 1 Abs. 1, § 2 und § 3 a Abs. 1 und 2 sind von den Bezirksverwaltungsbehörden, im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde ist, von der Landespolizeidirektion, mit Geldstrafe bis zu 5 000 Euro zu bestrafen.“ (Zuständigkeit: Bezirksverwaltungsbehörde oder Landespolizeidirektion.)
* **§ 4 Abs 2 StLSG:** „Verwaltungsübertretungen nach § 3 sowie nach den gemäß § 1 Abs. 2 und § 3a Abs. 3 erlassenen Verordnungen sind von den Bezirksverwaltungsbehörden mit Geldstrafe bis zu 5 000 Euro zu bestrafen.“
* **§ 4 Abs 3 StLSG (Auszug):** „Eine Verwaltungsübertretung begeht auch, wer“, danach unter anderem: „Tiere entgegen den Bestimmungen des § 3 b beaufsichtigt oder verwahrt;“, „gefährliche Tiere ohne eine Bewilligung gemäß § 3 c Abs.1 hält;“, und „ein Zelt, einen Wohnwagen, ein Wohnmobil oder eine ähnliche bewegliche Unterkunft aufstellt, wo dies durch Verordnung gemäß § 1 Abs. 3 verboten ist.“
* **§ 4 Abs 4 StLSG:** „Verwaltungsübertretungen gemäß Abs. 3 sind von der Bezirksverwaltungsbehörde mit
  Geldstrafe bis zu 5 000 Euro zu bestrafen.“
* **§ 4a Abs 3 StLSG:** „Erscheint die Erbringung einer sozialen Leistung nicht wirkungsvoll oder haben
  der/die Jugendliche und der gesetzliche Vertreter/die gesetzliche Vertreterin der Erbringung der
  sozialen Leistung nicht zugestimmt, so ist der/die Jugendliche mit einer Geldstrafe bis zu 218 Euro zu
  bestrafen. Eine Ersatzfreiheitsstrafe darf nicht verhängt werden.“

Die Strafbestimmung des § 4 nennt keine Ersatzfreiheitsstrafe. Im abgerufenen Gesamttext kommt
„Ersatzfreiheitsstrafe“ nur in § 4a Abs 3 vor (Stichprobe, Abruf vom 15. Dezember 2026).

Keine Rechtsprechung zu diesen Strafbestimmungen gefunden (VwGH-Suche, siehe `Landespolizeistrafrecht/Rahmen.lean`).

## Befunde

* `stmk_ess_nur_vstg`: Das Landesgesetz nennt keine Ersatzfreiheitsstrafe; in allen Zeilen außer dem Jugendlichen-Fall
  gilt deshalb § 16 Abs 2 VStG mit zwei Wochen (beim Jugendlichen ist sie verboten). Das ist eine Anwendung des Bundesrechts (siehe Rahmen).
* `stmk_jugend_keine_ersatzfreiheit`: Im Fall des § 4a Abs 3 (soziale Leistung nicht wirkungsvoll oder nicht
  zugestimmt) bekommt der Jugendliche höchstens 218 Euro und keine Ersatzfreiheitsstrafe (ausgewiesen, gibt § 4a
  Abs 3 wieder).
* `stmk_ess_zulaessig`: Kein Strafrahmen des StLSG übersteigt die Obergrenze von sechs Wochen (§ 16 Abs 2 Satz 2
  VStG). Echt geprüft ist nur die Zeile mit ausdrücklicher Ersatzfreiheitsstrafe (das Verbot beim Jugendlichen); die
  übrigen Zeilen erfüllen es nur unter der Annahme der zwei Wochen nach § 16 Abs 2 Satz 1 VStG.
* `Tatbestand.alle_vollstaendig`: Die Liste `Tatbestand.alle` enthält jeden Konstruktor; ein neuer, nicht eingetragener
  Tatbestand lässt den Beweis scheitern und fällt nicht still aus dem Vergleich.

## Nicht modelliert

* Die Rahmen dieses Moduls sind die seit dem 26. November 2024 geltenden; davor war der Höchstbetrag 2 000 Euro
  (`StLSG.Tatbestaende.hoechststrafe`). Die Tatbestände stehen in `StLSG.Tatbestaende` und `StLSG.Tierhaltung`.
* Hier wird nur der Rahmen geprüft; § 1 Abs 2 bis 4 und § 3d sind nirgends modelliert.
* § 4 Abs 6 und die Folgen des § 4a stehen in `StLSG.Tierhaltung` bzw. `StLSG.Tatbestaende`; die Zuständigkeit der
  Landespolizeidirektion (§ 4 Abs 1) ist nicht modelliert.
* Die Strafbemessung innerhalb des Rahmens (§ 19 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 1 bis 4, § 4a Abs 3 StLSG (Steiermark) | `stmk_ess_nur_vstg`, `stmk_jugend_keine_ersatzfreiheit`, `jugend_219`

namespace AustrianLawLean.StLSG.Strafen

open AustrianLawLean.Landespolizeistrafrecht.Rahmen

/-- Die Verwaltungsübertretungen des StLSG mit Strafbestimmung in § 4. -/
inductive Tatbestand where
  /-- § 4 Abs 1: § 1 Abs 1, § 2 sowie § 3a Abs 1 und 2. -/
  | ordnungUndSicherheit
  /-- § 4 Abs 2: § 3 sowie Verordnungen nach § 1 Abs 2 und § 3a Abs 3. -/
  | verordnungUndWeisung
  /-- § 4 Abs 3 Z 1 bis 6: Tierhaltung, gefährliche Tiere, Bewilligungsauflagen, Zutritt, Pisten, Zelte. -/
  | aufzaehlungAbs3
  /-- § 4a Abs 3 (Sonderstrafrahmen für Jugendliche, keine Strafbestimmung des § 4): die soziale Leistung erscheint
  nicht wirkungsvoll, oder der Jugendliche und der gesetzliche Vertreter haben nicht zugestimmt. Die Lesart, dass
  schon eine der beiden Verweigerungen genügt, ist nicht geprüft. -/
  | jugendlicherOhneLeistung
  deriving DecidableEq, Repr

/-- Alle Konstruktoren von `Tatbestand` (Vollständigkeit: `Tatbestand.alle_vollstaendig`). -/
def Tatbestand.alle : List Tatbestand :=
  [.ordnungUndSicherheit, .verordnungUndWeisung, .aufzaehlungAbs3, .jugendlicherOhneLeistung]

/-- Keine Zeile fehlt in `Tatbestand.alle`; ein neuer Konstruktor, der nicht eingetragen wird, lässt den Beweis scheitern. -/
theorem Tatbestand.alle_vollstaendig : ∀ t : Tatbestand, t ∈ Tatbestand.alle := by
  intro t; cases t <;> decide

/-- Strafrahmen nach § 4 Abs 1 bis 4 (5 000 Euro, keine Ersatzfreiheitsstrafe im Landesgesetz) und
§ 4a Abs 3 (218 Euro, keine Ersatzfreiheitsstrafe). -/
def strafrahmen : Tatbestand → Strafrahmen
  | .ordnungUndSicherheit => ⟨5000, .nichtBestimmt⟩
  | .verordnungUndWeisung => ⟨5000, .nichtBestimmt⟩
  | .aufzaehlungAbs3 => ⟨5000, .nichtBestimmt⟩
  | .jugendlicherOhneLeistung => ⟨218, .verboten⟩

/-- Geldstrafe bis zum Höchstbetrag des Tatbestands. -/
def geldstrafeZulaessig (t : Tatbestand) (betrag : Nat) : Bool :=
  decide (betrag ≤ (strafrahmen t).geldstrafeEuro)

/-- Befund: Das Landesgesetz regelt die Ersatzfreiheitsstrafe nur beim Jugendlichen-Fall (Verbot), sonst nicht
(in den übrigen Zeilen gilt § 16 Abs 2 VStG, zwei Wochen; siehe `Ersatz.hoechstWochen_nichtBestimmt`; beim
Jugendlichen ist sie verboten). -/
theorem stmk_ess_nur_vstg : ∀ t : Tatbestand,
    (strafrahmen t).ersatz = .nichtBestimmt ↔ t ≠ .jugendlicherOhneLeistung := by
  intro t; cases t <;> decide

/-- Ausgewiesen (§ 4a Abs 3): Jugendliche im Fall des § 4a Abs 3 bekommen höchstens 218 Euro und keine
Ersatzfreiheitsstrafe. -/
theorem stmk_jugend_keine_ersatzfreiheit :
    strafrahmen .jugendlicherOhneLeistung = ⟨218, .verboten⟩ := rfl

/-- Kein Strafrahmen des StLSG übersteigt die Obergrenze von sechs Wochen (§ 16 Abs 2 Satz 2 VStG). Echt geprüft ist
nur die Zeile mit ausdrücklicher Ersatzfreiheitsstrafe (hier das Verbot beim Jugendlichen); die Zeilen ohne eigene
Regelung (`.nichtBestimmt`) sind nur unter der Annahme der zwei Wochen nach § 16 Abs 2 Satz 1 VStG erfüllt. -/
theorem stmk_ess_zulaessig : ∀ t : Tatbestand, (strafrahmen t).essZulaessig = true := by
  intro t; cases t <;> decide

/-- Grenze bei 5 000 Euro, beidseitig. -/
theorem ordnung_5000 : geldstrafeZulaessig .ordnungUndSicherheit 5000 = true := by decide

theorem ordnung_5001 : geldstrafeZulaessig .ordnungUndSicherheit 5001 = false := by decide

/-- Grenze bei 5 000 Euro für Verordnungen und § 3 (§ 4 Abs 2), beidseitig. -/
theorem verordnung_5000 : geldstrafeZulaessig .verordnungUndWeisung 5000 = true := by decide

theorem verordnung_5001 : geldstrafeZulaessig .verordnungUndWeisung 5001 = false := by decide

/-- Grenze bei 5 000 Euro für die Aufzählung des § 4 Abs 3, beidseitig. -/
theorem aufzaehlung_5000 : geldstrafeZulaessig .aufzaehlungAbs3 5000 = true := by decide

theorem aufzaehlung_5001 : geldstrafeZulaessig .aufzaehlungAbs3 5001 = false := by decide

/-- Grenze bei 218 Euro für Jugendliche, beidseitig. -/
theorem jugend_218 : geldstrafeZulaessig .jugendlicherOhneLeistung 218 = true := by decide

theorem jugend_219 : geldstrafeZulaessig .jugendlicherOhneLeistung 219 = false := by decide

/-- Beispiel (nicht leer): Jugendliche ohne soziale Leistung. -/
example : strafrahmen .jugendlicherOhneLeistung = ⟨218, .verboten⟩ := rfl

/-- Beispiel (nicht leer): Ordnungswidrigkeit nach § 4 Abs 1. -/
example : strafrahmen .ordnungUndSicherheit = ⟨5000, .nichtBestimmt⟩ := rfl

end AustrianLawLean.StLSG.Strafen
