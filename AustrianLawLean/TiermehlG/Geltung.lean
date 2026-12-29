import AustrianLawLean.Grundlagen.Datum

/-!
# Tiermehl-Gesetz und seine Anpassungsverordnungen: welche Fassung an welchem Tag gilt

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamttexte in Kraft am 29. Dezember 2026 (Abruf am selben Tag, Zwischenspeicher der Flotte). Das Modul
führt drei Gesetze der Familie ‚Tiergesundheit, Tierarzneien und Futtermittel‘:

* Tiermehl-Gesetz, RIS-Gesetzesnummer 20001064, in Kraft 1. Jänner 2001 (§ 9 Abs 1). Gelesen werden: § 3 (`NOR40019341`, Fassung
  ab 11. 7. 2001), § 8 (`NOR40019343`, Fassung ab 1. 1. 2002), § 9 (`NOR40019344`, ab 11. 7. 2001), § 2 (`NOR40016912`, ab 7. 3. 2001).
* Tiermehl-Gesetz-Anpassungsverordnung 2002, RIS 20003227: § 2 Inkrafttreten 1. April 2002 (`NOR40050156`).
* Tiermehl-Gesetz-Anpassungsverordnung 2004, RIS 20003501: Art 2 Inkrafttreten 1. Mai 2004 (`NOR40054475`).

**Wichtig: Die Anpassungsverordnungen sind im RIS-Gesamttext des Tiermehl-Gesetzes nicht eingearbeitet.** Der Gesamttext zeigt
den Wortlaut von 2001 (etwa § 1 ‚Zielbestimmung‘ und § 2 Abs 1 ohne den Zusatz von 2002). Ob und wie weit ein Wortlaut gilt, hängt
deshalb an den Tagen des Inkrafttretens. Das Modell wendet die Anpassungen ab ihrem Tag an (Lesart: § 7 ermächtigt
zu ‚Ergänzungen zu und Abweichungen von‘ den Bestimmungen des Gesetzes, und beide Verordnungen ordnen an, das Gesetz mit ihren Maßgaben
anzuwenden; das RIS führt beide als geltend). Zu prüfen ist, ob ein
Verfahren, eine Tat oder eine Bewilligung in einen früheren Tag fällt (Stichtag).

## Geltungsbeginn und Stände

Der Stichtag ist die Eingabe `stichtag` jeder Funktion, die von einem Tag abhängt. Wer nach einem älteren Sachverhalt fragt, bekommt
seine Fassung, nicht die heutige.

* Vor `gelesenAb` (11. Juli 2001) gibt das Modell keine Antwort (Fassung nicht gelesen): Die Fassungen von § 2, § 3 und § 4 vom
  1. Jänner bis 10. Juli 2001 (frühere Fassungen, im Gesamttext nicht gelesen) sind nicht gelesen.
* `grundfassung`: ab 11. Juli 2001 bis 31. März 2002 (Fassung von § 3 NOR40019341 und § 8 seit 1. 1. 2002 NOR40019343).
* `anpassung2002`: ab 1. April 2002 bis 30. April 2004 (Anpassungsverordnung 2002, § 1 Z 1 bis 3).
* `anpassung2004`: ab 1. Mai 2004 (Anpassungsverordnung 2004, Art 1 Z 1 bis 8: §§ 1 bis 3 und § 4 Abs 2 werden neu gefasst,
  § 4 Abs 3 ergänzt (Tricalciumphosphat), § 4 Abs 6 neu, §§ 5 und 6 entfallen, § 9 erhält Abs 3 und 4). Ab diesem Tag fallen die Ausnahmen des alten § 3 Abs 2 weg, und § 3 verweist auf die
  EU-Verordnungen 999/2001 und 1774/2002.

Die Tage des Inkrafttretens stehen in den Verordnungen; wann sie kundgemacht wurden, ist eine Tatsache der Kundmachung.

## Rückwirkung der Anpassungsverordnungen (offene Frage)

Beide Verordnungen ordnen ein Inkrafttreten vor ihrer Kundmachung an: Die Anpassung 2002 (BGBl. II Nr. 235/2002) wurde am
20. Juni 2002 kundgemacht und soll am 1. April 2002 in Kraft getreten sein; die Anpassung 2004 (BGBl. II Nr. 294/2004) wurde am
21. Juli 2004 kundgemacht und soll am 1. Mai 2004 in Kraft getreten sein (RIS, BgblPdf bzw. BgblAuth). § 7 Tiermehl-Gesetz
ermächtigt nur zu ‚Ergänzungen zu und Abweichungen von‘ den Bestimmungen; eine Ermächtigung zur Rückwirkung nennt er nicht. Ob die
Verordnungen für diese Zeit wirken, entscheidet das Modell nicht: Zwischen dem angeordneten Inkrafttreten und der Kundmachung
(den Tag der Kundmachung eingeschlossen; die Verlautbarungen gelten sonst erst mit Ablauf dieses Tages, BGBlG 1996 § 4 bzw. BGBlG 2004
§ 11) antworten die Funktionen `offen`, wo die alte und die neue Fassung verschieden antworten (`rueckwirkend`).
-/
-- Modultabelle: Tiermehl-Gesetz § 9 Abs 1 und 2, Anpassungsverordnungen 2002 § 2 und 2004 Art 2 (Stichtage), Fassungen | `stand_grenze_2002`, `stand_grenze_2004`

namespace AustrianLawLean.TiermehlG.Geltung


open AustrianLawLean.Grundlagen

