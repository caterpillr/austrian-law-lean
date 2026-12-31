import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Kärntner Katastrophenhilfegesetz (K-KHG): externe Notfallpläne für Betriebe, Fristen (§ 2a Abs 1, 4, 5, 6; Anl. 1 Art II)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 10000076, Gesamtfassung).
Dokumentnummern: § 2a in der Fassung ab 15. Juli 2015 `LKT40010299`; Anl. 1 (Übergangsbestimmungen, Art II LGBl. Nr. 40/2015) `LKT40001994`.

Zitate (wörtlich, gekürzt mit […]):
* **§ 2a Abs 1** (`LKT40010299`): „… innerhalb von zwei Jahren nach Übermittlung der Informationen gemäß Abs. 4 externe Notfallpläne im Sinne des Art. 12 der Seveso-III-Richtlinie […] zu erstellen.“
* **§ 2a Abs 4 zweiter Satz** (`LKT40010299`): „Bei Betrieben, für die erst nach ihrer Inbetriebnahme ein externer Notfallplan zu erstellen ist, sind diese Informationen längstens innerhalb von zwei Jahren nach dem Zeitpunkt, ab dem Abs. 1 auf den Betrieb anzuwenden ist, zur Verfügung zu stellen.“
* **§ 2a Abs 5** (`LKT40010299`): „Der Entwurf eines externen Notfallplanes ist […] für mindestens sechs Wochen zur öffentlichen Einsicht aufzulegen.“
* **§ 2a Abs 6** (`LKT40010299`): „Die externen Notfallpläne sind in jeweils angemessenen Abständen von höchstens drei Jahren sowie bei wesentlichen Änderungen des Betriebes durch die Bezirksverwaltungsbehörde zu überprüfen […]“
* **Anl. 1 Art II Abs 2 und 3** (`LKT40001994`, Art II LGBl. Nr. 40/2015): „… Die Betreiber sind verpflichtet, der Behörde bis 1. Juni 2016 die erforderlichen Informationen zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung des § 2a ab 15. 7. 2015 ist gelesen. Vor dem 15. 7. 2015 sagt jede Funktion `offen`, weil die frühere Fassung (vom 26. 1. 2013 bis 14. 7. 2015, nicht in der Übergabe) hier nicht gelesen ist. Anl. 1 Art II Abs 2 und 3 gilt für Betriebe, die am 1. 6. 2015 bestanden.

## Rechtsprechung

Am 31. Dezember 2026 im RIS nach den Normen ‚K-KHG‘ und ‚Kärntner Katastrophenhilfegesetz‘ bei OGH, VwGH, VfGH, BVwG und LVwG (die letzten beiden ab 2014) gesucht: kein Treffer.

## Befunde

* **Die Frist für den Plan läuft ab der Übermittlung der Informationen (`planRechtzeitig`)**, nicht ab der Inbetriebnahme. Ob ein Ende an
  einem freien Tag auf den nächsten Werktag rückt, ist für das Landesrecht nicht geregelt: dazwischen `offen`, ebenso im Frühjahr 2020.
* **Zwei Wege zu den Informationen (`informationenFrist`, `informationenFristSpaeter`)**: Für Betriebe, die am 1. Juni 2015 bestanden, gilt der
  1. Juni 2016. Entsteht die Pflicht zum Plan erst **nach** der Inbetriebnahme, gelten zwei Jahre (§ 2a Abs 4 zweiter Satz). Neu in Betrieb
  gehende Betriebe fallen unter den ersten Satz („angemessenen Frist vor der Inbetriebnahme“, ohne Tag).
* **Sechs Wochen Auflage als 42 Tage, beide Tage mitgezählt (`auflageReicht`)**: Lesart.

## Nicht modelliert

* § 2a Abs 2 (Zwecke) und Abs 3 (Inhalt des Plans): beschreiben den Plan, ohne Frist und Rechtsfolge.
* § 2a Abs 4 erster Satz: „angemessene Frist“ vor der Inbetriebnahme, ohne Tag im Gesetz.
* § 2a Abs 6 zweiter Satz (wesentliche Änderungen des Betriebes): kein Datum im Gesetz; es fehlt eine Eingabe.
* § 2a Abs 7 (Entfall des Plans durch Entscheidung der Behörde): Ermessen der Behörde.
* Anl. 1 Art II Abs 2 LGBl. Nr. 54/2005 (Informationsfrist für Betriebe, der Tag des Inkrafttretens von Art I ist maßgeblich): nicht modelliert.
* Anl. 1 Art II Abs 3 des Gesetzes LGBl. Nr. 60/2000 (Informationen bis 1. 2. 2001 für Bestandsbetriebe): vor 2015 nicht modelliert.
* § 2b (Abfallentsorgungseinrichtungen): Abs 3 verweist auf § 2a Abs 5 und 6 (sechs Wochen, drei Jahre); der Verweis ist nicht gesondert modelliert.
-/

