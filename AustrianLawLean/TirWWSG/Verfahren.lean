import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tirol, Wald- und Weideservitutengesetz: UVP bei der Trennung von Wald und Weide, Planeinsicht und Strafe (§§ 38a, 38b, 38d, 38f, 43, 48, 56)

Wald- und Weideservitutengesetz (Tirol), Wortlaut aus dem RIS, abgerufen am 30. Dezember 2026 (Gesetzesnummer 20000116), CC BY 4.0.

§ 38a Abs 3: „Vor Erlassung eines Plans zur Trennung von Wald und Weide ist im Rahmen von Neuregulierungs- und Regulierungsverfahren
bei Rodungen mit einer zusammenhängenden Fläche von mehr als 20 ha zur Schaffung reiner Weide eine Umweltverträglichkeitsprüfung
durchzuführen.“

§ 38b Abs 2 Satz 1 und 2: „Der Landesumweltanwalt kann innerhalb von sechs Wochen ab Zustellung die Feststellung beantragen, ob für den
Plan zur Trennung von Wald und Weide eine Umweltverträglichkeitsprüfung nach diesem Gesetz durchzuführen ist. Die Behörde hat über
diesen Antrag innerhalb von drei Monaten mit Bescheid zu entscheiden.“

§ 38b Abs 3: „Die Behörde hat Entscheidungen nach Abs. 2 unverzüglich nach ihrer Erlassung für die Dauer von mindestens vier Wochen
auf der Internetseite des Landes Tirol zu verlautbaren.“

§ 38d Abs 2 Satz 1: „Die Unterlagen nach Abs. 1 sind von der Behörde unverzüglich für mindestens sechs Wochen auf der Internetseite
des Landes Tirol zu verlautbaren.“ § 38d Abs 3: Der Hinweis an der Amtstafel ist „für die Dauer von sechs Wochen“ bekannt zu machen.

§ 38f Abs 4: Der Bescheid ist „mindestens sechs Wochen auf der Internetseite des Landes Tirol zu verlautbaren“.

§ 43: Ist eine Veröffentlichung im Internet aus technischen Gründen nicht möglich, sind die Unterlagen „mindestens zwei Wochen lang
zur öffentlichen Einsicht bei der Behörde bereitzuhalten“; der Hinweis an der Amtstafel steht „für die Dauer von zwei Wochen“.

§ 48 Abs 4 Satz 3: „Der Bescheid gilt gegenüber anerkannten Umweltorganisationen zwei Wochen nach Beginn der Verlautbarung (§ 38b
Abs. 3) als zugestellt.“

§ 48 Abs 7: Eine anerkannte Umweltorganisation (und eine ausländische bei Vorliegen der Voraussetzungen nach Abs 8) ist berechtigt,
die Einhaltung der Umweltvorschriften geltend zu machen, „sofern sie im Verfahren zur Durchführung einer
Umweltverträglichkeitsprüfung während der Veröffentlichungsfrist nach § 38d Abs. 2 eine schriftliche Stellungnahme abgeben oder die
Verfahrensbeteiligung verlangen.“

§ 48 Abs 8: Die ausländische Organisation ist zu beteiligen, a) sofern der ausländische Staat nach § 38e benachrichtigt ist,
b) sofern das Vorhaben voraussichtlich auf den Teil seiner Umwelt wirkt, für den sie eintritt, c) sofern sie sich dort am
Bewilligungsverfahren beteiligen könnte, „und d) soweit die Umweltorganisation während der Veröffentlichungsfrist nach § 38d Abs. 2
schriftlich Einwendungen erhoben hat.“

§ 48 Abs 10: Ist eine Umweltverträglichkeitsprüfung durchzuführen, sind die Standortgemeinde, der Landesumweltanwalt, anerkannte
Umweltorganisationen sowie ausländische „bei Vorliegen der Voraussetzungen nach Abs. 8 lit. a bis c“ berechtigt, „gegen einen Bescheid
nach § 16 Beschwerde beim Landesverwaltungsgericht zu erheben.“

§ 56 Abs 1: Die Verwaltungsübertretung ist „mit einer Geldstrafe bis zu 3.000,– Euro zu bestrafen.“

