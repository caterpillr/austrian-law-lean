import AustrianLawLean.IntG.Vereinbarung
import AustrianLawLean.VStG.Verjaehrung

/-!
# Integrationsgesetz: Strafbestimmungen und Verjährung beim Dauerdelikt (§ 23 IntG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Integrationsgesetz (IntG, BGBl. I Nr. 68/2017, Gesetzesnummer 20009891):
§ 23 (`NOR40223173`). Zitat im RIS gelesen.

§ 23 IntG: „(1) Wer zur Erfüllung des Moduls 1 der Integrationsvereinbarung verpflichtet ist und den Nachweis zwei Jahre nach Erteilung
des Aufenthaltstitels nach dem Niederlassungs- und Aufenthaltsgesetz bzw. im Falle, dass eine Verlängerung gemäß § 9 Abs. 2 oder
Abs. 2a gewährt wurde, nach Ablauf dieses Zeitraums, aus Gründen, die ausschließlich ihm zuzurechnen sind, nicht erbringt, begeht
eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 500 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu zwei
Wochen, zu bestrafen. (2) Wer 1. eine andere Person in seinem Namen die Integrationsprüfung ablegen lässt oder 2. für eine andere Person
in deren Namen die Integrationsprüfung ablegt, begeht eine Verwaltungsübertretung und ist mit Geldstrafe von 500 Euro bis 2 500 Euro, im
Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu sechs Wochen zu bestrafen. (3) Wer bei der Integrationsprüfung nicht erlaubte
Hilfsmittel verwendet, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 1 000 Euro, im Fall ihrer Uneinbringlichkeit mit
Freiheitsstrafe bis zu zwei Wochen, zu bestrafen. (4) Wer Nachweise über die erfolgreiche Absolvierung der Integrationsprüfung ausstellt,
obwohl er weiß oder wissen müsste, dass die im Nachweis genannte Person nicht über die erforderlichen Kenntnisse verfügt, begeht eine
Verwaltungsübertretung und ist mit Geldstrafe von 1 000 Euro bis zu 5 000 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe
bis zu drei Wochen, zu bestrafen. (5) Strafbehörde in den Fällen der Abs. 1 bis 4 ist die örtlich zuständige Bezirksverwaltungsbehörde.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 beim VwGH (`ris.py judikatur "IntG §23" --gericht Vwgh --text`: 4 Treffer, alle im RIS gelesen):

* **VwGH Ro 2019/22/0002** (14. 11. 2019), zur Frist von zwei Jahren in § 9 Abs 2 und § 23 Abs 1:
  `ECLI:AT:VWGH:2019:RO2019220002.J02`: Die Frist »bedeutet nicht, dass nach Ablauf dieser Frist die Erfüllung des Moduls 1 der Integrationsvereinbarung nicht mehr geboten wäre«.
  `ECLI:AT:VWGH:2019:RO2019220002.J02`: Das Verwaltungsgericht sei »rechtsirrig davon ausgegangen, dass es sich beim Verwaltungsstraftatbestand iSd § 9 iVm § 23 Abs. 1 IntG 2017 um ein Unterlassungsdelikt, das die Nichtvornahme einer Handlung zu einem bestimmten Stichtag unter Strafe stellt, handle.«
  `ECLI:AT:VWGH:2019:RO2019220002.J02`: »Die gegenständliche Unterlassung begründet vielmehr ein Dauerdelikt, bei dem die Frist für die Verfolgungsverjährung nicht bereits mit dem Ablauf der vom Gesetz zugestandenen Frist zu laufen beginnt, sondern erst mit der Nachholung der gebotenen Maßnahme«
* **VwGH Ra 2023/01/0120** (19. 8. 2024):
  `ECLI:AT:VWGH:2024:RA2023010120.L01`: »Das Delikt nach § 23 Abs. 1 erster Fall IntG ist ein Unterlassungs- und Dauerdelikt, bei dem die Verjährungsfrist erst mit der Nachholung der gebotenen Maßnahme (hier: der Erbringung des Nachweises der Erfüllung des Moduls 1 der Integrationsvereinbarung) zu laufen beginnt, nicht jedoch mit dem Ablauf der Frist, innerhalb derer der Nachweis grundsätzlich zu erbringen gewesen wäre«.
