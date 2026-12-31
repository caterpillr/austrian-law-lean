import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tuberkulose: Meldepflicht nach § 3 TBG und Meldepflicht der Behandelnden nach § 11 Abs 1 TBG

Fassung: RIS, Tuberkulosegesetz (Gesetzesnummer 10010326), geltende Fassung vom 28. Dezember 2026. Bundesgesetz vom
14. März 1968, BGBl. Nr. 127/1968 (Inkrafttreten 1. Juli 1968 nach den Schlussbestimmungen des RIS-Textes); spätere Änderungen
aus den Jahren 1973 bis 2020 sind in der Gesamtfassung eingearbeitet. Dokumentnummer von § 3: `NOR40185409`, Fassung ab 31. Juli 2016 (die Fassung davor ist nicht gelesen).
Weitere Dokumentnummer: § 11 (`NOR40185417`), Fassung ab 31. Juli 2016 (die Fassung davor ist nicht gelesen).

Zitat (wörtlich, RIS):
* **§ 3 TBG:** „Meldepflichtig im Sinn dieses Bundesgesetzes sind: 1. jede Tuberkuloseerkrankung gemäß § 1 Abs. 2 und 3;
  2. ein Krankheitsverdacht (§ 1 Abs. 4), wenn sich die krankheitsverdächtige Person der endgültigen diagnostischen Abklärung
  entzieht; 3. jeder Todesfall, wenn anlässlich der Totenbeschau oder Obduktion festgestellt wurde, dass im Zeitpunkt des Todes
  eine Erkrankung nach Z 1 bestanden hatte; […] 4. jeder positive Nachweis eines Tuberkuloseerregers.“
* **§ 11 Abs 1 TBG:** „Behandelnde Ärzte und Krankenanstalten haben der Bezirksverwaltungsbehörde – unbeschadet der Meldepflicht
  nach §§ 3f – diejenigen Personen zu melden, die sich wegen einer Erkrankung oder eines Krankheitsverdachts an Tuberkulose in ihrer
  Behandlung befinden oder sich ihrer Behandlung bzw. diagnostischen Abklärung entzogen haben.“

Rechtsprechung: Der OGH (9 Ob 24/21a, ECLI JJT_20211020_OGH0002_0090OB00024_21A0000_000; ebenso 5 Ob 138/21m,
7 Ob 122/21y, 7 Ob 77/21f) gibt das Erkenntnis des VfGH vom 10. März 2021, G 380/2020, wieder: § 7 Abs 1a zweiter Satz EpiG
(BGBl. I Nr. 63/2016) wurde als verfassungswidrig aufgehoben. Der Verweis auf den zweiten Abschnitt des TBG (Anhaltung, §§ 13 bis 20)
war nach dem VfGH nicht bestimmt genug. Das betrifft die Anhaltung, nicht die Meldepflicht des § 3; das Modell nimmt die Entscheidung
nicht auf.

Lesart: „Krankheitsverdacht“ (Z 2) ist eine Tatsache des Befunds (Verdacht nach § 1 Abs 4), die das Modell nicht selbst prüft.
Die Meldefrist steht nicht in § 3. § 5 Abs 1 TBG (`NOR40185411`, Fassung ab 31. Juli 2016) nennt drei Tage, § 1 der
Tuberkulosegesetz-Meldeverordnung (`NOR40192285`, ab 1. Mai 2017) ebenso; siehe das Modul `TBG.Meldeverordnung`.


## Geltungsbeginn

Das Modell gilt für § 3 in der Fassung ab 31. Juli 2016 (`NOR40185409`). Das Gesetz selbst ist seit 1. Juli 1968 in Kraft;
die Teil-Inkrafttretungen zu § 54 (2002, 2014, 2016, 2020) sind nur im Text gesehen, nicht geprüft. Für Befunde vor dem 31. Juli
2016 gibt `meldepflichtigZu` `offen`: die frühere Fassung von § 3 ist nicht gelesen.

## Befunde