Art III Abs 3 des Gesetzes LGBl Nr 41/2026: ‚§ 16 Abs. 1, § 22 Abs. 1, die §§ 38a bis § 38g, § 46 Abs. 2 und § 48 Abs. 4 bis 11 des
Wald- und Weideservitutengesetzes in der Fassung des Art. II sind auf die im Zeitpunkt des Inkrafttretens dieses Gesetzes
eingeleiteten Verfahren nach dem Wald- und Weideservitutengesetz nicht anzuwenden.‘ (LGBl Tirol Nr 41/2026, kundgemacht am 22. Mai
2026, `LGBLA_TI_20260522_41`.)

Fassung: §§ 38a (`LTI40054431`), 38b (`LTI40054432`), 38d (`LTI40054443`), 38f (`LTI40054445`), 43 (`LTI40054434`), 48
(`LTI40054437`), 56 (`LTI40054440`); Gesetzesnummer `20000116`.

## Geltungsbeginn

Die modellierten Fassungen gelten seit dem 23. Mai 2026 (LGBl Nr 41/2026, Art III Abs 1). Auf Verfahren, die vor diesem Tag
eingeleitet waren, sind die §§ 38a bis 38g und § 48 Abs 4 bis 11 nicht anzuwenden (Art III Abs 3): die Funktionen dazu antworten dann
`none` (für solche Verfahren gelten §§ 38a und 38b in der Fassung LGBl Nr 138/2019, nicht modelliert). § 43 (Planeinsicht) und § 56 sind
von dieser Übergangsregel nicht erfasst; § 56 Abs 1 lautet seit dem 1. Mai 2017 (LGBl Nr 32/2017, `LTI40039727`) gleich.

## Rechtsprechung

Siehe die Suche im Bericht `reviews/2026-12-31-servituten-fristen-tir-vlbg.md`.

## Annahmen

* Die Fristen vor der Agrarbehörde werden nach § 33 Abs 2 AVG verschoben (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember).
* Die Zustellfiktion des § 48 Abs 4 (zwei Wochen nach Beginn der Verlautbarung) ist ein bloßer Zeitablauf, an dem die Beschwerdefrist
  hängt; ob das Ende verschoben wird, sagt der Text nicht: das Ergebnis ist die Spanne (Lesart).
* Als Tag der Einleitung des Verfahrens gilt die Eingabe `eingeleitet`; wann ein Verfahren eingeleitet ist (§ 39), prüft das Modell
  nicht.
* „mehr als 20 ha“: die Fläche steht in Quadratmetern (20 ha = 200.000 m²); nur zusammenhängende Flächen der Rodung zur Schaffung
  reiner Weide zählen.
* § 48 Abs 10 nennt nur die dort angeführten Beschwerdeberechtigten; für die Eigentümer (Parteien nach Abs 1) sagt Abs 10 nichts.

## Spannungen

### §§ 38b und 38f verweisen auf Paragraphen, die es nicht gibt
* **Art:** Verweisfehler
* **Wortlaut:** § 38b Abs 1 nennt „§ 17a Abs. 2 lit. a bis d“, § 38f Abs 4 „§ 17b Abs. 4“ und „§ 17e“; das Gesetz hat keine §§ 17a bis
  17e. Die Kundmachung LGBl Nr 41/2026 (Art II) enthält die Verweise ebenso, auch in § 48 Abs 4 Satz 2 und 3 („§ 17b Abs. 2“ und
  „§ 17b Abs. 3“); in § 48 Abs 4 hat das RIS in der konsolidierten Fassung auf § 38b berichtigt.
* **Rechtsprechung:** Keine gefunden.
* **Modell:** Gerechnet sind die offenbar gemeinten Stellen (§ 38a Abs 2 lit a bis d, § 38b Abs 4, § 38e); siehe
  `site/fehler/tir-wwsg-38b-38f-verweise-17a.md`.

### Feststellung „keine UVP“ und Unionsrecht
* **Art:** Unionsrecht
* **Wortlaut:** Gegen die Feststellung, dass keine Umweltverträglichkeitsprüfung durchzuführen ist, geben die zitierten Absätze Nachbarn und
  anderen Einzelnen kein eigenes Recht.
* **Rechtsprechung:** EuGH 16. April 2015, C-570/13, Gruber: Art 11 RL 2011/92/EU steht einer nationalen Regelung entgegen, nach der eine
  solche Feststellung Nachbarn bindet, die zur betroffenen Öffentlichkeit gehören und die nationalen Kriterien (ausreichendes Interesse
  oder Rechtsverletzung) erfüllen, aber von der Anfechtung ausgeschlossen sind; das Urteil erging auf Vorlage des VwGH.
