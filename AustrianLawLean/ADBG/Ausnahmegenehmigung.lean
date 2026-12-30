import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anti-Doping-Bundesgesetz 2021: Medizinische Ausnahmegenehmigung (§ 1 Abs 3, § 12)

Fassung: RIS, Anti-Doping-Bundesgesetz 2021 (Gesetzesnummer `20011421`), geltende Fassung am 30. Dezember 2026:
§ 1 (`NOR40229450`), § 12 (`NOR40229461`). RIS, CC BY 4.0.

§ 12 Abs 2 (Satz 1): „Die Entscheidung ist entsprechend den international anerkannten Standards in der Anti-Doping-Arbeit innerhalb von 21 Tagen ab Einlangen des vollständigen Antrages zu treffen und der Sportlerin bzw. dem Sportler schriftlich mitzuteilen.“

§ 1 Abs 3 (Satz 1): „Ein Verstoß gegen Anti-Doping-Regelungen gemäß Abs. 2 Z 1 bis 3 und 6 liegt nicht vor, soweit eine medizinische Ausnahmegenehmigung gemäß § 12 vorliegt oder nachträglich gewährt wird.“

## Geltungsbeginn

§ 12 und § 1 gelten seit 1. Jänner 2021 (§ 35 Abs 1), ohne spätere Änderung. Für Sachverhalte davor ist hier nichts gesagt: Die Funktionen mit Datum nehmen den Tag des Antrags oder der Behandlung und geben vor 2021 offen.

## Annahmen (Lesarten)

* **Nationaler Testpool:** § 12 Abs 1 spricht von der Sportlerin oder dem Sportler und von Mannschaftsmitgliedern, die dem Testpool angehören. Wer nicht angehört, stellt den Antrag erst im Zusammenhang mit einem eingeleiteten Dopingkontrollverfahren (Abs 5); auch der Notfall führt dann nicht zu einem früheren Antrag.
* **Wer den Antrag stellen muss:** § 12 Abs 1 verbindet „nicht dieser zuständig ist“ und „keine gültige Ausnahmegenehmigung“ mit „oder“; gelesen wird: Ein Antrag ist nur nötig, wenn weder der internationale Verband zuständig ist noch schon eine gültige Genehmigung vorliegt.
* **21 Tage:** Die Frist beginnt mit dem Einlangen des vollständigen Antrags; ein unvollständiger Antrag setzt sie nicht in Gang. Fällt das Ende auf einen freien Tag, ist offen, ob es rückt.
* **Kostenersatz:** 95 Euro ist der Betrag des Gesetzes. Er ändert sich ab 1. Jänner 2022 jährlich mit dem Verbraucherpreisindex; die geänderten Beträge stehen nicht im Text. Ab 2022 gibt das Modell deshalb nichts an.
* **Zehn Jahre Aufbewahrung:** Ab wann die zehn Jahre laufen, sagt der Text nicht; sie sind nicht gerechnet.

## Rechtsprechung

Gesucht am 30. Dezember 2026 im RIS: Justiz nach den Normen ADBG §§ 12, 20, 23, 24, 25 und nach Wörtern, VfGH, VwGH, BVwG und DSK nach ‚Anti-Doping‘; LVwG nicht. Zu § 12 wurde kein Rechtssatz gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 12 Abs 2 nennt „Gesundsheitsdaten“ und „längsten“ (Schreibfehler im Text). Die zwölf Monate sind als Höchstdauer gelesen.
* § 12 Abs 1 lässt offen, ob die Zugehörigkeit zum Testpool auch für eine Mannschaft als solche zählt.

* § 12 Abs 2 begrenzt die Aufbewahrung der Gesundheitsdaten mit zwölf Monaten nach Ablauf; § 6 Abs 13 verlangt für zur Rechtsverfolgung und Dokumentation verarbeitete Daten zehn Jahre. Wie sich beides verhält, sagt der Text nicht.

## Befunde

* Außerhalb des Nationalen Testpools kann man die Genehmigung nicht vorher beantragen, sondern erst, wenn ein Dopingkontrollverfahren läuft.
* Die Genehmigung schließt nur die Verstöße des § 1 Abs 2 Z 1 bis 3 und 6 aus, nicht etwa das Umgehen oder Stören einer Kontrolle.
* Wird sie nicht gewährt und ist nicht der internationale Sportfachverband zuständig, hat man vier Wochen für die Überprüfung durch die Schiedskommission (§ 12 Abs 6; Modul `ADBG/Verfahren`).