* **Ein Verdacht allein löst die Meldung nach § 3 nicht aus.** Z 2 verlangt den Verdacht und das Entziehen
  (`verdacht_ohne_entzug_nicht_meldepflichtig`). Wer wegen eines Verdachts in Behandlung ist, muss aber von den Behandelnden
  nach § 11 Abs 1 gemeldet werden (`behandlerMeldet`).
* **Ein Erregernachweis genügt allein.** Z 4 braucht keine Erkrankung und keinen Verdacht (`erreger_allein_meldepflichtig`).
* **Ohne jeden Anlass keine Meldung** (`ohne_anlass_keine_meldung`).

## Nicht modelliert

* **Erkrankung nach § 1 Abs 2 und 3** (Ansteckungsfähigkeit, Behandlungsbedürftigkeit): Tatsache der Eingabe, nicht geprüft.
* **Todesfall (Z 3)**: die Feststellung bei Totenbeschau oder Obduktion ist Tatsache der Eingabe.
* **§§ 2, 4 bis 10, 11 Abs 2, 11a bis 15, 16 bis 20** (Behandlungspflicht, ärztliche Meldung, Überwachung, Verschwiegenheit, zweiter Abschnitt: Anhaltung,
  Fristen des Gerichts): nicht modelliert; § 4 (Meldung durch den Arzt, Labor, Tierärzte) und § 5 (Adressat, Form, Frist) sind
  im Text gesehen, nicht gerechnet.
* **§ 35** (Reisekosten für Untersuchungen nach §§ 6, 7, 23, mit einer Frist): nicht gerechnet.
* **§ 48** (Strafbestimmung für Verletzungen der Meldepflichten, Geldstrafe): im Text gesehen, nicht gerechnet. Die Fristen des § 15 Abs 1 (‚möglichst binnen zwei Wochen‘) und Abs 4 (‚innerhalb von sieben Tagen
  schriftlich auszufertigen‘) sind nach dem Gesamttext Ordnungsvorschriften ohne Rechtsfolge; daraus folgt kein Ausschluss
  (Wortlaut des § 15 nicht gegen das RIS geprüft, nur gelesen).
* **§§ 22 bis 28, 37 ff., 45 ff., 49 bis 56** (Kosten, Entschädigung, Kostentragung, Zuständigkeit, Vollziehung): nur die
  Überschriften gesehen, nicht gelesen.
* **Zeitgrenzen**: Das Modell gilt für die Fassung ab 31. Juli 2016 (`NOR40185409`). Zu Befunden vor diesem Tag wird nichts gesagt;
  die frühere Fassung von § 3 ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 11 Abs 1 TBG | `meldepflichtig`, `behandlerMeldet`, `erreger_allein_meldepflichtig`

namespace AustrianLawLean.TBG.Tuberkulose

open AustrianLawLean.Grundlagen

/-- Der Befund, auf den § 3 TBG Z 1 bis 4 angewandt wird. Alle Felder sind Tatsachen (Pflichtfelder, keine Voreinstellung). -/
structure Befund where
  /-- Z 1: Tuberkuloseerkrankung nach § 1 Abs 2 oder 3. -/
  erkrankung : Bool
  /-- Z 2: Krankheitsverdacht nach § 1 Abs 4. -/
  verdacht : Bool
  /-- Z 2: die Person entzieht sich der endgültigen diagnostischen Abklärung. -/
  entzieht : Bool
  /-- Z 3: Todesfall, bei dem eine Erkrankung nach Z 1 im Zeitpunkt des Todes festgestellt wurde. -/
  todesfallMitErkrankung : Bool
  /-- Z 4: positiver Nachweis eines Tuberkuloseerregers. -/
  erregerNachweis : Bool

/-- Ab wann die Fassung von § 3 gilt (`NOR40185409`, 31. Juli 2016). -/
def geltungsbeginn : AustrianLawLean.Grundlagen.Datum := ⟨2016, 7, 31⟩

