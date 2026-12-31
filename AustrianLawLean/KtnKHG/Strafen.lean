import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Katastrophenhilfegesetz (K-KHG): Höchstbetrag der Geldstrafe (§ 9 Abs 2, Anl. 1 Art II Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 10000076). Der Wortlaut von § 9 Abs 2 ab 1. 1. 2014
ist `LKT40009376`. Die früheren Fassungen von § 9 (Fassungen ab 1980 und vom 26. 1. 2013 bis 31. 12. 2013) sind hier nicht gelesen.

Zitate (wörtlich):
* **§ 9 Abs 2** (`LKT40009376`): „Verwaltungsübertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2.180 Euro zu bestrafen.“
* **Anl. 1 Art II Abs 2** (`LKT40001994`, Art II LGBl. Nr. 60/2000): „Bis zum 31. Dezember 2001 tritt im § 9 Abs. 2 an die Stelle des Betrages von 2.180 Euro der Betrag von S 30.000,-.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Maßgeblich ist der Tag der Tat (`stichtag`). Die Fassung ab 1. 1. 2014 ist gelesen. Die Anl. 1 Art II Abs 2 gilt vom Inkrafttreten des Gesetzes
LGBl. Nr. 60/2000 bis 31. 12. 2001. Die Fassung dieses Gesetzes vor dem Inkrafttreten ist nicht gelesen: Taten bis 31. 12. 2000 sind `offen`.
Zwischen 2002 und 2013 sind die Fassungen nicht gelesen: `offen`.

## Rechtsprechung

Keine Entscheidung zu § 9 im Modell; die Abfrage ist ausstehend (Prüfblatt Abschnitt 3).

## Befunde

* **„Bis zu“ ist eine Obergrenze, kein fester Betrag (`hoechstbetrag`)**: Das Gesetz nennt keinen Mindestbetrag; die Funktion sagt nur, wie hoch die Strafe
  höchstens sein darf.
* **Der Betrag hängt vom Tatzeitpunkt ab**: Im Jahr 2001 galten laut Anl. 1 Art II Abs 2 S 30.000 (Schilling), ab 2014 gilt der Text mit 2.180 Euro.
  Dazwischen ist nichts gelesen, deshalb `offen`.

## Nicht modelliert

* § 9 Abs 1 lit a bis f (die einzelnen Übertretungen, Vorsatz und grobe Fahrlässigkeit): Tatbestände, die die Behörde im Einzelfall prüft.
* Anl. 1 Art II Abs 3 LGBl. Nr. 60/2000 (Informationen für Bestandsbetriebe bis 1. 2. 2001): Frist, nicht im Modell.
* Das Verwaltungsstrafrecht des Bundes (VStG): Verfolgungsverjährung, Strafbemessung, Verschulden. Die allgemeinen Regeln gelten neben § 9.
* Zwangs- und Ersatzstrafen: nicht im Gesetz.
-/

namespace AustrianLawLean.KtnKHG.Strafen

open AustrianLawLean.Grundlagen

/-- Der Höchstbetrag einer Geldstrafe nach § 9 Abs 2: in Schilling (Anl. 1 Art II Abs 2), in Euro-Cent (2.180 Euro) oder `offen`, wenn die
maßgebliche Fassung hier nicht gelesen ist. -/
inductive Hoechstbetrag where
  | schilling (betrag : Nat)
  | euroCent (betrag : Nat)
  | offen
  deriving DecidableEq, Repr

/-- Der Höchstbetrag für eine Tat am Tag `stichtag`. Bis 31. 12. 2000 und 2002 bis 2013 ist die Fassung nicht gelesen (`offen`). -/
def hoechstbetrag (stichtag : Datum) : Hoechstbetrag :=
  if Datum.le stichtag ⟨2000, 12, 31⟩ then .offen
  else if Datum.le stichtag ⟨2001, 12, 31⟩ then .schilling 30000
  else if Datum.le stichtag ⟨2013, 12, 31⟩ then .offen
  else .euroCent 218000

-- Ausgewiesen: die Grenzen des Anl.-Textes und der geltenden Fassung.
example : hoechstbetrag ⟨2000, 12, 31⟩ = .offen := by decide

example : hoechstbetrag ⟨2001, 1, 1⟩ = .schilling 30000 := by decide

example : hoechstbetrag ⟨2001, 12, 31⟩ = .schilling 30000 := by decide

example : hoechstbetrag ⟨2002, 1, 1⟩ = .offen := by decide

example : hoechstbetrag ⟨2013, 12, 31⟩ = .offen := by decide

example : hoechstbetrag ⟨2014, 1, 1⟩ = .euroCent 218000 := by decide

end AustrianLawLean.KtnKHG.Strafen