## Nicht modelliert

* § 12 Abs 3 Sätze 1 (Ärztinnen- und Ärztekommission), Abs 2 Satz 4 (Datensicherheit) und Satz 5 (Widerruf), Abs 7 (Einspruch der Dopingkontrolleinrichtung bei der WADA).
* Die Beurteilung, ob eine Anwendung medizinisch erforderlich ist, ist eine Eingabe.
* Die Aufbewahrung der Genehmigung für höchstens zehn Jahre: Beginn nicht geregelt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 Abs 3, 12 ADBG 2021: medizinische Ausnahmegenehmigung | `nicht_testpool_nie_vorher`, `ausnahme_nur_ziffern`

namespace AustrianLawLean.ADBG.Ausnahmegenehmigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn des Gesetzes (§ 35 Abs 1).
    @nicht-modelliert 20011421/p1/abs4: Verweis auf die Konvention in der jeweils geltenden Fassung
    @nicht-modelliert 20011421/p1/abs5: Vertretung besonders schutzbedürftiger Personen nach bürgerlichem Recht
    @nicht-modelliert 20011421/p1/abs1: Zielsetzung
    @nicht-modelliert 20011421/p12/abs6: Überprüfung binnen vier Wochen: in `ADBG/Verfahren` (`begehrenRechtzeitig .ausnahmegenehmigung`)
    @nicht-modelliert 20011421/p12/abs7: Einspruch der Dopingkontrolleinrichtung bei der WADA -/
def adbgInkraft : Datum := ⟨2021, 1, 1⟩

/-- Die Lage der Sportlerin oder des Sportlers beim Bedarf an einem Arzneimittel oder einer Methode. -/
structure Bedarf where
  /-- Gehört dem Nationalen Testpool an (auch als Mitglied einer Mannschaft). -/
  testpool : Bool
  /-- Nach ärztlicher oder zahnärztlicher Diagnose erforderlich. -/
  erforderlich : Wertung
  /-- Nach den Regeln des internationalen Sportfachverbandes ist dieser zuständig. -/
  fachverbandZustaendig : Wertung
  /-- Es liegt eine gültige Ausnahmegenehmigung einer Anti-Doping-Organisation vor. -/
  gueltigeAusnahme : Bool
  /-- Tag der Anwendung oder Behandlung. -/
  stichtag : Datum
  /-- Die Anwendung war zur Notfallbehandlung einer akuten Krankheit oder Verletzung erforderlich. -/
  notfall : Wertung

/-- Wann ein Antrag bei der Dopingkontrolleinrichtung zu stellen ist. -/
inductive Antragszeit where
  | vorAnwendung
  /-- Erst im Zusammenhang mit einem eingeleiteten Dopingkontrollverfahren. -/
  | erstImKontrollverfahren
  /-- Notfall: unverzüglich anzeigen, dann beantragen, sobald es die Gesundheit zulässt. -/
  | nachtraeglich
  /-- Kein Antrag bei der Dopingkontrolleinrichtung nach Abs 1. -/
  | keinAntrag
  | offen
  deriving DecidableEq, Repr

/-- @key 20011421/p12/abs1/satz1
    @key p12/abs4/satz1
    @key p12/abs5/satz1
    Wann der Antrag zu stellen ist. Ohne Erforderlichkeit, bei Zuständigkeit des Fachverbandes oder gültiger Genehmigung ist er bei der Dopingkontrolleinrichtung nicht zu stellen. -/
def antragszeit (b : Bedarf) : Antragszeit :=
  if Datum.lt b.stichtag adbgInkraft then .offen
  else if b.erforderlich = .nein then .keinAntrag
  else if b.fachverbandZustaendig = .ja then .keinAntrag
  else if b.gueltigeAusnahme then .keinAntrag
  else if b.erforderlich = .offen ∨ b.fachverbandZustaendig = .offen then .offen
  else if !b.testpool then .erstImKontrollverfahren
  else match b.notfall with
    | .ja => .nachtraeglich
    | .nein => .vorAnwendung
    | .offen => .offen

/-- Die fünf Bestandteile, die der Antrag jedenfalls enthalten muss. -/
structure Antrag where
  attestMitBefunden : Bool
  testergebnisse : Bool
  arzneimittelOderMethode : Bool
  indikation : Bool
  dosierungUndDauer : Bool