* **VwGH Ra 2021/21/0020** (8. 4. 2021) und **Ra 2021/21/0163** (29. 8. 2024): Wurde der Integrationsnachweis noch im Beschwerdeverfahren nachträglich erbracht, ist eine Rückkehrentscheidung als zusätzliche Sanktion für die Verspätung nicht mehr verhältnismäßig,
  `ECLI:AT:VWGH:2021:RA2021210020.L01`: »neben der bereits erfolgten verwaltungsbehördlichen Bestrafung nach § 23 Abs. 1 IntG 2017«;
  `ECLI:AT:VWGH:2024:RA2021210163.L04`: »neben der möglichen verwaltungsbehördlichen Bestrafung nach § 23 Abs. 1 IntG«. Das betrifft das Fremdenpolizeirecht (nicht modelliert).

## Befunde

* **Dauerdelikt:** Die Verfolgungsverjährung des § 23 Abs 1 beginnt erst mit der Nachholung des Nachweises, nicht mit dem Fristende
  (`dauerdelikt_beispiel`, `dauerdelikt_grenze_beidseitig`); solange der Nachweis fehlt, gibt es im Modell keine abgeschlossene Tat und daher
  keinen Verjährungsbeginn (`ohne_nachweis_tat_nicht_beendet`, ausgewiesen). Gerechnet vom Fristende wäre dieselbe Strafe verfolgungsverjährt
  (`vom_fristende_verjaehrt`).
* **Die Pflicht erlischt nicht mit der Frist:** Nach dem Fristende ändert allein Zeitablauf nichts am Verzug (`verzug_zeitlos_nach_ablauf`, ausgewiesen).
* **Strafrahmen (Tabelle, ausgewiesen):** Die Obergrenze des Abs 1 (500 Euro) ist die Untergrenze des Abs 2, die des Abs 3 (1 000 Euro) die des Abs 4;
  Abs 4 hat die höchste Geldstrafe (5 000 Euro) und Abs 2 die längste Ersatzfreiheitsstrafe (sechs Wochen) (`strafrahmen_ordnung`, `strafrahmen_grenzen`).
* **Tatbestand, nicht Strafbarkeit:** `tatbestandsmaessigAbs1` verlangt Verzug und die Zurechenbarkeit (Wertung); Verschulden (§ 5 VStG) und
  Strafbarkeitsverjährung prüft es nicht. Ist sie offen und steht der Verzug fest, ist das Ergebnis offen (`tatbestand_beispiele`); ein
  feststehendes „kein Verzug“ schlägt eine offene Zurechenbarkeit (`kein_verzug_kein_tatbestand`).
* **Anrechnung nach § 9 Abs 3:** § 23 Abs 1 nennt „zwei Jahre nach Erteilung“ und die Verlängerung nach § 9 Abs 2 oder Abs 2a, nicht die
  Anrechnung. Hängt das Ergebnis davon ab, ob der Tatbestand schon am verkürzten Ende einsetzt, ist es `offen` (`anrechnung_offen`).

## Spannungen

### Fristende nach dem Wortlaut gegen Beginn der Verjährung nach der Rechtsprechung
**Art:** Höchstgericht

**Wortlaut:** § 23 Abs 1 IntG „den Nachweis zwei Jahre nach Erteilung des Aufenthaltstitels […] nicht erbringt“ (`NOR40223173`)

**Rechtsprechung:** VwGH Ro 2019/22/0002, 14. 11. 2019, `ECLI:AT:VWGH:2019:RO2019220002.J02`: »Die gegenständliche Unterlassung begründet vielmehr ein Dauerdelikt, bei dem die Frist für die Verfolgungsverjährung nicht bereits mit dem Ablauf der vom Gesetz zugestandenen Frist zu laufen beginnt, sondern erst mit der Nachholung der gebotenen Maßnahme«

**Modell:** Das Modell folgt der Rechtsprechung (`tatAbs1`); `vom_fristende_verjaehrt` zeigt an einem Beispiel, dass die Rechnung vom Fristende ein anderes Ergebnis hätte.

## Nicht modelliert

* Die Tatbestände der Abs 2 bis 4 (Prüfungsbetrug, Hilfsmittel, unrichtige Nachweise): nur ihr Strafrahmen; ob Vorsatz oder Fahrlässigkeit vorliegt
  (§ 5 VStG), Strafbemessung (§ 19 VStG), die Mindestgeldstrafe nach dem VStG und die Höhe der Ersatzfreiheitsstrafe im Einzelfall (§ 16 VStG).
