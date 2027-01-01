import AustrianLawLean.Grundlagen.LandesNotfallplan
import AustrianLawLean.WrKHG.Strafen

/-!
# Wiener Katastrophenhilfe- und Krisenmanagementgesetz: externe und interne Notfallpläne (§§ 9, 9a, 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20000075). Dokumentnummern: § 9
`LWI40010451` (seit 1. Juni 2015), § 9a `LWI40001615`, § 10 `LWI40010452` (seit 1. Juni 2015). Gelesen auch die Fassungen
`LWI40001614` (§ 9) und `LWI40001616` (§ 10) vom 1. Jänner 2014 bis 31. Mai 2015.

Zitate (wörtlich, gekürzt mit […]):
* **§ 9 Abs 3a** (`LWI40010451`): „Die Behörde hat innerhalb von zwei Jahren nach Erhalt der erforderlichen Informationen vom
  Betreiber (Abs. 3) den externen Notfallplan zu erstellen.“
* **§ 9 Abs 5** (`LWI40010451`): „Der Entwurf eines externen Notfallplanes ist von der Behörde sechs Wochen lang während der
  Amtsstunden zur öffentlichen Einsichtnahme aufzulegen.“
* **§ 9 Abs 6** (`LWI40010451`): „Externe Notfallpläne sind mindestens alle drei Jahre sowie bei wesentlichen Änderungen des
  Betriebes zu überprüfen, zu erproben und erforderlichenfalls zu überarbeiten und auf den neuesten Stand zu bringen.“
* **§ 9 Abs 7** (`LWI40010451`): „… entscheiden, dass die Erstellung eines externen Notfallplans nicht erforderlich ist. Diese
  Entscheidung ist zu begründen.“
* **§ 9a Abs 6** (`LWI40001615`): „Externe Notfallpläne sind in sinngemäßer Anwendung des § 9 Abs. 5 und 6 zur öffentlichen
  Einsichtnahme aufzulegen, zu überprüfen, zu erproben und erforderlichenfalls zu überarbeiten.“
* **§ 10 Abs 2** (`LWI40010452`): „Die Betreiber haben interne Notfallpläne mindestens alle drei Jahre sowie bei wesentlichen
  Änderungen des Betriebes zu überprüfen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 1. Jänner 2027 beim RIS nach der Norm ‚Wiener Katastrophenhilfe- und Krisenmanagementgesetz‘ bei VwGH, Landesverwaltungsgerichten, VfGH und Justiz: kein Treffer
(bei VwGH, VfGH und Justiz nur in den Rechtssätzen gesucht). Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Keine Ausnahme bei Abfallentsorgungseinrichtungen (`planNoetig`)**: § 9a Abs 6 übernimmt aus § 9 nur Auflage und
  Überprüfung (Abs 5 und 6), nicht die Entscheidung nach Abs 7. Lesart: Für Einrichtungen der Kategorie A gibt es daher keine
  solche Entscheidung; eine dennoch ergangene ändert nichts.
* **Zwei Jahre erst seit 1. Juni 2015 (`planRechtzeitig`)**: Die Fassung bis 31. Mai 2015 nennt keine Frist für die Behörde. Vor
  dem 1. Juni 2015 ist das Ergebnis `offen`.
* **Interne Pläne: dreijährige Überprüfung und Strafe (`internStrafrahmen`)**: Die Verletzung von § 10 Abs 2 ist nach § 25
  Abs 1 Z 4 eine Verwaltungsübertretung mit Geldstrafe bis 10.000 Euro (`Strafen`).

## Geltungsbeginn

§ 9 Abs 5 und 6 und § 10 Abs 2 stehen seit 1. Jänner 2014 in gleichem Sinn; § 9 Abs 3a seit 1. Juni 2015. Frühere Tage:
`offen`. § 28 (Inkrafttreten des Gesetzes am Tag nach der Kundmachung) nennt keinen Tag.

## Nicht modelliert

* § 9 Abs 2 (Beteiligung des Betreibers, Anhörung), Abs 3 (Frist, welche die Behörde setzt) und Abs 4 (Ziele und Inhalt).
* § 9a Abs 3 (Informationen mit dem Genehmigungsantrag oder innerhalb einer gesetzten Frist), Abs 4 und 5.
* § 10 Abs 1 (Inhalt, Auftrag der Behörde) und Abs 3 (Übermittlung, ohne Frist).
* Der Seveso-Begriff des Betriebes (Richtlinie 2012/18/EU) ist eine Eingabe.
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 20000075/p9@LWI40010451/abs2: Beteiligung und Anhörung, keine Frist
@nicht-modelliert 20000075/p9@LWI40010451/abs3: Frist, welche die Behörde setzt
@nicht-modelliert 20000075/p9@LWI40010451/abs4: Ziele und Inhalt
@nicht-modelliert 20000075/p9a@LWI40001615/abs2-5: Beteiligung, Informationen ohne festen Tag, Ziele
@nicht-modelliert 20000075/p10@LWI40010452/abs1: Auftrag der Behörde und Inhalt des internen Plans
@nicht-modelliert 20000075/p10@LWI40010452/abs3: Übermittlung ohne Frist
-/

-- Modultabelle: §§ 9, 9a, 10 Wiener Katastrophenhilfe- und Krisenmanagementgesetz | `planNoetig`, `planRechtzeitig`, `internStrafrahmen`