/-- @key p12/abs1/satz2
    Vollständig ist der Antrag mit allen fünf Bestandteilen. -/
def antragVollstaendig (a : Antrag) : Bool :=
  a.attestMitBefunden && a.testergebnisse && a.arzneimittelOderMethode && a.indikation && a.dosierungUndDauer

/-- @key p12/abs2/satz1
    Ist die Entscheidung am Tag `tag` rechtzeitig (21 Tage ab Einlangen des vollständigen Antrags)? Bei unvollständigem Antrag läuft die Frist nicht (`offen`). -/
def entscheidungRechtzeitig (a : Antrag) (einlangen tag : Datum) : Wertung :=
  if !antragVollstaendig a then .offen
  else if Datum.lt einlangen adbgInkraft then .offen
  else if Datum.lt tag einlangen then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage 21) tag

/-- @key p12/abs2/satz2
    Die Genehmigung ist auf die Dauer der notwendigen Verabreichung oder Behandlung zu befristen: länger ist nicht gedeckt; ob eine kürzere Befristung genügt, ist offen. -/
def befristungZulaessig (notwendigBis genehmigtBis : Datum) : Wertung :=
  if Datum.lt notwendigBis genehmigtBis then nein else if genehmigtBis = notwendigBis then ja else offen

/-- @key p12/abs2/satz3
    Gesundheitsdaten werden längstens bis zwölf Monate nach Ablauf der Genehmigung aufbewahrt. -/
def gesundheitsdatenHoechstensBis (ablauf : Datum) : Datum := ablauf.plusMonate 12

/-- @key p12/abs3/satz2
    @key p12/abs3/satz3
    Pauschaler Kostenersatz in Cent nach dem Kalenderjahr der Entrichtung. Vor 2021 gilt das Gesetz nicht, ab 2022 gilt ein nach dem Verbraucherpreisindex geänderter Betrag, der nicht im Text steht (`none`). -/
def kostenersatzCent (jahr : Nat) : Option Nat :=
  if jahr = 2021 then some 9500 else none

/-- @key p12/abs5/satz2
    Ausnahme außerhalb des Testpools nur, wenn die Anwendung zum Zeitpunkt der Probennahme medizinisch indiziert und durch Befunde belegt war: notwendige Bedingung, also nie allein `ja`. -/
def nichtPoolErteilungNichtAusgeschlossen (indiziert belegt : Wertung) : Wertung :=
  match Wertung.und indiziert belegt with
  | .nein => .nein
  | _ => .offen

/-- @key p1/abs3/satz1
    Ob die Genehmigung (vorliegend oder nachträglich gewährt) den Verstoß nach der Ziffer `ziffer` des § 1 Abs 2 ausschließt, soweit sie reicht. -/
def ausnahmeSchliesstVerstossAus (stichtag : Datum) (ziffer : Nat) (genehmigung : Wertung) : Wertung :=
  if Datum.lt stichtag adbgInkraft then .offen
  else if ziffer = 1 ∨ ziffer = 2 ∨ ziffer = 3 ∨ ziffer = 6 then genehmigung else .nein

/-- @key p12/abs4/satz2
    @key p12/abs4/satz3
    Im Notfall ist die Behandlung unverzüglich schriftlich anzuzeigen und der Antrag zu stellen, sobald es der Gesundheitszustand zulässt: beide Pflichten erfüllt? -/
def notfallPflichtenErfuellt (anzeigeUnverzueglich antragSobaldMoeglich : Wertung) : Wertung :=
  Wertung.und anzeigeUnverzueglich antragSobaldMoeglich

/-! ## Sätze -/

/-- Außerhalb des Testpools verlangt das Modell nie einen Antrag vor der Anwendung. -/
theorem nicht_testpool_nie_vorher (b : Bedarf) (h : b.testpool = false) :
    antragszeit b ≠ .vorAnwendung := by
  unfold antragszeit
  rw [h]
  repeat' split
  all_goals simp_all

example : antragszeit ⟨false, ja, nein, false, ⟨2027, 1, 1⟩, nein⟩ = .erstImKontrollverfahren ∧
    antragszeit ⟨false, ja, nein, false, ⟨2020, 12, 31⟩, nein⟩ = .offen := by decide

