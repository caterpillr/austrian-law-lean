import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenland: Burgenländisches Forstausführungsgesetz: Strafbestimmungen (§ 23)

Keine Rechtsauskunft. Siehe README.

-- Modultabelle: § 23 Burgenländisches Forstausführungsgesetz (Gesetzesnummer `10000196`) | `lagerung_obergrenze`, `gerichtlich_verdraengt`, `bgldforstausfg_vor_fassung_keine_antwort`

## Fassung und Geltungsbeginn

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `10000196`. § 23 (`LBG40027112`), seit 29. Oktober 2024 (Fassung LGBl. Nr. 68/2024,
laut RIS-Index). Die Fassung 2014 bis 28. Oktober 2024 hat dieselben Tatbestände und Beträge; die §§, auf die sie
verweist, lauteten damals zum Teil anders, darum gibt `einordnenAm` für Tage davor keine Antwort.

## Annahmen (Lesarten)

* Die Liste des Absatzes 1 lit a bis c ordnet jeden Tatbestand einer Gruppe zu, wie der Text es tut: lit a Z 1 bis 4, lit b Z 1 und 2, lit c Z 1 und 2.
* Der Schlussteil „sofern die Tat nicht den Tatbestand einer … strafbaren Handlung bildet“ ist eine Tatsache (Eingabe `gerichtlichStrafbar`).
  Ist sie gegeben, ist es keine Verwaltungsübertretung nach diesem Gesetz.
* Die Geldstrafe ist eine Obergrenze („bis zu“): `hoechstCent` ist der Strafrahmen, nicht die Strafe.
* Beträge in Cent: 4 360 Euro sind 436 000 Cent, 2 200 Euro sind 220 000 Cent, 220 Euro sind 22 000 Cent.

## Rechtsprechung

Nicht abgefragt.

## Befunde

* Wer eine Windschutzanlage entgegen § 11 auflässt (lit a Z 1), ist bis 4 360 Euro strafbar; wer die Fällung zu spät anmeldet (lit c Z 1), nur bis 220 Euro (`auflassung_obergrenze`, `anmeldung_obergrenze`).
* Ist die Tat gerichtlich strafbar, ist sie keine Verwaltungsübertretung dieses Gesetzes (`gerichtlich_verdraengt`).

## Nicht modelliert

* Die Strafbemessung im Einzelfall (§§ 19 ff VStG): nicht Teil dieses Gesetzes; Obergrenze nur als Rahmen.
* Die Fassungen vor dem 1. Jänner 2014: nicht gelesen.
* § 11 (Voraussetzungen der Auflassung, darunter die Rodungsbewilligung): nur der Straftatbestand ist abgebildet.
* § 23 Abs 1 lit a Z 3: wer nach § 15 zu helfen hat und wer davon ausgenommen ist (§ 15 Abs 2). Die Eingabe `waldbrandHilfe` setzt
  voraus, dass die Pflicht für diese Person besteht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldForstAusfG.Strafe

/-- Geltungsbeginn der Fassung, die dieses Modul abbildet. -/
def fassungAb : AustrianLawLean.Grundlagen.Datum := ⟨2024, 10, 29⟩

/-- Tatbestände des § 23 Abs 1: je eine Nummer der lit a bis c. -/
inductive Tatbestand where
  /-- lit a Z 1: entgegen § 11 eine Windschutzanlage auflassen. -/
  | auflassung
  /-- lit a Z 2: die Meldung von Waldbränden oder deren Weitergabe nicht durchführen (§ 13). -/
  | waldbrandMeldung
  /-- lit a Z 3: bei Waldbränden nicht Hilfe leisten oder Hilfsmittel nicht beistellen (§ 15). -/
  | waldbrandHilfe
  /-- lit a Z 4: Holz oder andere Gegenstände entgegen § 19 im Hochwasserabflussbereich lagern. -/
  | lagerung
  /-- lit b Z 1: Nutzungen in Windschutzanlagen entgegen § 9 vornehmen. -/
  | nutzung
  /-- lit b Z 2: die Wiederbewaldung entgegen § 10 nicht oder nicht rechtzeitig vornehmen. -/
  | wiederbewaldung
  /-- lit c Z 1: den geplanten Beginn der Fällung in Windschutzanlagen nicht rechtzeitig anmelden (§ 9 Abs 5). -/
  | anmeldung
  /-- lit c Z 2: bei Fällungen die nötigen Vorkehrungen nach § 19 nicht treffen. -/
  | vorkehrung
  deriving DecidableEq, Repr