namespace AustrianLawLean.WrKHG.Notfallplaene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.LandesNotfallplan (Absehen)

/-- Seit diesem Tag gelten § 9 Abs 5 und 6 und § 10 Abs 2 (erste Fassung im RIS). -/
def stichtag : Datum := ⟨2014, 1, 1⟩

/-- Seit diesem Tag gilt die Zweijahresfrist des § 9 Abs 3a. -/
def stichtagZweiJahre : Datum := ⟨2015, 6, 1⟩

/-- Muss ein externer Notfallplan erstellt werden? `obereKlasse`: Betrieb nach Art 12 der Richtlinie 2012/18/EU;
`abfallA`: Abfallentsorgungseinrichtung der Kategorie A (§ 9a Abs 1). Weder noch: `nein` nach diesen Bestimmungen.

@key 20000075/p9@LWI40010451/abs1
@key 20000075/p9@LWI40010451/abs7
@key 20000075/p9a@LWI40001615/abs1 -/
def planNoetig (obereKlasse abfallA : Bool) (absehen : Absehen) : Wertung :=
  if abfallA then .ja
  else if obereKlasse then LandesNotfallplan.planNoetig absehen
  else .nein

/-- § 9 Abs 3a: Ist der Plan zwei Jahre nach Erhalt der Informationen rechtzeitig?

@key 20000075/p9@LWI40010451/abs3a -/
def planRechtzeitig (info erstellt : Datum) : Wertung :=
  LandesNotfallplan.planRechtzeitig stichtagZweiJahre info erstellt

/-- § 9 Abs 5 (auch für § 9a Abs 6): sechs Wochen Auflage.

@key 20000075/p9@LWI40010451/abs5 -/
def auflageReicht (erster letzter : Datum) : Wertung :=
  LandesNotfallplan.auflageReicht stichtag erster letzter

/-- § 9 Abs 6 (auch für § 9a Abs 6): Muss der externe Plan jetzt überprüft werden?

@key 20000075/p9@LWI40010451/abs6
@key 20000075/p9a@LWI40001615/abs6 -/
def ueberpruefungFaellig (letzte heute : Datum) (wesentlicheAenderung : Wertung) : Wertung :=
  LandesNotfallplan.ueberpruefungFaellig stichtag letzte heute wesentlicheAenderung

/-- § 10 Abs 2: Muss der Betreiber den internen Plan jetzt überprüft haben? `auftrag`: Die Behörde hat nach § 10 Abs 1 einen
internen Plan aufgetragen; ohne Auftrag `nein`.

@key 20000075/p10@LWI40010452/abs2 -/
def internUeberpruefungFaellig (auftrag : Bool) (letzte heute : Datum) (wesentlicheAenderung : Wertung) : Wertung :=
  if auftrag then LandesNotfallplan.ueberpruefungFaellig stichtag letzte heute wesentlicheAenderung else .nein

/-- Höchstbetrag der Geldstrafe für eine versäumte Überprüfung des internen Plans (§ 25 Abs 1 Z 4, Abs 2), in Euro; `none`,
wenn die Fassung des § 25 zum Tattag nicht gelesen ist. -/
def internStrafrahmen (tatTag : Datum) : Option Nat :=
  Strafen.hoechstbetrag tatTag .pflichtverletzung

/-! ## Sätze und Beispiele -/

/-- Ein Betrieb der oberen Klasse braucht den Plan, außer die Behörde hat begründet davon abgesehen. -/
theorem planNoetig_obereKlasse :
    planNoetig true false .keines = .ja ∧ planNoetig true false (.entschieden true .ja) = .nein ∧
    planNoetig true false (.entschieden true .offen) = .offen ∧ planNoetig false false .keines = .nein := by
  decide

/-- Bei Abfallentsorgungseinrichtungen der Kategorie A ändert eine Entscheidung nichts. -/
theorem planNoetig_abfall (o : Bool) (a : Absehen) : planNoetig o true a = .ja := by
  simp [planNoetig]

example : planNoetig true true (.entschieden true .ja) = .ja := planNoetig_abfall true _

example : planRechtzeitig ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen := by decide +kernel

example : planRechtzeitig ⟨2024, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja := by decide +kernel

example : planRechtzeitig ⟨2015, 5, 31⟩ ⟨2016, 1, 1⟩ = .offen := by decide +kernel

example : auflageReicht ⟨2027, 1, 1⟩ ⟨2027, 2, 11⟩ = .ja := by decide +kernel

example : auflageReicht ⟨2027, 1, 1⟩ ⟨2027, 2, 10⟩ = .nein := by decide +kernel

example : ueberpruefungFaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .nein = .ja := by decide +kernel

example : ueberpruefungFaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ .nein = .nein := by decide +kernel

example : internUeberpruefungFaellig false ⟨2027, 3, 1⟩ ⟨2031, 1, 1⟩ .ja = .nein := by decide +kernel

example : internUeberpruefungFaellig true ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ .ja = .ja := by decide +kernel

example : internStrafrahmen ⟨2027, 1, 1⟩ = some 10000 := by decide

example : internStrafrahmen ⟨2020, 12, 31⟩ = none := by decide

end AustrianLawLean.WrKHG.Notfallplaene