* Die Zuständigkeit (Abs 5), die Strafbarkeitsverjährung (nach drei Jahren, `VStG.Verjaehrung`), Unterbrechungen durch Verfolgungshandlungen
  im Einzelnen und die Frage, wie ein Dauerdelikt nach der Nachholung rechtlich endet (Eingabe: Tag der Nachholung).
* Fremdenpolizeiliche Folgen (Rückkehrentscheidung, § 52 Abs 4 Z 5 FPG) und die Folgen für Aufenthaltstitel (NAG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 Integrationsgesetz, VwGH Ro 2019/22/0002, Ra 2023/01/0120 | `kein_verzug_kein_tatbestand`, `anrechnung_offen`, `verjaehrung_beginnt_mit_nachholung`, `dauerdelikt_beispiel`, `vom_fristende_verjaehrt`

namespace AustrianLawLean.IntG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht ofBool)
open AustrianLawLean.IntG.Vereinbarung
open AustrianLawLean.VStG.Verjaehrung
open AustrianLawLean.AVG.Fristen (tagNr)

/-! ## Strafrahmen (§ 23 Abs 1 bis 4) -/

/-- Ein Strafrahmen: Geldstrafe von … bis … Cent, im Fall der Uneinbringlichkeit Freiheitsstrafe bis zu … Wochen. -/
structure Strafrahmen where
  /-- Untergrenze der Geldstrafe in Cent (0, wo der Wortlaut nur „bis zu“ nennt). -/
  vonCent : Nat
  /-- Obergrenze der Geldstrafe in Cent. -/
  bisCent : Nat
  /-- Obergrenze der Ersatzfreiheitsstrafe in Wochen. -/
  ersatzWochen : Nat
  deriving DecidableEq, Repr

/-- § 23 Abs 1: Nachweis des Moduls 1 nicht erbracht: Geldstrafe bis 500 Euro, Freiheitsstrafe bis zwei Wochen. -/
def abs1 : Strafrahmen := ⟨0, 50000, 2⟩

/-- § 23 Abs 2: Prüfung durch eine andere Person ablegen lassen oder für eine andere ablegen: 500 bis 2 500 Euro, bis sechs Wochen. -/
def abs2 : Strafrahmen := ⟨50000, 250000, 6⟩

/-- § 23 Abs 3: unerlaubte Hilfsmittel bei der Prüfung: bis 1 000 Euro, bis zwei Wochen. -/
def abs3 : Strafrahmen := ⟨0, 100000, 2⟩

/-- § 23 Abs 4: Ausstellen unrichtiger Nachweise: 1 000 bis 5 000 Euro, bis drei Wochen. -/
def abs4 : Strafrahmen := ⟨100000, 500000, 3⟩

/-- Liegt die Geldstrafe `betrag` (Cent) im Rahmen? -/
def Strafrahmen.geldstrafeZulaessig (r : Strafrahmen) (betrag : Nat) : Bool := decide (r.vonCent ≤ betrag ∧ betrag ≤ r.bisCent)

/-- **Ordnung der Strafrahmen (ausgewiesen, Tabelle):** Die Obergrenze des Abs 1 ist die Untergrenze des Abs 2, die Obergrenze des Abs 3 die Untergrenze des Abs 4; Abs 4 hat die höchste Geldstrafe, Abs 2 die längste
    Ersatzfreiheitsstrafe; jede Untergrenze liegt nicht über der Obergrenze. -/
theorem strafrahmen_ordnung :
    abs1.bisCent = abs2.vonCent ∧ abs3.bisCent = abs4.vonCent ∧
    abs1.bisCent ≤ abs4.bisCent ∧ abs2.bisCent ≤ abs4.bisCent ∧ abs3.bisCent ≤ abs4.bisCent ∧
    abs1.ersatzWochen ≤ abs2.ersatzWochen ∧ abs3.ersatzWochen ≤ abs2.ersatzWochen ∧ abs4.ersatzWochen ≤ abs2.ersatzWochen ∧
    abs1.vonCent ≤ abs1.bisCent ∧ abs2.vonCent ≤ abs2.bisCent ∧ abs3.vonCent ≤ abs3.bisCent ∧ abs4.vonCent ≤ abs4.bisCent := by
  decide

