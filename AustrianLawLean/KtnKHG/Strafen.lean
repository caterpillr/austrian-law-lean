import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Katastrophenhilfegesetz (K-KHG): Höchstbetrag der Geldstrafe (§ 9 Abs 2, Anl. 1 Art II Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 10000076). Der Wortlaut von § 9 Abs 2 ab 1. 1. 2014
ist `LKT40009376`. Die früheren Fassungen von § 9 sind im RIS gelesen (abgefragt am 31. 12. 2026); Abs 2 nennt darin 2.180 Euro.

Zitate (wörtlich):
* **§ 9 Abs 2** (`LKT40009376`): „Verwaltungsübertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2.180 Euro zu bestrafen.“
* **Anl. 1 Art II Abs 2** (`LKT40001994`, Art II LGBl. Nr. 60/2000): „Bis zum 31. Dezember 2001 tritt im § 9 Abs. 2 an die Stelle des Betrages von 2.180 Euro der Betrag von S 30.000,-.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Maßgeblich ist der Tag der Tat (`stichtag`). Die Fassung ab 1. 1. 2014 ist gelesen. Die Anl. 1 Art II Abs 2 gilt vom Inkrafttreten des Gesetzes
LGBl. Nr. 60/2000 bis 31. 12. 2001. Die Fassung dieses Gesetzes vor dem Inkrafttreten ist nicht gelesen: Taten bis 31. 12. 2000 sind `offen`.
Ab 1. 1. 2002 gilt der Euro-Betrag: Das folgt aus der Übergangsbestimmung (Anl. 1 Art II Abs 2 gilt „bis zum 31. Dezember 2001“). Die früheren
Fassungen (27. 9. 1980 bis 25. 1. 2013, im RIS mit dem durch LGBl. Nr. 60/2000 geänderten Text, und 26. 1. bis 31. 12. 2013) nennen im
Abs 2 ebenfalls 2.180 Euro; über den Betrag vor 2001 sagt das nichts.

## Rechtsprechung

Am 31. Dezember 2026 im RIS nach den Normen ‚K-KHG‘ und ‚Kärntner Katastrophenhilfegesetz‘ bei OGH, VwGH, VfGH, BVwG und LVwG (die letzten beiden ab 2014) gesucht: kein Treffer.

## Befunde

* **Der Höchstbetrag hängt am Tattag (`hoechstbetrag`)**: Für Taten im Jahr 2001 S 30.000 (Anl. 1 Art II Abs 2), ab 2002 2.180 Euro; davor ist
  er hier nicht belegt. Einen Mindestbetrag nennt § 9 Abs 2 nicht.

## Nicht modelliert

* § 9 Abs 1 lit a bis f (die einzelnen Übertretungen, Vorsatz und grobe Fahrlässigkeit): Tatbestände, die die Behörde im Einzelfall prüft.
* Anl. 1 Art II Abs 3 LGBl. Nr. 60/2000 (Informationen für Bestandsbetriebe bis 1. 2. 2001): Frist, nicht im Modell.
* Das Verwaltungsstrafrecht des Bundes (VStG): Verfolgungsverjährung, Strafbemessung, Verschulden. Die allgemeinen Regeln gelten neben § 9.
* Zwangs- und Ersatzstrafen: nicht im Gesetz.
-/

-- Modultabelle: K-KHG § 9 Abs 2 (Höchstbetrag der Geldstrafe nach Tattag) | `hoechstbetrag`

namespace AustrianLawLean.KtnKHG.Strafen

open AustrianLawLean.Grundlagen

/-- Der Höchstbetrag einer Geldstrafe nach § 9 Abs 2: in Schilling (Anl. 1 Art II Abs 2), in Euro-Cent (2.180 Euro) oder `offen`, wenn die
maßgebliche Fassung hier nicht gelesen ist. -/
inductive Hoechstbetrag where
  | schilling (betrag : Nat)
  | euroCent (betrag : Nat)
  | offen
  deriving DecidableEq, Repr

/-- Der Höchstbetrag für eine Tat am Tag `stichtag`. Bis 31. 12. 2000 ist die Fassung nicht gelesen (`offen`).

@key 10000076/p9/abs2
@key 10000076/anl1/abs2
@nicht-modelliert 10000076/p9/abs1: Tatbestände, die die Behörde im Einzelfall prüft -/
def hoechstbetrag (stichtag : Datum) : Hoechstbetrag :=
  if Datum.le stichtag ⟨2000, 12, 31⟩ then .offen
  else if Datum.le stichtag ⟨2001, 12, 31⟩ then .schilling 30000
  else .euroCent 218000

-- Ausgewiesen: die Grenzen des Anl.-Textes und der geltenden Fassung.
example : hoechstbetrag ⟨2000, 12, 31⟩ = .offen := by decide

example : hoechstbetrag ⟨2001, 1, 1⟩ = .schilling 30000 := by decide

example : hoechstbetrag ⟨2001, 12, 31⟩ = .schilling 30000 := by decide

example : hoechstbetrag ⟨2002, 1, 1⟩ = .euroCent 218000 := by decide

example : hoechstbetrag ⟨2013, 12, 31⟩ = .euroCent 218000 := by decide

example : hoechstbetrag ⟨2014, 1, 1⟩ = .euroCent 218000 := by decide

end AustrianLawLean.KtnKHG.Strafen