/-- Die Gruppen des Absatzes 1: lit a, lit b, lit c. -/
inductive Gruppe where
  | a
  | b
  | c
  deriving DecidableEq, Repr

/-- Zuordnung der Tatbestände zu den Buchstaben des § 23 Abs 1.
    @key p23/abs1/lita
    @key p23/abs1/litb
    @key p23/abs1/litc -/
def gruppe : Tatbestand → Gruppe
  | .auflassung => .a
  | .waldbrandMeldung => .a
  | .waldbrandHilfe => .a
  | .lagerung => .a
  | .nutzung => .b
  | .wiederbewaldung => .b
  | .anmeldung => .c
  | .vorkehrung => .c

/-- Obergrenze der Geldstrafe in Cent nach § 23 Abs 2: lit a 4 360 Euro, lit b 2 200 Euro, lit c 220 Euro.
    @key p23/abs2 -/
def hoechstCent : Gruppe → Nat
  | .a => 436000
  | .b => 220000
  | .c => 22000

/-- Einordnung einer Tat: eine Verwaltungsübertretung mit Strafrahmen, oder gerichtlich strafbar (dann keine nach diesem Gesetz). -/
inductive Einordnung where
  | verwaltungsuebertretung (hoechstCent : Nat)
  | gerichtlichStrafbar
  deriving DecidableEq, Repr

/-- § 23 Abs 1 mit Schlussteil: „sofern die Tat nicht den Tatbestand einer … strafbaren Handlung bildet“.
    @key p23/abs1 -/
def einordnen (t : Tatbestand) (gerichtlichStrafbar : Bool) : Einordnung :=
  if gerichtlichStrafbar then .gerichtlichStrafbar else .verwaltungsuebertretung (hoechstCent (gruppe t))

/-- Dieselbe Einordnung am Tag `d`; vor dem Geltungsbeginn der Beträge gibt es keine Antwort (`none`). -/
def einordnenAm (stichtag : AustrianLawLean.Grundlagen.Datum) (t : Tatbestand) (gerichtlichStrafbar : Bool) : Option Einordnung :=
  if AustrianLawLean.Grundlagen.Datum.le fassungAb stichtag then some (einordnen t gerichtlichStrafbar) else none

/-! ## Sätze und Beispiele -/

/-- Tabelle: die drei Obergrenzen in Cent. -/
theorem bgldforstausfg_obergrenzen : hoechstCent .a = 436000 ∧ hoechstCent .b = 220000 ∧ hoechstCent .c = 22000 := by decide

/-- Beispiel: das Auflassen einer Windschutzanlage entgegen § 11 (lit a Z 1) hat den Strafrahmen 4 360 Euro. -/
theorem auflassung_obergrenze :
    einordnen .auflassung false = .verwaltungsuebertretung 436000 := by decide

/-- Beispiel: das Lagern von Holz im Hochwasserabflussbereich (lit a Z 4) hat den Strafrahmen 4 360 Euro. -/
theorem lagerung_obergrenze :
    einordnen .lagerung false = .verwaltungsuebertretung 436000 := by decide

/-- Beispiel: eine zu späte Anmeldung (lit c Z 1) hat nur den Strafrahmen 220 Euro. -/
theorem anmeldung_obergrenze :
    einordnen .anmeldung false = .verwaltungsuebertretung 22000 := by decide

/-- Beispiel: gerichtlich strafbar, dann keine Verwaltungsübertretung nach diesem Gesetz. -/
theorem gerichtlich_verdraengt :
    einordnen .waldbrandHilfe true = .gerichtlichStrafbar := by decide

/-- Vor dem Geltungsbeginn der Beträge gibt es keine Antwort. -/
theorem bgldforstausfg_vor_fassung_keine_antwort :
    einordnenAm ⟨2024, 10, 28⟩ .auflassung false = none := by decide

end AustrianLawLean.BgldForstAusfG.Strafe