* **Modell:** Nicht entschieden; die Funktionen sagen nur, was die zitierten Absätze nennen, und nichts über ein Recht aus dem
  Unionsrecht.

## Befunde

* **Eine ausländische Umweltorganisation ohne Einwendungen in der Veröffentlichungsfrist wird nicht beteiligt, darf aber Beschwerde
  erheben** (`tir_auslaendisch_ohne_einwendung`): § 48 Abs 8 verlangt für die Beteiligung die lit a bis d, § 48 Abs 10 für die
  Beschwerde nur die lit a bis c.
* **Die Verlautbarung des UVP-Feststellungsbescheids dauert mindestens vier Wochen, die Zustellfiktion greift nach zwei**
  (`tir_zustellfiktion_vor_ende`).

## Nicht modelliert

* § 38a Abs 1, 2 und 4 (Schritte, Ziel, Änderungen), § 38b Abs 1 und 4, § 38c (Inhalt der Erklärung), § 38d Abs 1, § 38e
  (grenzüberschreitende Konsultation), § 38f Abs 1 bis 3.
* § 48 Abs 1 bis 3, 5, 6, 9 und 11 (Parteistellung), § 48 Abs 10 letzte Sätze (missbräuchliche neue Einwendungen, unionsrechtliche
  Beschränkung der Beschwerden von Organisationen).
* § 56 Abs 2 und 3 und die Verjährung der Strafbarkeit nach § 31 VStG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38a, 38b, 38d, 38f, 43, 48 und 56 Wald- und Weideservitutengesetz (Tirol): UVP-Schwelle, Fristen, Verlautbarung, Zustellfiktion, Beschwerde und Strafe | `tir_auslaendisch_ohne_einwendung`, `tir_zustellfiktion_vor_ende`

namespace AustrianLawLean.TirWWSG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder)

/-- Beginn der modellierten Fassung (LGBl Nr 41/2026).
@nicht-modelliert p38a/abs1: Schritte der Prüfung; kein Maßstab in Zahlen.
@nicht-modelliert p38a/abs2: Aufgabe der Prüfung.
@nicht-modelliert p38b/abs1: Information der Behörden, des Landesumweltanwalts und der Gemeinde; Verfahrenshandlung.
@nicht-modelliert p38b/abs4: Begriff der mitwirkenden Behörden.
@nicht-modelliert p38b/abs2/satz3-6: Feststellung von Amts wegen, Kriterien, Begründung.
@nicht-modelliert p38d/abs1: Übermittlung der Ausfertigungen.
@nicht-modelliert p38d/abs2/lita: Inhalt des Hinweises.
@nicht-modelliert p38d/abs2/litb: Inhalt des Hinweises.
@nicht-modelliert p38d/abs2/litc: Inhalt des Hinweises.
@nicht-modelliert p38d/abs2/litd: Inhalt des Hinweises.
@nicht-modelliert p38d/abs2/lite: Inhalt des Hinweises.
@nicht-modelliert p38d/abs2/litf: Inhalt des Hinweises.
@nicht-modelliert p38d/abs2/litg: Inhalt des Hinweises.
@nicht-modelliert p38d/abs2/satz2-5: Einsicht bei technischer Unmöglichkeit, Stellungnahmen, Inhalt des Hinweises.
@nicht-modelliert p38f/abs1: Abwägung; kein Maßstab in Zahlen.
@nicht-modelliert p38f/abs2: Berücksichtigung; kein Maßstab in Zahlen.
@nicht-modelliert p38f/abs3: Inhalt des Bescheides.
@nicht-modelliert p48/abs1: Parteistellung der Eigentümer.
@nicht-modelliert p48/abs2: Parteistellung weiterer Personen.
@nicht-modelliert p48/abs3: Andere Beteiligte ohne Rechtsmittel.
@nicht-modelliert p48/abs5: Parteien im UVP-Verfahren.
@nicht-modelliert p48/abs6: Subjektive Rechte des Landesumweltanwalts und der Gemeinde.
@nicht-modelliert p48/abs9: Begriff der anerkannten Umweltorganisation.
@nicht-modelliert p48/abs11: Sinngemäße Geltung für die Schaffung von Reinweide; die Funktionen zu § 48 unterscheiden die Verfahrensarten nicht.
@nicht-modelliert p56/abs2: Verwendung der Geldstrafen.
@nicht-modelliert p56/abs3: Privatrechtliche Ansprüche im Straferkenntnis. -/
def fassungBeginn : Datum := ⟨2026, 5, 23⟩