/-- Die Fassungen des Tiermehl-Gesetzes mit seinen Anpassungen, in der Reihenfolge ihres Inkrafttretens. -/
inductive Stand where
  /-- Ab 11. Juli 2001 (Fassung von § 3, gelesen), vor der Anpassung 2002. -/
  | grundfassung
  /-- Ab 1. April 2002 (Anpassungsverordnung 2002, § 2). -/
  | anpassung2002
  /-- Ab 1. Mai 2004 (Anpassungsverordnung 2004, Art 2). -/
  | anpassung2004
  deriving DecidableEq, Repr

/-- Ab diesem Tag ist die Fassung von § 3 gelesen (NOR40019341, Fassung vom 11. 7. 2001). Das Gesetz selbst gilt seit
dem 1. Jänner 2001 (§ 9 Abs 1); die Fassungen davor sind nicht gelesen. -/
def gelesenAb : Datum := ⟨2001, 7, 11⟩

/-- Inkrafttreten der Fassung des § 8 (Strafbestimmungen) nach BGBl. I Nr. 74/2001 (§ 9 Abs 2). -/
def strafFassung : Datum := ⟨2002, 1, 1⟩

/-- Inkrafttreten der Anpassungsverordnung 2002 (§ 2). -/
def anpassung2002Tag : Datum := ⟨2002, 4, 1⟩

/-- Inkrafttreten der Anpassungsverordnung 2004 (Art 2). -/
def anpassung2004Tag : Datum := ⟨2004, 5, 1⟩

/-- Kundmachung der Anpassungsverordnung 2002 (BGBl. II Nr. 235/2002, BgblPdf). -/
def kundmachung2002 : Datum := ⟨2002, 6, 20⟩

/-- Kundmachung der Anpassungsverordnung 2004 (BGBl. II Nr. 294/2004, BgblAuth). -/
def kundmachung2004 : Datum := ⟨2004, 7, 21⟩

/-- Die vorher kundgemachte Fassung, solange eine Anpassung zwar angeordnet, aber noch nicht kundgemacht war: vom Tag des angeordneten
Inkrafttretens bis einschließlich zum Tag der Kundmachung; sonst `none`. -/
def rueckwirkend (stichtag : Datum) : Option Stand :=
  if !stichtag.lt anpassung2002Tag && !kundmachung2002.lt stichtag then some .grundfassung
  else if !stichtag.lt anpassung2004Tag && !kundmachung2004.lt stichtag then some .anpassung2002
  else none

/-- Die Fassung, die am Tag gilt; `none` vor dem 11. Juli 2001: Diese Fassungen sind nicht gelesen (das Gesetz gilt seit 1. Jänner 2001). -/
def stand (stichtag : Datum) : Option Stand :=
  if stichtag.lt gelesenAb then none
  else if stichtag.lt anpassung2002Tag then some .grundfassung
  else if stichtag.lt anpassung2004Tag then some .anpassung2002
  else some .anpassung2004

/-- Ausgewiesen: Vor der ersten gelesenen Fassung gibt das Modell kein Ergebnis. -/
theorem stand_vor_gelesenAb (d : Datum) (h : d.lt gelesenAb = true) : stand d = none := by
  simp [stand, h]

/-- Die Tage der beiden Anpassungen sind geordnet. (Die Anpassung 2004 ersetzt einzelne Vorschriften, nicht die ganze Fassung 2002.) -/
theorem anpassung2002_vor_2004 : anpassung2002Tag.lt anpassung2004Tag = true := by
  decide

/-- Beispiel (nicht leer): 11. Juli 2001 ist der erste Tag der Grundfassung. -/
theorem stand_erster_tag : stand gelesenAb = some .grundfassung := by
  decide

/-- Ausgewiesen (wertet die Definition aus). Beispiel: am 31. März 2002 gilt noch die Grundfassung, am 1. April 2002 schon die Anpassung 2002 (Grenzfall). -/
theorem stand_grenze_2002 :
    stand ⟨2002, 3, 31⟩ = some .grundfassung ∧ stand ⟨2002, 4, 1⟩ = some .anpassung2002 := by
  decide

/-- Ausgewiesen (wertet die Definition aus). Beispiel: am 30. April 2004 gilt noch die Anpassung 2002, am 1. Mai 2004 die Anpassung 2004 (Grenzfall). -/
theorem stand_grenze_2004 :
    stand ⟨2004, 4, 30⟩ = some .anpassung2002 ∧ stand ⟨2004, 5, 1⟩ = some .anpassung2004 := by
  decide

/-- Beispiel: am 10. Juli 2001 gibt es noch keine gelesene Fassung (Grenzfall). -/
theorem stand_vor_2001 : stand ⟨2001, 7, 10⟩ = none := by
  decide

/-- Die Grenzen der rückwirkenden Zeiträume (beidseitig): vom angeordneten Inkrafttreten bis einschließlich zum Tag der
Kundmachung. -/
theorem rueckwirkend_grenzen :
    rueckwirkend ⟨2002, 3, 31⟩ = none ∧ rueckwirkend ⟨2002, 4, 1⟩ = some .grundfassung ∧
    rueckwirkend ⟨2002, 6, 20⟩ = some .grundfassung ∧ rueckwirkend ⟨2002, 6, 21⟩ = none ∧
    rueckwirkend ⟨2004, 4, 30⟩ = none ∧ rueckwirkend ⟨2004, 5, 1⟩ = some .anpassung2002 ∧
    rueckwirkend ⟨2004, 7, 21⟩ = some .anpassung2002 ∧ rueckwirkend ⟨2004, 7, 22⟩ = none := by
  decide

end AustrianLawLean.TiermehlG.Geltung
