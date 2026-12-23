import AustrianLawLean.Grundlagen.Wertung

/-!
# Grunderwerbsteuer: Verwertungsbefugnis (GrEStG § 1 Abs 2)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 1 (`NOR40269926`).
Der Wortlaut des Abs 2 ist in den Fassungen ab 1. Jänner 2002 (`NOR12049297`, `NOR40173902`, `NOR40205216`) gleich; frühere Fassungen sind nicht
gelesen. Die Funktion hat deshalb keinen Stichtag.

Zitate:
* **§ 1 Abs 2 GrEStG:** „Der Grunderwerbsteuer unterliegen auch Rechtsvorgänge, die es ohne Begründung eines Anspruches auf Übereignung einem
  anderen rechtlich oder wirtschaftlich ermöglichen, ein inländisches Grundstück auf eigene Rechnung zu verwerten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: die VwGH-Rechtssätze zu „GrEStG 1987 §1 Abs2“ (46 Treffer, alle geholt und gelesen).
* VwGH 30. 6. 2005, 2004/16/0250 (ECLI:AT:VWGH:2005:2004160250.X01 bis X03): Abs 2 ist ein selbständiger, subsidiärer Ersatztatbestand. Eine
  Nutzung allein (Pacht, Fruchtgenuss) genügt nicht; es müssen besondere Umstände hinzukommen.
* VwGH 2006/16/0004 (ECLI:AT:VWGH:2006:2006160004.X03): »Die Nutzungsmöglichkeit des Grundstückes - z.B. in Form einer Pacht oder eines
  Fruchtgenussrechtes oder ähnlicher Rechte - reicht allein nicht aus, um von einer Verschaffung der wirtschaftlichen Verfügungsmacht sprechen zu
  können.«
* VwGH 2007/16/0048 (ECLI:AT:VWGH:2007:2007160048.X02): Die bloße Möglichkeit der Verwertung genügt, ein Verkauf oder ein Mehrerlös ist nicht
  erforderlich. Die Funktion hat keinen Parameter für einen tatsächlichen Verkauf.
* VwGH 99/16/0043 (ECLI:AT:VWGH:1999:1999160043.X01 und X02): Zu entscheiden, an wen verkauft wird, ist ein wesentliches Recht; die bloße
  Beteiligung am Erlös ohne Einfluss genügt nicht.
* VwGH 20. 2. 2003, 2001/16/0519 (ECLI:AT:VWGH:2003:2001160519.X01): Der Kauf des Treuhänders ist nach Abs 1 Z 1 steuerbar; erhält der Treugeber
  dadurch die wirtschaftliche Verfügungsmacht, ist das ein weiterer steuerbarer Vorgang nach Abs 2 (`treuhandkauf_zwei_vorgaenge`).

## Befunde

* **Subsidiär (`anspruch_auf_uebereignung_schliesst_aus`):** Wer einen Anspruch auf Übereignung begründet, fällt unter Abs 1, nie unter Abs 2.
* **Nutzung allein genügt nicht (`nutzung_allein_genuegt_nicht`):** Bei bloßer Nutzung kommt es auf die besonderen Umstände an.
* **Treuhand, zwei Vorgänge (`treuhandkauf_zwei_vorgaenge`).**

**Annahmen:** Ob der Vorgang rechtlich oder wirtschaftlich die Verwertung auf eigene Rechnung ermöglicht und ob besondere Umstände vorliegen, sind
Wertungen (etwa Verwertungsbefugnis, Einfluss auf den Käufer).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026: siehe Paketbericht `reviews/2026-12-23-grestg-paket-2.md`.

## Nicht modelliert