/-- Art III Abs 3 LGBl Nr 41/2026: Die §§ 38a bis 38g und § 48 Abs 4 bis 11 in der neuen Fassung gelten nur für Verfahren, die am
23. Mai 2026 oder später eingeleitet werden (`eingeleitet`: Tag der Einleitung). -/
def neuesRecht (eingeleitet : Datum) : Bool := Datum.le fassungBeginn eingeleitet

example : neuesRecht ⟨2026, 5, 22⟩ = false ∧ neuesRecht ⟨2026, 5, 23⟩ = true := by decide

/-- § 38a Abs 3: Braucht die Trennung von Wald und Weide eine Umweltverträglichkeitsprüfung? `rodungReineWeide`: Rodung zur
Schaffung reiner Weide in einem Neuregulierungs- oder Regulierungsverfahren oder, weil die §§ 38a bis 38f dafür sinngemäß gelten
(§ 38g), in einem Verfahren nach § 22 Abs 1; `flaecheQm`: zusammenhängende Fläche in Quadratmetern.
@key p38a/abs3 -/
def uvpPflichtig (eingeleitet : Datum) (rodungReineWeide : Bool) (flaecheQm : Nat) : Option Bool :=
  if neuesRecht eingeleitet then some (rodungReineWeide && decide (200000 < flaecheQm)) else none

/-- § 38a Abs 3: „mehr als 20 ha“: bei genau 20 ha noch nicht, bei einem Quadratmeter mehr schon; für ein älteres Verfahren keine
Antwort. @key p38a/abs3 -/
theorem tir_uvp_schwelle : uvpPflichtig ⟨2026, 6, 1⟩ true 200000 = some false ∧ uvpPflichtig ⟨2026, 6, 1⟩ true 200001 = some true ∧
    uvpPflichtig ⟨2026, 6, 1⟩ false 1000000 = some false ∧ uvpPflichtig ⟨2026, 5, 22⟩ true 1000000 = none := by decide

/-- § 38a Abs 3: Größer ist nie weniger prüfpflichtig. @key p38a/abs3 -/
theorem tir_uvp_monoton (t : Datum) (r : Bool) (a b : Nat) (h : a ≤ b) (ha : uvpPflichtig t r a = some true) :
    uvpPflichtig t r b = some true := by
  unfold uvpPflichtig at ha ⊢
  split at ha
  · rename_i hn
    simp [hn] at ha ⊢; exact ⟨ha.1, by omega⟩
  · simp at ha

/-- § 38a Abs 4: Braucht eine Änderung oder Erweiterung eines erlassenen, durchgeführten oder in Durchführung befindlichen
Trennungsplans eine Umweltverträglichkeitsprüfung? Nur, wenn die Änderung den Schwellenwert des Abs 3 („mehr als 20 ha“) erfüllt.
`eingeleitet`, `rodungReineWeide`, `flaecheQm` (Fläche der Änderung) wie bei `uvpPflichtig`. @key p38a/abs4 -/
def aenderungUvpPflichtig (eingeleitet : Datum) (rodungReineWeide : Bool) (flaecheQm : Nat) : Option Bool :=
  uvpPflichtig eingeleitet rodungReineWeide flaecheQm

/-- § 38a Abs 4: Grenzfälle. -/
theorem tir_aenderung_schwelle : aenderungUvpPflichtig ⟨2026, 6, 1⟩ true 200000 = some false ∧
    aenderungUvpPflichtig ⟨2026, 6, 1⟩ true 200001 = some true ∧ aenderungUvpPflichtig ⟨2026, 6, 1⟩ false 1000000 = some false ∧
    aenderungUvpPflichtig ⟨2026, 5, 22⟩ true 1000000 = none := by decide

/-- § 38b Abs 2 Satz 1: Ende der sechs Wochen (42 Tage) ab Zustellung für den Antrag des Landesumweltanwalts, verschoben nach § 33
Abs 2 AVG. `none` vor dem 23. Mai 2026 (eine Zustellung davor gehört zu einem älteren Verfahren; bei einem älteren Verfahren mit
späterer Zustellung ist die Funktion nicht anzuwenden, siehe `neuesRecht`). @key p38b/abs2/satz1 -/
def antragEnde (eingeleitet zustellung : Datum) : Option Datum :=
  if !neuesRecht eingeleitet || Datum.lt zustellung fassungBeginn then none else some (Fristende.fristendeAvg33 (zustellung.plusTage 42))