-- Modultabelle: K-KHG § 2a Abs 4 bis 6, Anl. 1 Art II (externe Notfallpläne: Fristen und Auflage) | `planRechtzeitig`, `informationenFrist`

namespace AustrianLawLean.KtnKHG.Notfallplaene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung des § 2a, die hier gelesen ist, gilt ab diesem Tag (`LKT40010299`, Inkrafttreten 15. 7. 2015). -/
def fassungInkraft : Datum := ⟨2015, 7, 15⟩

/-- Ist das Datum vor der gelesenen Fassung? Dann ist die frühere Fassung maßgeblich und nicht gelesen. -/
def vorFassung (d : Datum) : Bool := Datum.lt d fassungInkraft

/-- § 2a Abs 1: das rechnerische Ende der Frist „innerhalb von zwei Jahren nach Übermittlung der Informationen“. -/
def planFristEnde (uebermittlung : Datum) : Datum := uebermittlung.plusJahre 2

/-- Ist der externe Notfallplan rechtzeitig, wenn er am Tag `erstellt` vorliegt? `ja` bis zum rechnerischen Ende, `offen` bis zum verschobenen
(auch wegen Frühjahr 2020), danach `nein`. Vor der gelesenen Fassung `offen`. -/
def planRechtzeitig (uebermittlung erstellt : Datum) : Wertung :=
  if vorFassung uebermittlung then .offen
  else GrundverkehrFrist.behoerdenfrist uebermittlung (planFristEnde uebermittlung) erstellt

/-- Anl. 1 Art II Abs 2 und 3 (LGBl. Nr. 40/2015): die Informationen für Betriebe, die am 1. Juni 2015 bestanden, bis 1. Juni 2016.
`none` bei anderen Betrieben: Für neu in Betrieb gehende gilt § 2a Abs 4 erster Satz ohne festen Tag; entsteht die Planpflicht erst nach der
Inbetriebnahme, gilt der zweite Satz (`informationenFristSpaeter`). -/
def informationenFrist (bestehend : Bool) : Option Datum :=
  if bestehend then some ⟨2016, 6, 1⟩ else none

/-- § 2a Abs 4 zweiter Satz: „längstens innerhalb von zwei Jahren nach dem Zeitpunkt, ab dem Abs. 1 auf den Betrieb anzuwenden ist“. -/
def informationenFristSpaeter (anwendungAb : Datum) : Datum := anwendungAb.plusJahre 2

/-- § 2a Abs 5 „mindestens sechs Wochen“ (42 Tage, beide Auflagetage mitgezählt, Lesart). Vor der gelesenen Fassung `offen`. -/
def auflageReicht (erster letzter : Datum) : Wertung :=
  if vorFassung erster then .offen
  else if Datum.le (erster.plusTage 41) letzter then .ja else .nein

/-- § 2a Abs 6: „höchstens drei Jahre“ als Obergrenze des Abstands zur letzten Überprüfung. -/
def ueberpruefungInFrist (letzte heute : Datum) : Wertung :=
  if vorFassung letzte then .offen
  else GrundverkehrFrist.behoerdenfrist letzte (letzte.plusJahre 3) heute

/-! ## Beispiele -/

-- Ende Sonntag 1. 3. 2026: am Montag offen, am Dienstag nein.
example : planRechtzeitig ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja := by decide +kernel

example : planRechtzeitig ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen := by decide +kernel

example : planRechtzeitig ⟨2024, 3, 1⟩ ⟨2026, 3, 3⟩ = .nein := by decide +kernel

example : planRechtzeitig ⟨2024, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja := by decide +kernel

example : planRechtzeitig ⟨2024, 3, 2⟩ ⟨2026, 3, 3⟩ = .nein := by decide +kernel

-- Vor der gelesenen Fassung bleibt es `offen`.
example : planRechtzeitig ⟨2013, 3, 1⟩ ⟨2013, 4, 1⟩ = .offen := by decide +kernel

example : informationenFrist true = some ⟨2016, 6, 1⟩ := by decide +kernel

example : informationenFrist false = none := by decide +kernel

example : informationenFristSpaeter ⟨2020, 1, 1⟩ = ⟨2022, 1, 1⟩ := by decide +kernel

-- 41 Tage (1. 1. bis 10. 2. 2026) genügen nicht; 42 Tage (bis 11. 2.) genügen.
example : auflageReicht ⟨2026, 1, 1⟩ ⟨2026, 2, 10⟩ = .nein := by decide +kernel

example : auflageReicht ⟨2026, 1, 1⟩ ⟨2026, 2, 11⟩ = .ja := by decide +kernel

example : ueberpruefungInFrist ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel

example : ueberpruefungInFrist ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.KtnKHG.Notfallplaene