/-- Die Genehmigung schließt genau die Ziffern 1, 2, 3 und 6 aus; bei jeder anderen ist sie ohne Wirkung. -/
theorem ausnahme_nur_ziffern (t : Datum) (z : Nat) (h : ausnahmeSchliesstVerstossAus t z ja = ja) : z = 1 ∨ z = 2 ∨ z = 3 ∨ z = 6 := by
  unfold ausnahmeSchliesstVerstossAus at h
  split at h
  · cases h
  split at h
  · assumption
  · exact absurd h (by decide)

example : ausnahmeSchliesstVerstossAus ⟨2027, 1, 1⟩ 1 ja = ja ∧ ausnahmeSchliesstVerstossAus ⟨2027, 1, 1⟩ 3 ja = ja ∧
    ausnahmeSchliesstVerstossAus ⟨2027, 1, 1⟩ 4 ja = nein ∧ ausnahmeSchliesstVerstossAus ⟨2027, 1, 1⟩ 5 ja = nein ∧
    ausnahmeSchliesstVerstossAus ⟨2027, 1, 1⟩ 6 offen = offen ∧ ausnahmeSchliesstVerstossAus ⟨2027, 1, 1⟩ 7 ja = nein ∧
    ausnahmeSchliesstVerstossAus ⟨2020, 12, 31⟩ 1 ja = offen := by decide

example : antragszeit ⟨true, ja, nein, false, ⟨2027, 1, 1⟩, nein⟩ = .vorAnwendung ∧
    antragszeit ⟨true, ja, nein, false, ⟨2027, 1, 1⟩, ja⟩ = .nachtraeglich ∧
    antragszeit ⟨true, ja, nein, false, ⟨2027, 1, 1⟩, offen⟩ = .offen ∧
    antragszeit ⟨true, ja, ja, false, ⟨2027, 1, 1⟩, nein⟩ = .keinAntrag ∧
    antragszeit ⟨true, ja, nein, true, ⟨2027, 1, 1⟩, nein⟩ = .keinAntrag ∧
    antragszeit ⟨true, nein, offen, false, ⟨2027, 1, 1⟩, nein⟩ = .keinAntrag ∧
    antragszeit ⟨true, offen, nein, false, ⟨2027, 1, 1⟩, nein⟩ = .offen := by decide

/-- Vollständiger Antrag am 3. März 2027: Tag 21 (24. März, Mittwoch) ist rechtzeitig, der 25. März nicht. -/
example : entscheidungRechtzeitig ⟨true, true, true, true, true⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 24⟩ = ja ∧
    entscheidungRechtzeitig ⟨true, true, true, true, true⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 25⟩ = nein ∧
    entscheidungRechtzeitig ⟨true, true, true, true, false⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ = offen := by decide +kernel

/-- Ende am Karfreitag (26. März 2027): am 30. März ist es offen, am 31. März verspätet. -/
example : entscheidungRechtzeitig ⟨true, true, true, true, true⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 26⟩ = ja ∧
    entscheidungRechtzeitig ⟨true, true, true, true, true⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 30⟩ = offen ∧
    entscheidungRechtzeitig ⟨true, true, true, true, true⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 31⟩ = nein := by decide +kernel

example : antragVollstaendig ⟨true, true, true, true, true⟩ = true ∧ antragVollstaendig ⟨true, false, true, true, true⟩ = false := by
  decide

example : befristungZulaessig ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = ja ∧ befristungZulaessig ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = nein ∧
    befristungZulaessig ⟨2027, 6, 30⟩ ⟨2027, 1, 1⟩ = offen ∧
    gesundheitsdatenHoechstensBis ⟨2027, 6, 30⟩ = ⟨2028, 6, 30⟩ ∧
    gesundheitsdatenHoechstensBis ⟨2028, 2, 29⟩ = ⟨2029, 2, 28⟩ ∧
    kostenersatzCent 2021 = some 9500 ∧ kostenersatzCent 2022 = none ∧ kostenersatzCent 2020 = none := by decide +kernel

example : nichtPoolErteilungNichtAusgeschlossen ja ja = offen ∧ nichtPoolErteilungNichtAusgeschlossen ja nein = nein ∧
    notfallPflichtenErfuellt ja ja = ja ∧ notfallPflichtenErfuellt nein ja = nein := by decide

end AustrianLawLean.ADBG.Ausnahmegenehmigung