* Die Gegenleistung und die Bemessung (§§ 4, 5; VwGH 97/16/0329 X05 zum Mindestverkaufspreis), die Steuerschuld (§ 8).
* Die Anrechnung beim Zusammentreffen mit anderen Vorgängen: `GrEStG/Mehrfacherwerb` (Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 2 GrEStG (Verwertungsbefugnis), VwGH 2004/16/0250, 2001/16/0519 | `anspruch_auf_uebereignung_schliesst_aus`, `nutzung_allein_genuegt_nicht`, `treuhandkauf_zwei_vorgaenge`

namespace AustrianLawLean.GrEStG.Verwertungsbefugnis

open AustrianLawLean.Grundlagen.Wertung

/-- Die Stellung, die ein Rechtsvorgang dem anderen verschafft. -/
structure Lage where
  /-- Begründet der Vorgang einen Anspruch auf Übereignung? (Dann gilt Abs 1.) -/
  anspruchAufUebereignung : Bool
  /-- Bezieht sich der Vorgang auf ein inländisches Grundstück? -/
  inland : Bool
  /-- Ermöglicht er rechtlich die Verwertung auf eigene Rechnung? -/
  rechtlich : Wertung
  /-- Ermöglicht er wirtschaftlich die Verwertung auf eigene Rechnung? -/
  wirtschaftlich : Wertung
  /-- Ist die Stellung eine bloße Nutzung (Pacht, Fruchtgenuss oder ähnlich)? -/
  nurNutzung : Bool
  /-- Kommen bei bloßer Nutzung besondere Umstände hinzu, die eine wirtschaftliche Verwertung auf eigene Rechnung ermöglichen? -/
  besondereUmstaende : Wertung
  deriving DecidableEq, Repr

/-- § 1 Abs 2: Besteuert wird der Vorgang ohne Anspruch auf Übereignung, der die Verwertung eines inländischen Grundstückes auf eigene Rechnung
    ermöglicht; bei bloßer Nutzung nur mit besonderen Umständen.
    @key 10004531/p1/abs2/satz1 -/
def verwertungsTatbestand (l : Lage) : Wertung :=
  if l.anspruchAufUebereignung || !l.inland then .nein
  else
    let moeglich := Wertung.oder l.rechtlich l.wirtschaftlich
    if l.nurNutzung then Wertung.und l.besondereUmstaende moeglich else moeglich

/-! @nicht-modelliert 10004531/p1/abs2/satz2: Aufhebungsvermerk zu Abs 2a; die Übergangsregel dazu in GrEStG/Mehrfacherwerb. -/

/-- Befund: Wer einen Anspruch auf Übereignung begründet, fällt nie unter Abs 2. -/
theorem anspruch_auf_uebereignung_schliesst_aus (l : Lage) (h : l.anspruchAufUebereignung = true) :
    verwertungsTatbestand l = .nein := by
  simp [verwertungsTatbestand, h]

/-- Befund: Bei bloßer Nutzung ohne besondere Umstände ist der Tatbestand nicht erfüllt, egal was die Nutzung wirtschaftlich erlaubt. -/
theorem nutzung_allein_genuegt_nicht (l : Lage) (h : l.nurNutzung = true) (hu : l.besondereUmstaende = .nein) :
    verwertungsTatbestand l = .nein := by
  unfold verwertungsTatbestand
  split
  · rfl
  · simp [hu, Wertung.und]

/-- Befund (VwGH 2001/16/0519): Der Kauf des Treuhänders begründet einen Anspruch auf Übereignung (Abs 1); der Treugeber, der dadurch die
    wirtschaftliche Verfügungsmacht erhält, verwirklicht daneben Abs 2 (ohne eigenen Anspruch auf Übereignung). -/
theorem treuhandkauf_zwei_vorgaenge :
    verwertungsTatbestand ⟨true, true, .ja, .ja, false, .nein⟩ = .nein ∧
    verwertungsTatbestand ⟨false, true, .nein, .ja, false, .nein⟩ = .ja := by
  decide

/-- Nicht-Leerheit: rechtlich oder wirtschaftlich genügt; im Ausland nichts; Nutzung mit besonderen Umständen; offen bleibt offen. -/
theorem grestg_verwertung_beispiele :
    verwertungsTatbestand ⟨false, true, .ja, .nein, false, .nein⟩ = .ja ∧
    verwertungsTatbestand ⟨false, true, .nein, .ja, false, .nein⟩ = .ja ∧
    verwertungsTatbestand ⟨false, true, .nein, .nein, false, .ja⟩ = .nein ∧
    verwertungsTatbestand ⟨false, false, .ja, .ja, false, .ja⟩ = .nein ∧
    verwertungsTatbestand ⟨false, true, .nein, .ja, true, .ja⟩ = .ja ∧
    verwertungsTatbestand ⟨false, true, .nein, .ja, true, .offen⟩ = .offen ∧
    verwertungsTatbestand ⟨false, true, .offen, .nein, false, .nein⟩ = .offen := by
  decide

end AustrianLawLean.GrEStG.Verwertungsbefugnis