/-- **Grenzen der Rahmen beidseitig (ausgewiesen):** 500 Euro (50 000 Cent) sind im Rahmen des Abs 1 noch zulässig, 50 001 Cent nicht; im Rahmen des Abs 2
    sind 49 999 Cent noch nicht, 50 000 Cent zulässig, 250 000 zulässig, 250 001 nicht; Abs 3: 100 000 zulässig, 100 001 nicht; Abs 4: 99 999 nicht,
    100 000 zulässig, 500 000 zulässig, 500 001 nicht. -/
theorem strafrahmen_grenzen :
    abs1.geldstrafeZulaessig 50000 = true ∧ abs1.geldstrafeZulaessig 50001 = false ∧
    abs2.geldstrafeZulaessig 49999 = false ∧ abs2.geldstrafeZulaessig 50000 = true ∧
    abs2.geldstrafeZulaessig 250000 = true ∧ abs2.geldstrafeZulaessig 250001 = false ∧
    abs3.geldstrafeZulaessig 100000 = true ∧ abs3.geldstrafeZulaessig 100001 = false ∧
    abs4.geldstrafeZulaessig 99999 = false ∧ abs4.geldstrafeZulaessig 100000 = true ∧
    abs4.geldstrafeZulaessig 500000 = true ∧ abs4.geldstrafeZulaessig 500001 = false := by
  decide

/-! ## Tatbestand des Abs 1 -/

/-- § 23 Abs 1: Ist der Tatbestand des Abs 1 am `stichtag` erfüllt? Die Person muss mit dem Modul 1 säumig sein (`Modul1Fall.verzug`: Pflicht,
    Frist abgelaufen, nicht ausgenommen, Modul nicht erfüllt) und der Nachweis muss „aus Gründen, die ausschließlich ihm zuzurechnen sind“, fehlen
    (Wertung `zurechenbar` des Aufrufers). Ein feststehendes „nein“ schlägt Offenes. Weil § 23 die Anrechnung nach § 9 Abs 3 nicht nennt, ist das
    Ergebnis `offen`, wenn der Verzug mit und ohne Anrechnung verschieden ausgeht. Verschulden und Verjährung sind nicht geprüft. -/
def tatbestandsmaessigAbs1 (f : Modul1Fall) (stichtag : Datum) (zurechenbar : Wertung) : Wertung :=
  und (if f.verzug stichtag = { f with angerechnet := 0 }.verzug stichtag then f.verzug stichtag else .offen) zurechenbar

/-- **Satz (kein Verzug, kein Tatbestand):** Steht mit und ohne Anrechnung fest, dass die Person nicht säumig ist, ist Abs 1 nicht erfüllt, auch wenn
    die Zurechenbarkeit offen ist. -/
theorem kein_verzug_kein_tatbestand (f : Modul1Fall) (st : Datum) (z : Wertung) (h : f.verzug st = .nein)
    (h0 : { f with angerechnet := 0 }.verzug st = .nein) : tatbestandsmaessigAbs1 f st z = .nein := by
  simp [tatbestandsmaessigAbs1, h, h0, und]

/-- **Satz (Verzug allein genügt nicht):** Beim Muster-Fall (säumig am 3. 3. 2026) folgt das Ergebnis der Zurechenbarkeit; am 2. 3. 2026 ist schon der
    Verzug offen. -/
theorem tatbestand_beispiele :
    tatbestandsmaessigAbs1 fallMuster ⟨2026, 3, 3⟩ .ja = .ja ∧ tatbestandsmaessigAbs1 fallMuster ⟨2026, 3, 3⟩ .nein = .nein ∧
    tatbestandsmaessigAbs1 fallMuster ⟨2026, 3, 3⟩ .offen = .offen ∧ tatbestandsmaessigAbs1 fallMuster ⟨2026, 3, 2⟩ .ja = .offen ∧
    tatbestandsmaessigAbs1 fallMuster ⟨2026, 3, 1⟩ .ja = .nein := by
  decide +kernel

/-- **Anrechnung nach § 9 Abs 3 offen:** Mit zwölf angerechneten Monaten endet die Frist des Musters schon am 1. 3. 2025; nach § 9 ist die Person am
    1. 9. 2025 säumig, „zwei Jahre nach Erteilung“ sind noch nicht um. -/
theorem anrechnung_offen :
    { fallMuster with angerechnet := 12 }.verzug ⟨2025, 9, 1⟩ = .ja ∧ fallMuster.verzug ⟨2025, 9, 1⟩ = .nein ∧
    tatbestandsmaessigAbs1 { fallMuster with angerechnet := 12 } ⟨2025, 9, 1⟩ .ja = .offen := by
  decide +kernel

