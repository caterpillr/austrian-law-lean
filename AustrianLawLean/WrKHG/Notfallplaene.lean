import AustrianLawLean.Grundlagen.LandesNotfallplan

/-!
# Wiener Katastrophenhilfe- und Krisenmanagementgesetz: externe Notfallpläne (§§ 9, 9a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20000075). Dokumentnummern: § 9
`LWI40010451` (seit 1. Juni 2015), § 9a `LWI40001615`. Gelesen auch die Fassung
`LWI40001614` (§ 9) vom 1. Jänner 2014 bis 31. Mai 2015.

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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 1. Jänner 2027 beim RIS bei VwGH, Landesverwaltungsgerichten, VfGH und Justiz nach dem Titel des Gesetzes und nach
der Normbezeichnung ‚W-KKG‘: kein Treffer (bei VwGH, VfGH und Justiz nur in den Rechtssätzen gesucht). Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Keine Ausnahme bei Abfallentsorgungseinrichtungen (`planNoetig`)**: § 9a Abs 6 übernimmt aus § 9 nur Auflage und
  Überprüfung (Abs 5 und 6), nicht die Entscheidung nach Abs 7. Lesart: Für Einrichtungen der Kategorie A gibt es daher keine
  solche Entscheidung; eine dennoch ergangene ändert nichts.
* **Zwei Jahre erst seit 1. Juni 2015 (`planRechtzeitig`)**: Die Fassung bis 31. Mai 2015 nennt keine Frist für die Behörde. Vor
  dem 1. Juni 2015 ist das Ergebnis `offen`.

## Geltungsbeginn

§ 9 Abs 5 und 6 stehen seit 1. Jänner 2014 in gleichem Sinn; § 9 Abs 3a seit 1. Juni 2015. Die Fristfunktionen antworten für
frühere Tage `offen`; `planNoetig` hat kein Datum. § 28 (Inkrafttreten des Gesetzes am Tag nach der Kundmachung) nennt keinen Tag.

## Nicht modelliert

* § 9 Abs 2 (Beteiligung des Betreibers, Anhörung), Abs 3 (Frist, welche die Behörde setzt) und Abs 4 (Ziele und Inhalt).
* § 9a Abs 3 (Informationen mit dem Genehmigungsantrag oder innerhalb einer gesetzten Frist), Abs 4 und 5.
* § 10 (interne Notfallpläne der Betreiber) und die Strafe dazu (§ 25 Abs 1 Z 4).
* Die Zweijahresfrist des § 9 Abs 3a gilt nur für Betriebe der oberen Klasse; § 9a verweist nicht auf sie.
* Der Seveso-Begriff des Betriebes (Richtlinie 2012/18/EU) ist eine Eingabe.
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 20000075/p9@LWI40010451/abs2: Beteiligung und Anhörung, keine Frist
@nicht-modelliert 20000075/p9@LWI40010451/abs3: Frist, welche die Behörde setzt
@nicht-modelliert 20000075/p9@LWI40010451/abs4: Ziele und Inhalt
@nicht-modelliert 20000075/p9a@LWI40001615/abs2-5: Beteiligung, Informationen ohne festen Tag, Ziele
-/

-- Modultabelle: §§ 9, 9a Wiener Katastrophenhilfe- und Krisenmanagementgesetz | `planNoetig`, `planRechtzeitig`, `ueberpruefungFaellig`

namespace AustrianLawLean.WrKHG.Notfallplaene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.LandesNotfallplan (Absehen)

/-- Seit diesem Tag gelten § 9 Abs 5 und 6 (erste Fassung im RIS). -/
def stichtag : Datum := ⟨2014, 1, 1⟩

/-- Seit diesem Tag gilt die Zweijahresfrist des § 9 Abs 3a. -/
def stichtagZweiJahre : Datum := ⟨2015, 6, 1⟩