/-- § 38b Abs 2 Satz 1: Ist der Antrag noch in der Frist? `antrag`: Tag der Einbringung oder, bei Zusendung mit der Post, der
Postaufgabe (§ 33 Abs 3 AVG, Postlauf zählt nicht). Ein Antrag vor der Zustellung wird nicht beurteilt. -/
def antragRechtzeitig (eingeleitet zustellung antrag : Datum) : Option Bool :=
  if Datum.lt antrag zustellung then none else (antragEnde eingeleitet zustellung).map fun e => Datum.le antrag e

/-- § 38b Abs 2 Satz 2: Ende der drei Monate, in denen die Behörde über den Antrag (Einlangen `einlangen`) entscheiden muss. Ob sich dieses Ende
einer Frist der Behörde am Wochenende verschiebt, bleibt offen (Spanne). @key p38b/abs2/satz2 -/
def entscheidungEnde (eingeleitet einlangen : Datum) : Option Fristende.Ende :=
  if !neuesRecht eingeleitet || Datum.lt einlangen fassungBeginn then none else
  let r := einlangen.plusMonate 3
  some (Fristende.Ende.aus r.toTag (Fristende.fristendeAvg33 r).toTag)

/-- § 38b Abs 2 (Verfahren vom 25. Mai 2026): Zustellung am 1. Juni 2026: sechs Wochen später ist der 13. Juli (Montag). Zustellung
am 6. Juni 2026 (Samstag): rechnerisch 18. Juli (Samstag), verschoben auf den 20. Juli. Die drei Monate ab dem 1. Juni enden am
1. September. Für ein am 22. Mai eingeleitetes Verfahren keine Antwort. -/
theorem tir_uvp_antragsfrist :
    antragEnde ⟨2026, 5, 25⟩ ⟨2026, 6, 1⟩ = some ⟨2026, 7, 13⟩ ∧
    antragRechtzeitig ⟨2026, 5, 25⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 13⟩ = some true ∧
    antragRechtzeitig ⟨2026, 5, 25⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 14⟩ = some false ∧
    antragEnde ⟨2026, 5, 25⟩ ⟨2026, 6, 6⟩ = some ⟨2026, 7, 20⟩ ∧
    entscheidungEnde ⟨2026, 5, 25⟩ ⟨2026, 6, 1⟩ = some (.am (Datum.toTag ⟨2026, 9, 1⟩)) ∧ antragEnde ⟨2026, 5, 22⟩ ⟨2026, 6, 1⟩ = none ∧
    antragRechtzeitig ⟨2026, 5, 25⟩ ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = none := by
  decide +kernel

/-- Die Verlautbarungen mit Mindestdauer. -/
inductive Verlautbarung where
  /-- § 38b Abs 3: Entscheidung über die UVP-Pflicht. -/
  | uvpEntscheidung
  /-- § 38d Abs 2: Umweltverträglichkeitserklärung und Planentwurf. -/
  | uvpUnterlagen
  /-- § 38d Abs 3 (und § 38f Abs 4): Hinweis an der Amtstafel im UVP-Verfahren; der Hinweis nach § 43 ist `planAmtstafelHinweis`. -/
  | amtstafelHinweis
  /-- § 38f Abs 4: Bescheid über die Trennung. -/
  | trennungsBescheid
  /-- § 43: Einsicht bei der Behörde, wenn das Internet technisch nicht möglich ist. -/
  | planEinsicht
  /-- § 43: Hinweis an der Amtstafel auf die Verlautbarung von Plan, Anhang oder Provisorium. -/
  | planAmtstafelHinweis
  deriving DecidableEq, Repr

/-- § 38b Abs 3, § 38d Abs 2 und 3, § 38f Abs 4 und § 43: die Mindestdauer in Tagen. @key p38b/abs3 @key p38d/abs2/satz1
@key p38d/abs3 @key p38f/abs4 @key p43 -/
def mindestTage : Verlautbarung → Nat
  | .uvpEntscheidung => 28
  | .uvpUnterlagen => 42
  | .amtstafelHinweis => 42
  | .trennungsBescheid => 42
  | .planEinsicht => 14
  | .planAmtstafelHinweis => 14

