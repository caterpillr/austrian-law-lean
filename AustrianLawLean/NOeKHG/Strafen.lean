import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Katastrophenhilfegesetz 2016: Verwaltungsübertretungen und Strafrahmen (§ 22)

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20001126). § 22 Dokumentnummer
`LNO40020754`; seit dem 2. September 2016 (siehe `NOeKHG.Entschaedigung`). Das Modul bildet die beiden Tatbestände des § 22 Abs 1 ab und
den Höchstbetrag des Abs 2.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 22 Abs 1** (`LNO40020754`): „Eine Verwaltungsübertretung begeht, wer 1. als Betreiberin oder Betreiber seiner Verpflichtung gemäß § 8 Abs. 4
  und 9 oder § 9 Abs. 2 nicht nachkommt, 2. den Bestimmungen der § 10 Abs. 2 oder 3, § 14, § 15 Abs. 1, § 16 Abs. 1 oder Abs. 2 oder § 17
  Abs. 1 oder 2 zuwiderhandelt.“
* **§ 22 Abs 2** (`LNO40020754`): „Verwaltungsübertretungen gemäß Abs. 1 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu“ € 3.600 (Cent-Schreibweise `3.600,--` im Wortlaut), ‚zugleich für den Fall der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu einer Woche‘ (Zitat gekürzt).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 29. Dezember 2026 beim RIS nach ‚NÖ Katastrophenhilfegesetz 2016‘ (Rechtssätze und Entscheidungstexte bei VwGH,
Landesverwaltungsgerichten, VfGH und Justiz) ohne Treffer. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Der Betreiber ist Tatbestandsmerkmal (`strafbar`, Z 1)**: Nach Z 1 begeht die Übertretung nur, wer als Betreiber seiner Verpflichtung nicht
  nachkommt. Ist die Person kein Betreiber, ist das Ergebnis `nein`; das gilt auch dann, wenn die Verpflichtung der Sache nach nicht erfüllt ist.
* **Verschulden nach VStG § 5 (`strafbar`)**: Das Gesetz nennt kein Verschulden. Das Modell wendet VStG § 5 Abs 1 an (Fahrlässigkeit genügt, sofern
  das Gesetz nichts anderes sagt); die Frage, ob Verschulden vorliegt, ist eine Wertung (Eingabe). Das Modell prüft die Schuldausschließungsgründe
  des VStG nicht.
* **Der Höchstbetrag ist für beide Tatbestände gleich (`hoechstbetrag`)**: „bis zu 3.600 Euro“ nennt eine Obergrenze, keinen Mindestbetrag. Die
  Ersatzfreiheitsstrafe bis zu einer Woche gilt nur für den Fall der Uneinbringlichkeit; sie wird nicht gerechnet.
* **Vor dem Inkrafttreten gibt es keine Antwort (`hoechstbetrag`, `strafbar`)**: Für Taten vor dem 2. September 2016 gilt das frühere Gesetz
  (LGBl. 4450), das hier nicht modelliert ist. Das Modell antwortet `offen` bzw. `none`.

## Geltungsbeginn

Die Tatbestände und der Höchstbetrag gelten seit dem 2. September 2016 (`inkrafttreten`). Die RIS-Liste führt für § 22 keine frühere Fassung.

## Nicht modelliert

* § 22 Abs 1 Z 2 zählt die Pflichten einzeln auf (§ 10 Abs 2 und 3, § 14, § 15 Abs 1, § 16 Abs 1 und 2, § 17 Abs 1 und 2). Das Modell
  fasst sie zu einem Tatbestand zusammen, weil alle denselben Höchstbetrag haben und dieselbe Frage (Verschulden) stellen. Ob im Einzelfall
  eine dieser Pflichten besteht, ist nicht Teil des Moduls.
* Die Ersatzfreiheitsstrafe (bis zu einer Woche) und die Strafbemessung innerhalb des Rahmens.
* § 22 Abs 1 Z 2 verweist auf § 10 Abs 2 und 3 (Duldung von Signalanlagen, Befolgen der Anweisungen bei Warnung): die Pflichten selbst stehen in keinem Modul.
* Die Zuständigkeit der Bezirksverwaltungsbehörde und das Verwaltungsstrafverfahren (VStG): nur als Zitat.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 22 NÖ Katastrophenhilfegesetz 2016 | `strafbar`, `hoechstbetrag`