/-- § 3 TBG: meldepflichtig, wenn einer der vier Tatbestände erfüllt ist; der Verdacht zählt nur mit Entziehen (Z 2). -/
def meldepflichtig (b : Befund) : Bool :=
  b.erkrankung || (b.verdacht && b.entzieht) || b.todesfallMitErkrankung || b.erregerNachweis

/-- Ob der Befund am Tag `tag` nach der Fassung ab 31. Juli 2016 zu beurteilen ist; davor `offen`. -/
def meldepflichtigZu (tag : Datum) (b : Befund) : Wertung.Wertung :=
  if !Datum.le geltungsbeginn tag then .offen else AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool (meldepflichtig b)

/-- § 11 Abs 1 TBG: Behandelnde Ärzte und Krankenanstalten melden, wer wegen einer Erkrankung oder eines Krankheitsverdachts in
ihrer Behandlung ist oder sich ihrer Behandlung bzw. diagnostischen Abklärung entzogen hat. Für Tage vor dem 31. Juli 2016 `offen`
(frühere Fassung nicht gelesen). `erkrankung`, `verdacht`: die Person ist deswegen in Behandlung. -/
def behandlerMeldet (tag : Datum) (erkrankung verdacht entzogen : Bool) : Wertung.Wertung :=
  if !Datum.le geltungsbeginn tag then .offen
  else AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool (erkrankung || verdacht || entzogen)

/-- § 11 Abs 1: Der Verdacht genügt bei Behandlung; ohne Erkrankung, Verdacht und Entziehen keine Meldung; davor offen. -/
theorem behandlerMeldet_grenzen :
    behandlerMeldet ⟨2027, 1, 1⟩ false true false = .ja ∧ behandlerMeldet ⟨2027, 1, 1⟩ false false false = .nein ∧
    behandlerMeldet ⟨2016, 7, 31⟩ false false true = .ja ∧ behandlerMeldet ⟨2016, 7, 30⟩ false true false = .offen := by
  decide

/-- § 3 Z 2: Verdacht ohne Entziehen ist nicht meldepflichtig (Beispiel, Verdacht mit Abklärung). -/
theorem verdacht_ohne_entzug_nicht_meldepflichtig :
    meldepflichtig { erkrankung := false, verdacht := true, entzieht := false,
                     todesfallMitErkrankung := false, erregerNachweis := false } = false := by
  decide

/-- § 3 Z 2: Verdacht und Entziehen zusammen sind meldepflichtig (Beispiel). -/
theorem verdacht_mit_entzug_meldepflichtig :
    meldepflichtig { erkrankung := false, verdacht := true, entzieht := true,
                     todesfallMitErkrankung := false, erregerNachweis := false } = true := by
  decide

/-- § 3 Z 4: ein Erregernachweis allein macht meldepflichtig, auch ohne Erkrankung und ohne Verdacht. -/
theorem erreger_allein_meldepflichtig :
    ∀ b : Befund, b.erregerNachweis = true → meldepflichtig b = true := by
  intro b h
  simp [meldepflichtig, h]

/-- § 3: Ohne Tatbestand der Z 1 bis 4 gibt es keine Meldung. -/
theorem ohne_anlass_keine_meldung :
    ∀ b : Befund, b.erkrankung = false → b.verdacht = false → b.todesfallMitErkrankung = false →
      b.erregerNachweis = false → meldepflichtig b = false := by
  intro b h1 h2 h3 h4
  simp [meldepflichtig, h1, h2, h3, h4]

/-- Vor der Fassung ab 31. Juli 2016 ist das Ergebnis offen, danach gilt die Regel (Grenze auf beiden Seiten). -/
theorem meldepflichtig_fassung_grenze :
    meldepflichtigZu ⟨2016, 7, 30⟩ ⟨true, false, false, false, false⟩ = .offen ∧
    meldepflichtigZu ⟨2016, 7, 31⟩ ⟨true, false, false, false, false⟩ = .ja := by
  decide

end AustrianLawLean.TBG.Tuberkulose