/-- Muss ein externer Notfallplan erstellt werden? `obereKlasse`: Betrieb nach Art 12 der Richtlinie 2012/18/EU;
`abfallA`: Abfallentsorgungseinrichtung der Kategorie A (§ 9a Abs 1). Weder noch: `nein` nach diesen Bestimmungen.
Eine Form verlangt § 9 Abs 7 nicht, nur die Begründung; die Angabe zur Form in `Absehen` zählt in Wien nicht.

@key 20000075/p9@LWI40010451/abs1
@key 20000075/p9@LWI40010451/abs7
@key 20000075/p9a@LWI40001615/abs1 -/
def planNoetig (obereKlasse abfallA : Bool) (absehen : Absehen) : Wertung :=
  if abfallA then .ja
  else if obereKlasse then
    match absehen with
    | .keines => .ja
    | .entschieden _ b => LandesNotfallplan.planNoetig (.entschieden true b)
  else .nein

/-- § 9 Abs 3a: Ist der Plan für einen Betrieb der oberen Klasse zwei Jahre nach Erhalt der Informationen rechtzeitig? Für andere
Anlagen (auch § 9a) nennt der Text diese Frist nicht: `offen`.

@key 20000075/p9@LWI40010451/abs3a -/
def planRechtzeitig (obereKlasse : Bool) (info erstellt : Datum) : Wertung :=
  if obereKlasse then LandesNotfallplan.planRechtzeitig stichtagZweiJahre info erstellt else .offen

/-- § 9 Abs 5 (auch für § 9a Abs 6): sechs Wochen Auflage.

@key 20000075/p9@LWI40010451/abs5 -/
def auflageReicht (erster letzter : Datum) : Wertung :=
  LandesNotfallplan.auflageReicht stichtag erster letzter

/-- § 9 Abs 6 (auch für § 9a Abs 6): Muss der externe Plan jetzt überprüft werden?

@key 20000075/p9@LWI40010451/abs6
@key 20000075/p9a@LWI40001615/abs6 -/
def ueberpruefungFaellig (letzte heute : Datum) (wesentlicheAenderung : Wertung) : Wertung :=
  LandesNotfallplan.ueberpruefungFaellig stichtag letzte heute wesentlicheAenderung

/-! ## Sätze und Beispiele -/

/-- Vier Fälle: obere Klasse ohne Entscheidung, mit begründeter und mit offen begründeter Entscheidung; ein anderer Betrieb. -/
theorem planNoetig_obereKlasse :
    planNoetig true false .keines = .ja ∧ planNoetig true false (.entschieden true .ja) = .nein ∧
    planNoetig true false (.entschieden true .offen) = .offen ∧ planNoetig false false .keines = .nein := by
  decide

/-- Bei Abfallentsorgungseinrichtungen der Kategorie A ändert eine Entscheidung nichts (ausgewiesen: entfaltet die Definition). -/
theorem planNoetig_abfall (o : Bool) (a : Absehen) : planNoetig o true a = .ja := by
  simp [planNoetig]

example : planNoetig true true (.entschieden true .ja) = .ja := planNoetig_abfall true _

example : planRechtzeitig true ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen := by decide +kernel

example : planRechtzeitig true ⟨2024, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja := by decide +kernel

example : planRechtzeitig true ⟨2015, 5, 31⟩ ⟨2016, 1, 1⟩ = .offen := by decide +kernel

example : planRechtzeitig false ⟨2024, 3, 2⟩ ⟨2030, 1, 1⟩ = .offen := by decide +kernel

example : planNoetig true false (.entschieden false .ja) = .nein := by decide

example : auflageReicht ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ = .ja := by decide +kernel

example : auflageReicht ⟨2027, 1, 1⟩ ⟨2027, 2, 10⟩ = .nein := by decide +kernel

example : ueberpruefungFaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .nein = .ja := by decide +kernel

example : ueberpruefungFaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ .nein = .nein := by decide +kernel

end AustrianLawLean.WrKHG.Notfallplaene