/-- § 38b Abs 3 und Gleiches: Reicht eine Verlautbarung von `tage` Tagen? -/
def dauerAusreichend (eingeleitet : Datum) (v : Verlautbarung) (tage : Nat) : Option Bool :=
  if v = .planEinsicht ∨ v = .planAmtstafelHinweis ∨ neuesRecht eingeleitet then some (decide (mindestTage v ≤ tage)) else none

/-- Die Mindestdauern, jeweils mit dem letzten zu kurzen und dem ersten ausreichenden Tag; in einem älteren Verfahren antwortet nur
§ 43 (nicht von Art III Abs 3 erfasst). -/
example : dauerAusreichend ⟨2026, 6, 1⟩ .uvpEntscheidung 27 = some false ∧ dauerAusreichend ⟨2026, 6, 1⟩ .uvpEntscheidung 28 = some true ∧
    dauerAusreichend ⟨2026, 6, 1⟩ .uvpUnterlagen 41 = some false ∧ dauerAusreichend ⟨2026, 6, 1⟩ .uvpUnterlagen 42 = some true ∧
    dauerAusreichend ⟨2026, 6, 1⟩ .amtstafelHinweis 42 = some true ∧ dauerAusreichend ⟨2026, 6, 1⟩ .trennungsBescheid 42 = some true ∧
    dauerAusreichend ⟨2026, 6, 1⟩ .planEinsicht 13 = some false ∧ dauerAusreichend ⟨2026, 6, 1⟩ .planEinsicht 14 = some true ∧
    dauerAusreichend ⟨2026, 5, 22⟩ .trennungsBescheid 42 = none ∧ dauerAusreichend ⟨2026, 5, 22⟩ .planEinsicht 14 = some true ∧
    dauerAusreichend ⟨2026, 5, 22⟩ .planAmtstafelHinweis 13 = some false ∧ dauerAusreichend ⟨2026, 5, 22⟩ .planAmtstafelHinweis 14 = some true := by
  decide

/-- § 48 Abs 4 Satz 3 und Abs 10: Ab wann gilt der Bescheid anerkannten Umweltorganisationen als zugestellt: zwei Wochen (14 Tage)
nach Beginn der Verlautbarung; ob ein Ende am Wochenende rückt, sagt der Text nicht (Spanne). `none` vor dem 23. Mai 2026.
@key p48/abs4/satz3 -/
def alsZugestellt (eingeleitet beginn : Datum) : Option Fristende.Ende :=
  if !neuesRecht eingeleitet || Datum.lt beginn fassungBeginn then none else
  let r := beginn.plusTage 14
  some (Fristende.Ende.aus r.toTag (Fristende.fristendeAvg33 r).toTag)

/-- § 38b Abs 3 und § 48 Abs 4: Beginnt die Verlautbarung am 1. Juni 2026, gilt der Bescheid ab dem 15. Juni als zugestellt, während
sie noch mindestens bis zum Ablauf der vier Wochen laufen muss. Beginnt sie am 6. Juni 2026, ist das Ende der zwei Wochen ein Samstag:
offen zwischen dem 20. und dem 22. Juni. -/
theorem tir_zustellfiktion_vor_ende :
    alsZugestellt ⟨2026, 5, 25⟩ ⟨2026, 6, 1⟩ = some (.am (Datum.toTag ⟨2026, 6, 15⟩)) ∧ 14 < mindestTage .uvpEntscheidung ∧
    alsZugestellt ⟨2026, 5, 25⟩ ⟨2026, 6, 6⟩ = some (.offen (Datum.toTag ⟨2026, 6, 20⟩) (Datum.toTag ⟨2026, 6, 22⟩)) ∧
    alsZugestellt ⟨2026, 5, 22⟩ ⟨2026, 6, 1⟩ = none := by
  decide +kernel

/-- Wer im Verfahren nach der Umweltverträglichkeitsprüfung auftritt. -/
inductive Beteiligter where
  /-- Standortgemeinde. -/
  | standortgemeinde
  /-- Landesumweltanwalt. -/
  | landesumweltanwalt
  /-- Nach dem UVP-G 2000 für Tirol anerkannte Umweltorganisation. -/
  | anerkannteOrganisation
  /-- Umweltorganisation aus einem ausländischen Staat. -/
  | auslaendischeOrganisation
  /-- Jemand anderer, etwa der Eigentümer einer Liegenschaft. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 48 Abs 8 lit a bis d für eine ausländische Umweltorganisation. -/
