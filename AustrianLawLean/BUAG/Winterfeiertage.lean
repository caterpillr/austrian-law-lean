import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Winterfeiertagsvergütung (§§ 13i, 13j BUAG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Bauarbeiter-Urlaubs- und Abfertigungsgesetz (Gesetzesnummer 10008275), § 13i (`NOR40225164`), § 13j (`NOR40153933`).

Zitate:
* **§ 13i Abs 1 BUAG:** „Arbeitgeber haben Anspruch auf pauschalierte Refundierung (Winterfeiertagsvergütung) der von ihnen an Arbeitnehmer für die gesetzlichen Feiertage am 25. und 26. Dezember sowie am 1. und 6. Jänner geleisteten Entgelte“
* **§ 13i Abs 2 BUAG:** „Die Höhe der Vergütung ist auf Grundlage des für den Arbeitnehmer im laufenden Kalenderjahr geltenden kollektivvertraglichen Stundenlohnes zuzüglich eines Zuschlags von 20% zu berechnen.“ „Jeder Winterfeiertag ist mit einem Fünftel der kollektivvertraglichen wöchentlichen Normalarbeitszeit zu bemessen. Als Winterfeiertage gelten nur jene Feiertage und arbeitsfreien Tage im Sinne des Abs. 1, die auf einen Tag von Montag bis Freitag fallen.“
* **§ 13i Abs 4 BUAG:** „steht diesem ein Pauschbetrag von 30,1% der überwiesenen Winterfeiertagsvergütung zu.“
* **§ 13j Abs 1 Z 2 BUAG:** „daß von der Vergütung ein Pauschalsatz von 30% pro Tag abzuziehen ist.“
* **§ 13j Abs 1 Z 3 BUAG:** „mindestens 26 Anwartschaftswochen (§ 6) erworben haben.“
* **§ 13j Abs 1 Z 4 BUAG:** „Der aliquote Anspruch beträgt bei 14 bis 19 Anwartschaftswochen 50% und bei 20 bis 25 Anwartschaftswochen 75% der Vergütung gemäß Z 1 und 2.“
* **§ 13j Abs 2 BUAG:** „bis 15. März an den Arbeitnehmer auszuzahlen. Der ersatzweise Anspruch auf Winterfeiertagsvergütung verfällt binnen drei Jahren nach dem Auszahlungstermin.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit Jahr (`winterBeginn` ist das Kalenderjahr, in das die Feiertage im Dezember fallen) antworten erst ab dem Winter 2015/16 (`none` davor). Der Pauschbetrag von 30,1% steht seit 1. Dezember 2020 (§ 40 Abs 41 BUAG), davor nennt die Fassung `NOR40040277`
17%. § 13j Abs 2 mit dem Auszahlungstermin 15. März und dem Verfall gilt seit 1. Jänner 2015 (§ 40 Abs 26 Z 3); die Vorfassung `NOR40119895` kennt beides nicht.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "BUAG §13i"` und `"BUAG §13j"` (Justiz), jeweils auch mit `--entscheidungstexte`: kein Treffer.

## Annahmen (Lesart)

* **Winterfeiertage:** Die vier gesetzlichen Tage des Abs 1 und die vom Aufrufer genannten kollektivvertraglich arbeitsfreien Tage im Dezember; gezählt wird nur Montag bis Freitag (Abs 2 letzter Satz).
* **Rundung:** Das Gesetz nennt keine. Das Modell rechnet die Summe der Tage in einem Stück und rundet einmal kaufmännisch auf ganze Cent.
* **Überwiegende Einstufung und Lohnerhöhung (Abs 2 Satz 2):** Der Stundenlohn ist Eingabe.
* **Verfall (§ 13j Abs 2):** Die drei Jahre laufen ab dem 15. März (Auszahlungstermin als der gesetzliche späteste Termin, nicht der tatsächliche Zahltag: Lesart); ein freier letzter Tag wird nach § 903 Satz 3 ABGB und Art 5 EuFrÜb verschoben (`Regel.zivilrecht`, Anwendung).

## Befunde

* Der Winterfeiertag zählt nur an Wochentagen: Fällt der 25. Dezember auf einen Samstag oder Sonntag, zählt er nicht (`beispiel_tage_buag`: im Winter 2021/22 ist von den vier Tagen nur der 6. Jänner ein Wochentag, im Winter 2025/26 sind es alle vier).
* Der ersatzweise Anspruch des Arbeitnehmers beginnt erst bei 14 Anwartschaftswochen und steigt in zwei Stufen; er ist nie höher als 70% dessen, was derselbe Lohn und dieselben Tage dem Arbeitgeber ohne Pauschbetrag brächten (`ersatz_hoechstens_siebzig_prozent`).

## Nicht modelliert

* Die Meldungen nach § 22, die Verrechnung mit Forderungen der Kasse (§ 13i Abs 4 Satz 3), der Beitrag an die Gebarung Arbeitsmarktpolitik (§ 13j Abs 3) und die Verordnung, die den Pauschbetrag ändern kann (§ 13i Abs 4 letzter Satz).
* § 13j Abs 1 Z 5 (Anwartschaftswochen, die länger als acht Zuschlagszeiträume zurückliegen, zählen nur bei entrichteten Zuschlägen): Die Zahl der anzurechnenden Wochen ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13i, 13j BUAG (Winterfeiertagsvergütung des Arbeitgebers, ersatzweiser Anspruch, Verfall) | `ersatz_hoechstens_siebzig_prozent`, `ersatz_monoton_wochen`, `anzahl_hoechstens`

namespace AustrianLawLean.BUAG.Winterfeiertage

open AustrianLawLean.AVG.Fristen (Datum Tag tagNr wtNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 13i Abs 1 und 2: Die Tage -/

/-- § 13i Abs 2 letzter Satz: Ein Tag zählt nur, wenn er auf Montag bis Freitag fällt. -/
def wochentags (t : Tag) : Bool := decide (wtNr t < 5)

/-- § 13i Abs 1: Die vier gesetzlichen Tage des Winters, der im Dezember des Jahres `j` beginnt: 25. und 26. Dezember `j`, 1. und 6. Jänner `j + 1`. -/
def gesetzlicheTage (j : Nat) : List Tag :=
  [tagNr j 12 25, tagNr j 12 26, tagNr (j + 1) 1 1, tagNr (j + 1) 1 6]

/-- § 13i Abs 1 und 2: Die Zahl der Winterfeiertage: die gesetzlichen Tage an Wochentagen und `kvTage`, die kollektivvertraglich arbeitsfreien Tage im Dezember, die auf Wochentage fallen (Eingabe als Tage). -/
def anzahlTage (j : Nat) (kvTage : List Tag) : Nat :=
  ((gesetzlicheTage j).filter wochentags).length + (kvTage.filter wochentags).length

/-- Befund (§ 13i): Höchstens vier gesetzliche Tage und die kollektivvertraglichen dazu. -/
theorem anzahl_hoechstens (j : Nat) (kv : List Tag) : anzahlTage j kv ≤ 4 + kv.length := by
  unfold anzahlTage
  have h1 : ((gesetzlicheTage j).filter wochentags).length ≤ 4 := by
    have h := List.length_filter_le wochentags (gesetzlicheTage j)
    simpa [gesetzlicheTage] using h
  have h2 := List.length_filter_le wochentags kv
  omega

/-- Beispiele (Nicht-Leerheit): Im Winter 2025/26 (25. 12. 2025 Donnerstag, 26. 12. Freitag, 1. 1. 2026 Donnerstag, 6. 1. Dienstag) sind alle vier Tage Wochentage, im Winter 2021/22 nur der 6. Jänner (Donnerstag); der 24. Dezember 2025 (Mittwoch) als kollektivvertraglich freier Tag zählt dazu. -/
theorem beispiel_tage_buag :
    anzahlTage 2025 [] = 4 ∧ anzahlTage 2021 [] = 1 ∧ anzahlTage 2025 [tagNr 2025 12 24] = 5 ∧ anzahlTage 2022 [tagNr 2022 12 24] = 2 := by
  decide

/-! ## § 13i Abs 2 und 4: Höhe -/

/-- § 13i Abs 2: Die Vergütung für `tage` Winterfeiertage in Cent: Stundenlohn zuzüglich 20%, je Tag ein Fünftel der wöchentlichen Normalarbeitszeit (`wochenMinuten`), kaufmännisch auf ganze Cent gerundet (Lesart).
    Stundenlohn mal 12/10 mal Minuten/60 durch 5 ist Stundenlohn mal Minuten durch 250. -/
def verguetungCent (stundenlohnCent wochenMinuten tage : Nat) : Nat :=
  (2 * (stundenlohnCent * wochenMinuten * tage) + 250) / 500

/-- Der erste Winter (Jahr der Dezembertage), für den das Modell antwortet. -/
def giltAbWinter : Nat := 2015

/-- § 13i Abs 4 Satz 2: Der Pauschbetrag für Nebenleistungen in Zehntelprozent: 30,1% seit 1. Dezember 2020, davor 17%; `none` vor dem Winter 2015/16. -/
def pauschPromille (winterBeginn : Nat) : Option Nat :=
  if winterBeginn < giltAbWinter then none else if winterBeginn < 2020 then some 170 else some 301

/-- § 13i Abs 4: Die Refundierung samt Pauschbetrag, `none` vor dem Winter 2015/16. -/
def refundierungCent (winterBeginn stundenlohnCent wochenMinuten : Nat) (kvTage : List Tag) : Option Nat :=
  (pauschPromille winterBeginn).map fun p =>
    let v := verguetungCent stundenlohnCent wochenMinuten (anzahlTage winterBeginn kvTage)
    v + (2 * (v * p) + 1000) / 2000

/-- § 13i Abs 3: Zählt ein Arbeitnehmer für die Refundierung? Er muss bei der Kasse gemeldet sein, in den Kalenderwochen der Winterfeiertage; endet das Arbeitsverhältnis in dieser Zeit, zählen nur die Feiertage, an denen er noch gemeldet ist (`gemeldetAn`). -/
def erstattbareTage (j : Nat) (kvTage : List Tag) (gemeldetAn : Tag → Bool) : Nat :=
  (((gesetzlicheTage j ++ kvTage).filter wochentags).filter gemeldetAn).length

/-- § 13i Abs 3: Bei durchgehender Meldung sind es alle Winterfeiertage. -/
theorem durchgehend_alle_tage (j : Nat) (kv : List Tag) : erstattbareTage j kv (fun _ => true) = anzahlTage j kv := by
  simp [erstattbareTage, anzahlTage]

/-- Beispiele (Nicht-Leerheit): 18 Euro Stundenlohn, 39 Stunden (2 340 Minuten), Winter 2025/26 mit vier Tagen: Vergütung 673,92 Euro, mit Pauschbetrag 876,77 Euro; Winter 2019/20 (25. und 26. 12. 2019, 1. und 6. 1. 2020 Wochentage) mit 17%; vor 2015 keine Antwort.
    Wird das Arbeitsverhältnis mit 31. Dezember 2025 beendet, sind nur die beiden Dezembertage erstattbar. -/
theorem beispiel_refundierung :
    verguetungCent 1800 2340 4 = 67392 ∧ refundierungCent 2025 1800 2340 [] = some 87677 ∧ refundierungCent 2019 1800 2340 [] = some 78849 ∧ refundierungCent 2014 1800 2340 [] = none ∧
    erstattbareTage 2025 [] (fun t => decide (t ≤ tagNr 2025 12 31)) = 2 := by
  decide

/-! ## § 13j: Ersatzweiser Anspruch des Arbeitnehmers -/

/-- § 13j Abs 1 Z 3 und 4: Der Anteil in Prozent nach den Anwartschaftswochen im Kalenderjahr vor den Winterfeiertagen. -/
def anteilProzent (anwartschaftswochen : Nat) : Nat :=
  if 26 ≤ anwartschaftswochen then 100 else if 20 ≤ anwartschaftswochen then 75 else if 14 ≤ anwartschaftswochen then 50 else 0

/-- Sachverhalt des § 13j Abs 1. -/
structure Ersatzfall where
  /-- Das Arbeitsverhältnis, das der Winterfeiertagsregelung unterliegt, endete vor oder während der Winterfeiertage. -/
  beendetVorOderWaehrend : Bool
  /-- Anspruch auf Feiertagsentgelt aus einem anderen, nicht erfassten Arbeitsverhältnis. -/
  anderesFeiertagsentgelt : Bool
  /-- Anwartschaftswochen im Kalenderjahr, in das die Dezembertage fallen (anzurechnende Wochen nach Z 5). -/
  anwartschaftswochen : Nat
  /-- Winterfeiertage, für die kein Refundierungsanspruch des Arbeitgebers nach § 13i besteht (Z 1). -/
  tageOhneRefundierung : Nat
  deriving Repr

/-- § 13j Abs 1: Der ersatzweise Anspruch in Cent: Vergütung der nicht refundierten Tage, um 30% gekürzt, davon der Anteil nach den Wochen; ohne Anspruchsvoraussetzungen 0; `none` vor dem Winter 2015/16. Angenommen ist, dass `tageOhneRefundierung` nicht größer ist als die Zahl der
    Winterfeiertage (`anzahlTage`); die Funktion prüft das nicht. -/
def ersatzCent (winterBeginn stundenlohnCent wochenMinuten : Nat) (f : Ersatzfall) : Option Nat :=
  if winterBeginn < giltAbWinter then none
  else some <| if f.beendetVorOderWaehrend && !f.anderesFeiertagsentgelt then
    (2 * (verguetungCent stundenlohnCent wochenMinuten f.tageOhneRefundierung * 70 * anteilProzent f.anwartschaftswochen) + 10000) / 20000
  else 0

/-- § 13j Abs 1 Z 3 und 4: Mehr Anwartschaftswochen geben nie einen kleineren Anteil. -/
theorem ersatz_monoton_wochen {w w' : Nat} (h : w ≤ w') : anteilProzent w ≤ anteilProzent w' := by
  unfold anteilProzent
  repeat' split
  all_goals omega

/-- § 13j Abs 1 Z 2: Der Anspruch ist nie höher als 70% der Vergütung derselben Tage. -/
theorem ersatz_hoechstens_siebzig_prozent (j s m : Nat) (f : Ersatzfall) (x : Nat) (h : ersatzCent j s m f = some x) :
    100 * x ≤ 70 * verguetungCent s m f.tageOhneRefundierung + 50 := by
  have ha : anteilProzent f.anwartschaftswochen ≤ 100 := by
    unfold anteilProzent
    repeat' split
    all_goals omega
  unfold ersatzCent at h
  split at h
  · simp at h
  replace h := Option.some.inj h
  subst h
  split
  · have hb : verguetungCent s m f.tageOhneRefundierung * 70 * anteilProzent f.anwartschaftswochen ≤
        verguetungCent s m f.tageOhneRefundierung * 70 * 100 := Nat.mul_le_mul_left _ ha
    omega
  · omega

/-- Ein Arbeitnehmer, dessen Arbeitsverhältnis Mitte Dezember 2025 endete: 18 Euro, 39 Stunden, vier Tage ohne Refundierung. -/
def beispielErsatzfall : Ersatzfall :=
  { beendetVorOderWaehrend := true, anderesFeiertagsentgelt := false, anwartschaftswochen := 26, tageOhneRefundierung := 4 }

/-- Beispiele (Grenzen auf beiden Seiten): 26 Wochen geben 471,74 Euro, 25 Wochen 353,81, 20 Wochen 353,81, 19 Wochen 235,87, 14 Wochen 235,87, 13 Wochen nichts; mit anderem Feiertagsentgelt nichts. -/
theorem beispiel_ersatz_winterfeiertage :
    ersatzCent 2025 1800 2340 beispielErsatzfall = some 47174 ∧
    ersatzCent 2025 1800 2340 { beispielErsatzfall with anwartschaftswochen := 25 } = some 35381 ∧
    ersatzCent 2025 1800 2340 { beispielErsatzfall with anwartschaftswochen := 20 } = some 35381 ∧
    ersatzCent 2025 1800 2340 { beispielErsatzfall with anwartschaftswochen := 19 } = some 23587 ∧
    ersatzCent 2025 1800 2340 { beispielErsatzfall with anwartschaftswochen := 14 } = some 23587 ∧
    ersatzCent 2025 1800 2340 { beispielErsatzfall with anwartschaftswochen := 13 } = some 0 ∧
    ersatzCent 2025 1800 2340 { beispielErsatzfall with anderesFeiertagsentgelt := true } = some 0 ∧
    ersatzCent 2025 1800 2340 { beispielErsatzfall with beendetVorOderWaehrend := false } = some 0 ∧
    ersatzCent 2014 1800 2340 beispielErsatzfall = none := by
  decide

/-! ## § 13j Abs 2: Auszahlung und Verfall -/

/-- § 13j Abs 2: Der späteste Auszahlungstermin, der 15. März nach dem Winter. -/
def auszahlungBis (winterBeginn : Nat) : Datum := ⟨winterBeginn + 1, 3, 15⟩

/-- § 13j Abs 2 Satz 2: Ist der Anspruch am Tag `heute` verfallen? Drei Jahre nach dem Auszahlungstermin, ein freier letzter Tag wird verschoben (`Regel.zivilrecht`, Anwendung); `none` vor dem Winter 2015/16. -/
def verfallen (winterBeginn : Nat) (heute : Tag) (k : Fristkalender := argKalender) : Option Wertung :=
  if winterBeginn < giltAbWinter then none
  else
    let ende := Regel.zivilrecht.ende k (tagNr (winterBeginn + 4) 3 15)
    some (Wertung.nicht (ende.rechtzeitig heute))

/-- Beispiele: Für den Winter 2022/23 läuft die Frist bis 15. März 2026 (Sonntag), verschoben auf Montag, 16. März; am 16. ist der Anspruch nicht verfallen, am 17. schon. Vor 2015 keine Antwort. -/
theorem beispiel_verfall :
    verfallen 2022 (tagNr 2026 3 16) = some .nein ∧ verfallen 2022 (tagNr 2026 3 17) = some .ja ∧ verfallen 2014 (tagNr 2026 3 16) = none := by
  decide +kernel

end AustrianLawLean.BUAG.Winterfeiertage