namespace AustrianLawLean.NOeKHG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die beiden Tatbestände des § 22 Abs 1: Z 1 (Betreiber nach § 8 Abs 4 und 9 oder § 9 Abs 2 erfüllt die Pflicht nicht) und Z 2 (Zuwiderhandlung
    gegen die Pflichten nach § 10 Abs 2 und 3, § 14, § 15 Abs 1, § 16 Abs 1 und 2, § 17 Abs 1 und 2). -/
inductive Tatbestand where
  /-- § 22 Abs 1 Z 1: als Betreiber seiner Verpflichtung nicht nachkommen. -/
  | betreiberPflicht
  /-- § 22 Abs 1 Z 2: einer der genannten Pflichten zuwiderhandeln. -/
  | zuwiderhandlung

/-- Inkrafttreten am 2. September 2016 (Fassung laut RIS, siehe Kopf von `NOeKHG.Entschaedigung`). -/
def inkrafttreten : Datum := ⟨2016, 9, 2⟩

/-- Strafbarkeit nach § 22 Abs 1. `tatTag` (Eingabe): der Tag der Tat. Vor dem 2. September 2016 gilt das frühere Gesetz: `offen`.
    `betreiber` und `begangen` sind Tatsachen (Eingaben), `verschulden` ist die Verschuldensfrage nach VStG § 5 Abs 1 (Wertung, Eingabe).
    Nicht begangen oder (bei Z 1) kein Betreiber: `nein`.
    @key 20001126/p22/abs1 -/
def strafbar (tatTag : Datum) (t : Tatbestand) (betreiber begangen : Bool) (verschulden : Wertung) : Wertung :=
  if Datum.lt tatTag inkrafttreten then .offen
  else match t with
    | .betreiberPflicht => if betreiber && begangen then verschulden else .nein
    | .zuwiderhandlung => if begangen then verschulden else .nein

/-- Höchstbetrag der Geldstrafe in Euro (§ 22 Abs 2): 3.600. Vor dem 2. September 2016 `none` (frühere Rechtslage, nicht modelliert).
    @key 20001126/p22/abs2 -/
def hoechstbetrag (tatTag : Datum) : Option Nat :=
  if Datum.lt tatTag inkrafttreten then none else some 3600

/-- Grenze des Inkrafttretens: am 1. September 2016 noch `offen`, am 2. September 2016 gilt der Höchstbetrag. -/
theorem inkrafttreten_grenze :
    hoechstbetrag ⟨2016, 9, 1⟩ = none ∧ hoechstbetrag ⟨2016, 9, 2⟩ = some 3600 := by
  decide

/-- Der Betreiber ist Tatbestandsmerkmal der Z 1: ohne Betreiber `nein`, mit Betreiber und Verschulden `ja`, mit Betreiber und offenem Verschulden
    `offen`. Eine Zuwiderhandlung nach Z 2 braucht keine Betreibereigenschaft. -/
theorem strafbar_betreiber :
    strafbar ⟨2020, 1, 1⟩ .betreiberPflicht false true .ja = .nein ∧
    strafbar ⟨2020, 1, 1⟩ .betreiberPflicht true true .ja = .ja ∧
    strafbar ⟨2020, 1, 1⟩ .betreiberPflicht true true .offen = .offen ∧
    strafbar ⟨2020, 1, 1⟩ .zuwiderhandlung true false .ja = .nein ∧
    strafbar ⟨2020, 1, 1⟩ .zuwiderhandlung false true .ja = .ja := by
  decide

/-- Nicht-Leerheit: Eine Zuwiderhandlung am 1. September 2016 (vor dem Inkrafttreten) ist `offen`; am 2. September 2016 ist sie mit Verschulden `ja`,
    ohne Verschulden `nein`. -/
example : strafbar ⟨2016, 9, 1⟩ .zuwiderhandlung true true .ja = .offen ∧
    strafbar ⟨2016, 9, 2⟩ .zuwiderhandlung true true .ja = .ja ∧
    strafbar ⟨2016, 9, 2⟩ .zuwiderhandlung true true .nein = .nein := by
  decide

end AustrianLawLean.NOeKHG.Strafen