structure Auslandsvoraussetzungen where
  /-- lit a: der ausländische Staat ist nach § 38e benachrichtigt. -/
  benachrichtigt : Wertung
  /-- lit b: voraussichtliche Auswirkungen auf den Teil seiner Umwelt, für den sie eintritt. -/
  betroffen : Wertung
  /-- lit c: sie könnte sich dort am Bewilligungsverfahren beteiligen. -/
  dortBeteiligungsfaehig : Wertung
  /-- lit d: schriftliche Einwendungen in der Veröffentlichungsfrist nach § 38d Abs 2. -/
  einwendungen : Wertung

/-- § 48 Abs 8 lit a bis c. -/
def bisC (v : Auslandsvoraussetzungen) : Wertung := und v.benachrichtigt (und v.betroffen v.dortBeteiligungsfaehig)

/-- § 48 Abs 8: Die ausländische Organisation ist zu beteiligen, wenn a bis d zutreffen. @key p48/abs8 -/
def auslandBeteiligung (v : Auslandsvoraussetzungen) : Wertung := und (bisC v) v.einwendungen

/-- § 48 Abs 7: Darf eine Umweltorganisation die Einhaltung der Umweltvorschriften geltend machen? Sie muss in der
Veröffentlichungsfrist des § 38d Abs 2 schriftlich Stellung genommen oder die Beteiligung verlangt haben (`rechtzeitig`); eine
ausländische braucht außerdem die Voraussetzungen des Abs 8. Für andere Personen sagt Abs 7 nichts (`none`). @key p48/abs7 -/
def darfGeltendMachen (eingeleitet : Datum) (wer : Beteiligter) (rechtzeitig : Wertung) (v : Auslandsvoraussetzungen) :
    Option Wertung :=
  if !neuesRecht eingeleitet then none else
  match wer with
  | .anerkannteOrganisation => some rechtzeitig
  | .auslaendischeOrganisation => some (und rechtzeitig (auslandBeteiligung v))
  | _ => none

/-- § 48 Abs 10: Darf gegen den Bescheid nach § 16 Beschwerde an das Landesverwaltungsgericht erhoben werden? Nur, wenn eine
Umweltverträglichkeitsprüfung durchzuführen ist (`uvp`; sonst sagt Abs 10 nichts, `none`). Die ausländische Organisation braucht nur
die lit a bis c. Für andere Personen sagt Abs 10 nichts (`none`). Die Beschränkung der Gründe (Schlussteil) ist nicht geprüft.
@key p48/abs10 -/
def beschwerdeberechtigt (eingeleitet : Datum) (uvp : Bool) (wer : Beteiligter) (v : Auslandsvoraussetzungen) : Option Wertung :=
  if neuesRecht eingeleitet && uvp then
    match wer with
    | .standortgemeinde => some .ja
    | .landesumweltanwalt => some .ja
    | .anerkannteOrganisation => some .ja
    | .auslaendischeOrganisation => some (bisC v)
    | .sonstige => none
  else none

/-- § 48 Abs 7, 8 und 10: Eine ausländische Organisation, die alle Voraussetzungen der lit a bis c erfüllt, aber in der
Veröffentlichungsfrist nichts eingewendet hat, wird nicht beteiligt und kann nichts geltend machen, darf aber Beschwerde erheben. -/
theorem tir_auslaendisch_ohne_einwendung :
    auslandBeteiligung ⟨.ja, .ja, .ja, .nein⟩ = .nein ∧
    darfGeltendMachen ⟨2026, 6, 1⟩ .auslaendischeOrganisation .nein ⟨.ja, .ja, .ja, .nein⟩ = some .nein ∧
    beschwerdeberechtigt ⟨2026, 6, 1⟩ true .auslaendischeOrganisation ⟨.ja, .ja, .ja, .nein⟩ = some .ja := by
  decide