/-- **Satz (Pflicht erlischt nicht mit der Frist, VwGH Ro 2019/22/0002 `…J02`; ausgewiesen):** Nach dem Fristende ändert allein Zeitablauf nichts am Verzug:
    steht für beide Stichtage fest, dass die Frist abgelaufen ist, ist der Verzug derselbe. -/
theorem verzug_zeitlos_nach_ablauf (f : Modul1Fall) (s1 s2 : Datum) (h1 : f.fristWeg s1 = .ja)
    (h2 : f.fristWeg s2 = .ja) : f.verzug s1 = f.verzug s2 := by
  simp [Modul1Fall.verzug, h1, h2]

/-! ## Dauerdelikt und Verjährung -/

/-- § 23 Abs 1 mit § 31 Abs 1 VStG: Die Tat im Sinn der Verjährung. Mit der Nachholung des Nachweises am Tag `d` ist sie abgeschlossen, und erst von da an läuft
    die Verfolgungsverjährung (VwGH Ro 2019/22/0002 `…J02`, Ra 2023/01/0120 `…L01`); solange der Nachweis fehlt (`none`), gibt es keine abgeschlossene Tat
    (Dauerdelikt). -/
def tatAbs1 (nachweisAm : Option Datum) : Option Tat :=
  match nachweisAm with
  | some d => some { abgeschlossen := d }
  | none => none

/-- **Satz (Beginn der Verjährung mit der Nachholung; ausgewiesen):** Beginnt die Verjährung, dann am Tag der Nachholung des Nachweises (entfaltet `tatAbs1`;
    der Rechtssatz steht in `dauerdelikt_beispiel`, `vom_fristende_verjaehrt` und `dauerdelikt_grenze_beidseitig` an Zahlen). -/
theorem verjaehrung_beginnt_mit_nachholung (d : Datum) :
    (tatAbs1 (some d)).map Tat.beginn = some d := rfl

/-- **Satz (ohne Nachweis keine beendete Tat; ausgewiesen):** Solange der Nachweis nicht erbracht ist, gibt es keine abgeschlossene Tat; die Verjährung hat nicht zu laufen begonnen. -/
theorem ohne_nachweis_tat_nicht_beendet : tatAbs1 none = none := rfl

/-- Beispiel (Dauerdelikt): Titel erteilt am 1. 3. 2020, Fristende am 1. 3. 2022. Der Nachweis wird erst am 1. 6. 2025 erbracht, die Strafverfügung ergeht am
    1. 7. 2025, das Straferkenntnis am 1. 9. 2025. Die Verfolgungshandlung liegt binnen eines Jahres nach der Nachholung: nicht verjährt. -/
theorem dauerdelikt_beispiel :
    (tatAbs1 (some ⟨2025, 6, 1⟩)).map (fun t => pruefe none t 0 [tagNr 2025 7 1] (tagNr 2025 9 1)) = some .nichtVerjaehrt := by
  decide

/-- Gegenprobe: Rechnete man die Frist vom Fristende (1. 3. 2022) statt von der Nachholung, wäre dieselbe Strafverfügung am 1. 7. 2025 verfolgungsverjährt; das ist
    nicht die Rechtsprechung (Ro 2019/22/0002), zeigt aber den Unterschied. -/
theorem vom_fristende_verjaehrt :
    pruefe none { abgeschlossen := ⟨2022, 3, 1⟩ } 0 [tagNr 2025 7 1] (tagNr 2025 9 1) = .verfolgungsverjaehrt := by
  decide

/-- Grenze der Verfolgungsverjährung ab Nachholung: Nachweis am 1. 6. 2025; die Verfolgungshandlung am 1. 6. 2026 (ein Jahr danach) ist noch rechtzeitig, am 2. 6. 2026 nicht. -/
theorem dauerdelikt_grenze_beidseitig :
    (tatAbs1 (some ⟨2025, 6, 1⟩)).map (fun t => pruefe none t 0 [tagNr 2026 6 1] (tagNr 2026 7 1)) = some .nichtVerjaehrt ∧
    (tatAbs1 (some ⟨2025, 6, 1⟩)).map (fun t => pruefe none t 0 [tagNr 2026 6 2] (tagNr 2026 7 1)) = some .verfolgungsverjaehrt := by
  decide

end AustrianLawLean.IntG.Strafen