/-- § 48 Abs 10: Ohne Umweltverträglichkeitsprüfung sagt der Absatz nichts; Eigentümer sind nicht angeführt; für ein älteres
Verfahren gilt die neue Fassung nicht. -/
example : beschwerdeberechtigt ⟨2026, 6, 1⟩ false .landesumweltanwalt ⟨.ja, .ja, .ja, .ja⟩ = none ∧
    beschwerdeberechtigt ⟨2026, 6, 1⟩ true .sonstige ⟨.ja, .ja, .ja, .ja⟩ = none ∧
    beschwerdeberechtigt ⟨2026, 6, 1⟩ true .standortgemeinde ⟨.nein, .nein, .nein, .nein⟩ = some .ja ∧
    beschwerdeberechtigt ⟨2026, 6, 1⟩ true .anerkannteOrganisation ⟨.nein, .nein, .nein, .nein⟩ = some .ja ∧
    beschwerdeberechtigt ⟨2026, 5, 22⟩ true .standortgemeinde ⟨.ja, .ja, .ja, .ja⟩ = none ∧
    darfGeltendMachen ⟨2026, 6, 1⟩ .anerkannteOrganisation .ja ⟨.nein, .nein, .nein, .nein⟩ = some .ja ∧
    darfGeltendMachen ⟨2026, 6, 1⟩ .standortgemeinde .ja ⟨.ja, .ja, .ja, .ja⟩ = none ∧
    darfGeltendMachen ⟨2026, 5, 22⟩ .anerkannteOrganisation .ja ⟨.ja, .ja, .ja, .ja⟩ = none ∧
    darfGeltendMachen ⟨2026, 6, 1⟩ .auslaendischeOrganisation .ja ⟨.ja, .ja, .ja, .ja⟩ = some .ja := by
  decide

/-- § 56 Abs 1: Höchstbetrag der Geldstrafe in Cent für eine der Übertretungen der lit a bis c (Zuwiderhandeln gegen Pläne oder
Regulierungsurkunden, Beschädigen oder Versetzen von Zeichen, Hindern der Organe) bei einer Tat ab dem 1. Mai 2017 (`none` davor).
Eine Mindeststrafe nennt der Text nicht. @key p56/abs1 -/
def hoechststrafeCent (tat : Datum) : Option Nat :=
  if Datum.lt tat ⟨2017, 5, 1⟩ then none else some 300000

/-- § 56 Abs 1: bis 3.000 Euro; vor dem 1. Mai 2017 keine Antwort. @key p56/abs1 -/
theorem tir_strafe_3000 :
    hoechststrafeCent ⟨2017, 5, 1⟩ = some 300000 ∧ hoechststrafeCent ⟨2026, 5, 22⟩ = some 300000 ∧
    hoechststrafeCent ⟨2027, 1, 1⟩ = some 300000 ∧ hoechststrafeCent ⟨2017, 4, 30⟩ = none := by
  decide

/-- § 48 Abs 4 Satz 1 und 2: Beschwerde gegen den Feststellungsbescheid nach § 38b Abs 2: der Landesumweltanwalt (er ist Partei) und
anerkannte Umweltorganisationen. Für andere sagt Abs 4 nichts (`none`); `none` auch für ein älteres Verfahren. @key p48/abs4/satz1
@key p48/abs4/satz2 -/
def beschwerdeFeststellung (eingeleitet : Datum) (wer : Beteiligter) : Option Wertung :=
  if !neuesRecht eingeleitet then none else
  match wer with
  | .landesumweltanwalt => some .ja
  | .anerkannteOrganisation => some .ja
  | _ => none

/-- § 48 Abs 4: Gemeinde und ausländische Organisation sind dort nicht genannt. -/
example : beschwerdeFeststellung ⟨2026, 6, 1⟩ .landesumweltanwalt = some .ja ∧
    beschwerdeFeststellung ⟨2026, 6, 1⟩ .anerkannteOrganisation = some .ja ∧
    beschwerdeFeststellung ⟨2026, 6, 1⟩ .standortgemeinde = none ∧
    beschwerdeFeststellung ⟨2026, 6, 1⟩ .auslaendischeOrganisation = none ∧
    beschwerdeFeststellung ⟨2026, 5, 22⟩ .landesumweltanwalt = none := by decide

/-- § 48 Abs 7: Wer die Beteiligung verlangt, aber nichts eingewendet hat, wird als ausländische Organisation trotzdem nicht beteiligt
(lit d) und kann nichts geltend machen. -/
example : darfGeltendMachen ⟨2026, 6, 1⟩ .auslaendischeOrganisation .ja ⟨.ja, .ja, .ja, .nein⟩ = some .nein := by decide

end AustrianLawLean.TirWWSG.Verfahren
