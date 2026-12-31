import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Schischulgesetz 1995: Schischulgebiete, Rechte der Schischulinhaber, Lehrkräfte nach § 6 Abs 1c (§ 4, § 6, § 7)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 28. Dezember 2026, Gesetz LGBl. Nr. 15/1995 (Gesetzesnummer 10000183).
Dokumentnummern: § 4 `LTI40029382`, § 6 `LTI40053633`, § 7 `LTI40029387` (gilt ab 1. Oktober 2010).

* **§ 4 Abs 1 TSchischG:** „Das Gebiet einer Gemeinde bildet ein Schischulgebiet, soweit sich aus Abs. 2 nichts anderes ergibt.“
* **§ 4 Abs 2 TSchischG:** „Die Landesregierung kann durch Verordnung das Gebiet oder Teile des Gebietes mehrerer Gemeinden zu einem
  Schischulgebiet zusammenfassen, wenn a) dies wegen des Fehlens eines geeigneten Schigebietes in einer Gemeinde der besseren Betreuung der
  Gäste dient, b) wegen der zu geringen Anzahl an Beherbergungsbetrieben in einer Gemeinde nicht zu erwarten ist, daß in dieser Gemeinde eine
  Schischule betrieben wird, oder c) dies wegen des Vorhandenseins eines in räumlicher und organisatorischer Hinsicht zusammenhängenden
  Schigebietes, das sich über das Gebiet mehrerer Gemeinden erstreckt, eine bessere Organisation des Schischulbetriebes ermöglicht.“
* **§ 6 Abs 1a Satz 2 und 4 TSchischG:** „Ergibt sich nach der Erteilung der Schischulbewilligung, dass ein ordnungsgemäßer Schischulbetrieb
  unter Bedachtnahme insbesondere auf die Sicherheit der Gäste und Dritter nicht gewährleistet ist, so sind dem Schischulinhaber mit
  schriftlichem Bescheid nachträglich Auflagen vorzuschreiben.“ „Nachträgliche Auflagen sind nur insoweit zulässig, als der damit verbundene
  Aufwand in einem vertretbaren Verhältnis zum erzielbaren Erfolg steht.“
* **§ 6 Abs 1c TSchischG (Auszug):** „Erfolgt innerhalb von vier Wochen nach dem Vorliegen der vollständig belegten Anzeige weder eine
  Zustimmung noch eine Untersagung, so dürfen Lehrkräfte verwendet werden.“
* **§ 6 Abs 4 Satz 2 und 3 TSchischG:** „Der Name der Schischule hat den Erfordernissen nach § 5 Abs. 9 zu entsprechen, widrigenfalls die
  Führung des neuen Namens mit schriftlichem Bescheid zu untersagen ist. Erfolgt innerhalb von vier Wochen nach dem Einlangen der Anzeige keine
  Untersagung, so darf der Name geführt werden.“
* **§ 7 Abs 1 TSchischG:** „Der Schischulinhaber, der Spartenschischulinhaber jedoch nur im Rahmen des jeweiligen Berechtigungsumfanges, ist zur
  Erbringung folgender Leistungen berechtigt: a) zur Erteilung von Schiunterricht, b) zum Führen oder Begleiten von Personen auf Schitouren
  und Abfahrten im freien Schiraum, c) zur Errichtung und zum Betrieb der für die Erteilung von Schiunterricht, insbesondere für Anfänger und
  Kinder, erforderlichen Anlagen, wie Schiförderbänder, Schikarusselle und dergleichen, und d) zur Betreuung der Kinder im zeitlichen und
  örtlichen Zusammenhang mit der Erteilung von Schiunterricht für Kinder.“
* **§ 7 Abs 2 TSchischG:** „Der Schischulinhaber ist berechtigt, zur Erbringung der Leistungen nach Abs. 1 Lehrkräfte nach Maßgabe des § 9
  heranzuziehen. Zur Erbringung von Leistungen nach Abs. 1 lit. a dürfen auch Kinderbetreuungspersonen nach Maßgabe des § 10 herangezogen
  werden. Zum Betrieb der Anlagen nach Abs. 1 lit. c und zur Erbringung von Leistungen nach Abs. 1 lit. d dürfen auch sonstige geeignete
  Arbeitskräfte herangezogen werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 7 lautete bis 30. September 2010 anders (`LTI40044383`: Unterricht, Begleiten auf Pisten, Schirouten und Loipen, Führen oder Begleiten auf
Schitouren; keine Anlagen, keine Kinderbetreuung); `recht` antwortet davor mit `offen`, außer für den Unterricht der
allgemeinen Schischule seit dem 3. Februar 1995 (vorher immer `offen`). § 6 Abs 1c und 4 sind in den zum 1. Jänner 2012 (`LTI40029386`),
1. Jänner 2015 (`LTI40035713`) und 1. Dezember 2025 (`LTI40041910`) gelesenen Fassungen gleich lautend; vor dem 1. Jänner 2012 antwortet das
Modell mit `offen`. `darfHeranziehen` antwortet vor dem 1. Oktober 2010 mit `offen`; bis 30. September 2010 nannte § 7 Abs 2 die
Kinderbetreuungspersonen ohne Beschränkung auf den Unterricht.

## Rechtsprechung

Abfragen im RIS am 28. Dezember 2026 im Normfeld ‚SchischulG Tir 1995‘ bei VwGH, VfGH, LVwG und Justiz: zu §§ 4, 6 und 7 keine
Treffer.

## Befunde

* **Schweigen der Behörde wirkt wie eine Zustimmung (`lehrkraefte_nach_fristablauf`):** Ist vier Wochen nach der vollständig belegten Anzeige weder
  zugestimmt noch untersagt, dürfen Lehrkräfte verwendet werden, auch wenn die Erfordernisse fehlen.
* **Kinderbetreuungspersonen sind nur für den Unterricht genannt (`kinderbetreuung_unterricht`):** § 7 Abs 2 Satz 2 nennt sie für lit a, und zwar
  nach Maßgabe des § 10: nur zum Unterweisen von Kindern bis zum 7. Lebensjahr in den Grundfertigkeiten auf Pisten und Loipen (§ 10 Abs 1).
  Das Modell antwortet dort darum `offen`, für das Führen `nein`. Für Anlagen und Kinderbetreuung kommen „sonstige geeignete Arbeitskräfte“ in
  Frage.

## Nicht modelliert

* § 6 Abs 1, 1a Satz 1 und 3, 1b, 2, 3, Abs 4 Satz 1 und 4, Abs 5 (Bescheid, Auflagen bei Erteilung, Ausweis, Anzeigepflichten) und die Auflagen
  in § 6 Abs 1c.
* Ob eine Auflage verhältnismäßig ist, ob das Skigebiet „geeignet“ ist und ob eine Person als sonstige Arbeitskraft geeignet ist (Wertungen).
* Die Anhörung nach § 4 Abs 3.

**Lesart zum Fristende:** Ob ein Ende auf Samstag, Sonntag oder Feiertag nach § 33 Abs 2 AVG verschoben wird, ist offen (die Frist läuft für die
Behörde); die Tage zwischen dem rechnerischen und dem verschobenen Ende sind `offen`. Die Untersagung nach Fristablauf ist nicht geregelt.

* @nicht-modelliert 10000183/p4/abs3: Anhörung vor der Verordnung.
* @nicht-modelliert 10000183/p6/abs1: Bescheid und Ausfertigungen.
* @nicht-modelliert 10000183/p6/abs1a/satz1: Auflagen bei der Erteilung.
* @nicht-modelliert 10000183/p6/abs1a/satz3: Ändern bestehender Auflagen.
* @nicht-modelliert 10000183/p6/abs1c/satz1: Einschränkung der Bewilligung; setzt die Frage voraus, die `lehrkraefteErlaubt` beantwortet.
* @nicht-modelliert 10000183/p6/abs1c/satz5: Auflagen-Bescheid bei der Zustimmung.
* @nicht-modelliert 10000183/p6/abs1c/satz8: Bestätigung der Behörde auf Verlangen.
* @nicht-modelliert 10000183/p6/abs1b: Berechtigungsumfang im Bescheid.
* @nicht-modelliert 10000183/p6/abs2: Schischulinhaberausweis.
* @nicht-modelliert 10000183/p6/abs3: Verordnung und Inhalt des Ausweises.
* @nicht-modelliert 10000183/p6/abs4/satz1: Anzeigepflicht.
* @nicht-modelliert 10000183/p6/abs4/satz4: Mitteilung an den Verband.
* @nicht-modelliert 10000183/p6/abs5: Meldung der Verlegung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4, § 6 Abs 1a, 1c, 4, § 7 Tiroler Schischulgesetz 1995 | `lehrkraefte_nach_fristablauf`, `untersagung_in_frist`, `zusammenlegung_braucht_grund`

namespace AustrianLawLean.TSchischG.Gebiete

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 4 Abs 2: Darf die Landesregierung zusammenfassen? Einer der Gründe lit a bis c genügt („oder“); es ist eine Befugnis, keine Pflicht.

    @key 10000183/p4/abs2 -/
def zusammenlegungZulaessig (besserBetreuung wenigBetriebe zusammenhaengend : Wertung) : Wertung :=
  Wertung.oder besserBetreuung (Wertung.oder wenigBetriebe zusammenhaengend)

/-- Wie weit eine Verordnung nach § 4 Abs 2 das Gemeindegebiet erfasst. Bei `teilweise` bildet der Rest weiter ein Schischulgebiet
    („soweit“), das ganze Gemeindegebiet für sich aber nicht mehr; das Ergebnis dafür ist `offen`. -/
inductive Zusammenfassung where
  | keine
  | teilweise
  | ganz
  deriving DecidableEq, Repr

/-- § 4 Abs 1: Ist das Gemeindegebiet ein Schischulgebiet für sich? Nur ohne Zusammenfassung durch Verordnung.

    @key 10000183/p4/abs1 -/
def gemeindeIstGebiet : Zusammenfassung → Wertung
  | .keine => .ja
  | .teilweise => .offen
  | .ganz => .nein

/-- **Satz (§ 4 Abs 2):** Steht fest, dass keiner der drei Gründe vorliegt, ist eine Zusammenfassung nicht zulässig; liegt einer vor, ist
    sie zulässig. -/
theorem zusammenlegung_braucht_grund (a b c : Wertung) :
    (zusammenlegungZulaessig a b c = .nein ↔ a = .nein ∧ b = .nein ∧ c = .nein) ∧
    (zusammenlegungZulaessig a b c = .ja ↔ a = .ja ∨ b = .ja ∨ c = .ja) := by
  cases a <;> cases b <;> cases c <;> simp [zusammenlegungZulaessig, Wertung.oder]

/-- § 6 Abs 1a: Nachträgliche Auflagen sind vorzuschreiben, wenn der ordnungsgemäße Betrieb nicht gewährleistet ist, soweit der Aufwand
    im vertretbaren Verhältnis steht.

    @key 10000183/p6/abs1a/satz2
    @key 10000183/p6/abs1a/satz4 -/
def nachtraeglicheAuflage (betriebNichtGewaehrleistet verhaeltnismaessig : Wertung) : Wertung :=
  Wertung.und betriebNichtGewaehrleistet verhaeltnismaessig

/-- Beispiele zu § 6 Abs 1a. -/
theorem auflage_beispiele :
    nachtraeglicheAuflage .ja .ja = .ja ∧ nachtraeglicheAuflage .ja .nein = .nein ∧ nachtraeglicheAuflage .nein .ja = .nein ∧
    nachtraeglicheAuflage .offen .ja = .offen := by decide

/-! ## Die Vierwochenfrist (§ 6 Abs 1c und 4) -/

/-- Entscheidung der Behörde: nichts, Zustimmung oder Untersagung am Tag. -/
inductive Entscheidung where
  | keine
  | zustimmung (am : Datum)
  | untersagung (am : Datum)
  deriving DecidableEq, Repr

/-- Ende der vier Wochen ab `beginn`: der gleiche Wochentag vier Wochen später; verschiebt sich das Ende nach § 33 Abs 2 AVG, ist der Zeitraum
    dazwischen offen (**Lesart**). -/
def fristende (k : Fristkalender) (beginn : Datum) : Ende :=
  Ende.aus (beginn.toTag + 28) (Regel.avg33.ende k (beginn.toTag + 28)).spaet

/-- Fassungsbeginn des gelesenen § 6. -/
def gelesenAb : Datum := ⟨2012, 1, 1⟩

/-- § 2 Abs 1 Verwaltungsrechtliches COVID-19-Begleitgesetz (NOR40222503): Die Zeit vom 22. März bis 30. April 2020 wird in
    Entscheidungsfristen nicht eingerechnet (Z 2), und im Anwendungsbereich der Z 2 verlängert sich die Entscheidungsfrist um sechs Wochen, eine
    kürzere nur um ihre eigene Dauer. Ob die Verlängerung auch Fristen trifft, die nach dem 30. April 2020 begonnen haben, ist nicht geprüft;
    das Modell nimmt deshalb alle Fristen als berührt, die bis 31. Dezember 2020 (Außerkrafttreten der gelesenen Fassung) begonnen und den
    22. März 2020 erreicht haben (**Lesart:** die Frist des § 6 ist eine Entscheidungsfrist; keine Rechtsprechung gesucht). -/
def covidBeruehrt (k : Fristkalender) (beginn : Datum) : Bool :=
  Datum.le beginn ⟨2020, 12, 31⟩ && decide (Datum.toTag ⟨2020, 3, 22⟩ ≤ (fristende k beginn).spaet)

/-- Die Lage ohne Entscheidung der Behörde: bis zum rechnerischen Ende `nein` (eine Unterbrechung oder Verlängerung macht die Frist nie
    kürzer), danach bis zum spätesten Ende `offen`, danach `ja`. Berührt die Frist die COVID-Unterbrechung, bleibt sie länger `offen`: `ja`
    erst nach dem 30. Juni 2020 und nach dem um die vier Wochen verlängerten Ende. -/
def ohneEntscheidung (k : Fristkalender) (beginn tag : Datum) : Wertung :=
  if tag.toTag ≤ (fristende k beginn).frueh then .nein
  else if covidBeruehrt k beginn then
    (if Datum.toTag ⟨2020, 6, 30⟩ < tag.toTag ∧ (fristende k beginn).spaet + 28 < tag.toTag then .ja else .offen)
  else if (fristende k beginn).spaet < tag.toTag then .ja
  else .offen

/-- Die Lage bei einer Untersagung am Tag `am`: bis zum Vortag wie ohne Entscheidung; ab `am` `nein`, wenn sie in der Frist liegt,
    sonst `offen` (die Untersagung nach Fristablauf ist nicht geregelt). -/
def mitUntersagung (k : Fristkalender) (beginn am tag : Datum) : Wertung :=
  if Datum.lt tag am then
    (if am.toTag ≤ (fristende k beginn).frueh then .nein else ohneEntscheidung k beginn tag)
  else if am.toTag ≤ (fristende k beginn).frueh then .nein
  else .offen

/-- § 6 Abs 1c: Darf der Inhaber einer auf sich beschränkten Bewilligung am `tag` Lehrkräfte verwenden, wenn die vollständig belegte Anzeige am
    `anzeige` vorlag? Nur für die Bewilligung mit der Einschränkung (§ 5 Abs 3a). Eine Zustimmung wirkt ab ihrem Tag.

    @key 10000183/p6/abs1c/satz2-4
    @key 10000183/p6/abs1c/satz6-7 -/
def lehrkraefteErlaubt (k : Fristkalender) (anzeige : Datum) (e : Entscheidung) (tag : Datum) : Wertung :=
  if Datum.lt anzeige gelesenAb then .offen else
  match e with
  | .zustimmung am => if Datum.le am tag then .ja else ohneEntscheidung k anzeige tag
  | .untersagung am => mitUntersagung k anzeige am tag
  | .keine => ohneEntscheidung k anzeige tag

/-- § 6 Abs 4: Darf der angezeigte neue Name am `tag` geführt werden?

    @key 10000183/p6/abs4/satz2-3 -/
def neuerNameZulaessig (k : Fristkalender) (einlangen : Datum) (untersagt : Option Datum) (tag : Datum) : Wertung :=
  if Datum.lt einlangen gelesenAb then .offen else
  match untersagt with
  | some am => mitUntersagung k einlangen am tag
  | none => ohneEntscheidung k einlangen tag

/-- **Satz (§ 6 Abs 1c letzter Teil):** Nach dem spätesten Fristende ohne Entscheidung darf der Inhaber Lehrkräfte verwenden (außerhalb der
    COVID-Unterbrechung). -/
theorem lehrkraefte_nach_fristablauf (k : Fristkalender) (anzeige tag : Datum) (h1 : Datum.lt anzeige gelesenAb = false)
    (h0 : covidBeruehrt k anzeige = false)
    (h2 : (fristende k anzeige).spaet < tag.toTag) (h3 : (fristende k anzeige).frueh ≤ (fristende k anzeige).spaet) :
    lehrkraefteErlaubt k anzeige .keine tag = .ja := by
  have : ¬ tag.toTag ≤ (fristende k anzeige).frueh := Nat.not_le.mpr (Nat.lt_of_le_of_lt h3 h2)
  simp [lehrkraefteErlaubt, ohneEntscheidung, h0, h1, this, h2]

/-- **Satz (§ 6 Abs 1c):** Eine Untersagung innerhalb der Frist schließt die Verwendung aus, gleichgültig an welchem Tag man fragt. -/
theorem untersagung_in_frist (k : Fristkalender) (anzeige am tag : Datum) (h1 : Datum.lt anzeige gelesenAb = false)
    (h2 : am.toTag ≤ (fristende k anzeige).frueh) : lehrkraefteErlaubt k anzeige (.untersagung am) tag = .nein := by
  simp [lehrkraefteErlaubt, mitUntersagung, h1, h2]

/-- Beispiele: Anzeige am Montag, 2. März 2026; das rechnerische Ende ist Montag, 30. März 2026. Am 30. März noch nicht, am 31. März schon.
    Eine Anzeige am Samstag, 7. März 2026 endet rechnerisch am Samstag, 4. April (Karsamstag); über Ostersonntag und Ostermontag auf Dienstag, 7. April, verschoben: 5. bis
    7. April sind `offen`, der 8. April `ja`. -/
theorem lehrkraefte_frist_beispiele :
    let k := kalender2026
    lehrkraefteErlaubt k ⟨2026, 3, 2⟩ .keine ⟨2026, 3, 30⟩ = .nein ∧ lehrkraefteErlaubt k ⟨2026, 3, 2⟩ .keine ⟨2026, 3, 31⟩ = .ja ∧
    lehrkraefteErlaubt k ⟨2026, 3, 2⟩ (.zustimmung ⟨2026, 3, 10⟩) ⟨2026, 3, 10⟩ = .ja ∧
    lehrkraefteErlaubt k ⟨2026, 3, 2⟩ (.zustimmung ⟨2026, 3, 10⟩) ⟨2026, 3, 9⟩ = .nein ∧
    lehrkraefteErlaubt k ⟨2026, 3, 2⟩ (.untersagung ⟨2026, 3, 30⟩) ⟨2026, 4, 30⟩ = .nein ∧
    lehrkraefteErlaubt k ⟨2026, 3, 2⟩ (.untersagung ⟨2026, 4, 2⟩) ⟨2026, 4, 30⟩ = .offen ∧
    lehrkraefteErlaubt k ⟨2026, 3, 7⟩ .keine ⟨2026, 4, 5⟩ = .offen ∧ lehrkraefteErlaubt k ⟨2026, 3, 7⟩ .keine ⟨2026, 4, 4⟩ = .nein ∧ lehrkraefteErlaubt k ⟨2026, 3, 7⟩ .keine ⟨2026, 4, 7⟩ = .offen ∧
    lehrkraefteErlaubt k ⟨2026, 3, 7⟩ .keine ⟨2026, 4, 8⟩ = .ja ∧
    neuerNameZulaessig k ⟨2026, 3, 2⟩ none ⟨2026, 3, 31⟩ = .ja ∧ neuerNameZulaessig k ⟨2026, 3, 2⟩ none ⟨2026, 3, 30⟩ = .nein ∧
    neuerNameZulaessig k ⟨2026, 3, 2⟩ (some ⟨2026, 3, 20⟩) ⟨2026, 5, 1⟩ = .nein ∧
    lehrkraefteErlaubt k ⟨2011, 3, 2⟩ .keine ⟨2011, 5, 1⟩ = .offen ∧
    lehrkraefteErlaubt k ⟨2026, 3, 2⟩ (.zustimmung ⟨2026, 5, 2⟩) ⟨2026, 4, 15⟩ = .ja ∧
    lehrkraefteErlaubt k ⟨2026, 3, 2⟩ (.untersagung ⟨2026, 6, 1⟩) ⟨2026, 3, 10⟩ = .nein ∧
    lehrkraefteErlaubt k ⟨2026, 3, 2⟩ (.untersagung ⟨2026, 6, 1⟩) ⟨2026, 4, 15⟩ = .ja ∧
    lehrkraefteErlaubt k ⟨2020, 3, 10⟩ .keine ⟨2020, 4, 8⟩ = .offen ∧
    lehrkraefteErlaubt k ⟨2020, 3, 10⟩ .keine ⟨2020, 4, 7⟩ = .nein ∧ lehrkraefteErlaubt k ⟨2020, 3, 10⟩ .keine ⟨2026, 1, 1⟩ = .ja ∧
    lehrkraefteErlaubt k ⟨2020, 5, 4⟩ .keine ⟨2020, 6, 1⟩ = .nein ∧ lehrkraefteErlaubt k ⟨2020, 5, 4⟩ .keine ⟨2020, 6, 30⟩ = .offen ∧
    lehrkraefteErlaubt k ⟨2021, 1, 4⟩ .keine ⟨2021, 3, 1⟩ = .ja := by decide

/-! ## Rechte der Schischulinhaber (§ 7) -/

/-- § 7 Abs 1 lit a bis d. -/
inductive Leistung where
  | unterricht
  | fuehrenFreierSchiraum
  | anlagen
  | kinderbetreuung
  deriving DecidableEq, Repr

/-- Beginn der geltenden Fassung des § 7. -/
def fassungRechte : Datum := ⟨2010, 10, 1⟩

/-- § 7 Abs 1: Ist der Inhaber zu der Leistung berechtigt? `sparte := none` für die allgemeine Schischule, `some w` für eine
    Spartenschischule: ob die Leistung im Berechtigungsumfang liegt.

    @key 10000183/p7/abs1 -/
def recht (l : Leistung) (sparte : Option Wertung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨1995, 2, 3⟩ then .offen else
  if Datum.lt stichtag fassungRechte then (if l = .unterricht ∧ sparte = none then .ja else .offen) else
  match sparte with
  | none => .ja
  | some umfang => umfang

/-- § 7 Abs 2: die Arbeitskräfte. -/
inductive Kraft where
  | lehrkraft
  | kinderbetreuungsperson
  /-- Sonstige Arbeitskraft, mit der Wertung „geeignet“. -/
  | sonstige (geeignet : Wertung)
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Kommt die Kraft für die Leistung in Betracht? Lehrkräfte dürfen nur nach Maßgabe des § 9 und Kinderbetreuungspersonen nur
    nach Maßgabe des § 10 herangezogen werden; diese Maßgaben (bei Lehrkräften die Qualifikation je Fach und Gelände, siehe
    `TSchischG.Lehrkraefte`; bei Kinderbetreuungspersonen Kinder bis zum 7. Lebensjahr, Grundfertigkeiten, Pisten und Loipen) sind hier nicht
    geprüft, das Ergebnis ist darum `offen`, nie `ja`. Eine Kinderbetreuungsperson ist für Anlagen und Kinderbetreuung nicht genannt, kann dort
    aber als sonstige geeignete Arbeitskraft in Frage kommen: `offen`. Vor dem 1. Oktober 2010 `offen`.

    @key 10000183/p7/abs2/satz1-3 -/
def darfHeranziehen (kraft : Kraft) (leistung : Leistung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungRechte then .offen else
  match kraft, leistung with
  | .lehrkraft, _ => .offen
  | .kinderbetreuungsperson, .fuehrenFreierSchiraum => .nein
  | .kinderbetreuungsperson, _ => .offen
  | .sonstige g, .anlagen => g
  | .sonstige g, .kinderbetreuung => g
  | .sonstige _, _ => .nein

/-- **Satz (§ 7 Abs 2):** Sonstige Arbeitskräfte kommen weder für den Unterricht noch für das Führen in Betracht (geltende Fassung). -/
theorem sonstige_nicht_fuer_unterricht (g : Wertung) (stichtag : Datum) (h : Datum.lt stichtag fassungRechte = false) :
    darfHeranziehen (.sonstige g) .unterricht stichtag = .nein ∧
    darfHeranziehen (.sonstige g) .fuehrenFreierSchiraum stichtag = .nein := by
  simp [darfHeranziehen, h]

/-- **Satz (§ 7 Abs 2 Satz 2):** Kinderbetreuungspersonen sind für das Führen nicht genannt; für den Unterricht hängt es an den Maßgaben des
    § 10 (`offen`). Ausgewiesen: entfaltet die Definition. -/
theorem kinderbetreuung_unterricht :
    darfHeranziehen .kinderbetreuungsperson .unterricht ⟨2026, 1, 1⟩ = .offen ∧
    darfHeranziehen .kinderbetreuungsperson .fuehrenFreierSchiraum ⟨2026, 1, 1⟩ = .nein := by
  decide

/-- Beispiele zu § 4 und § 7. -/
theorem schischulrechte_beispiele :
    recht .anlagen none ⟨2026, 1, 1⟩ = .ja ∧ recht .anlagen (some .nein) ⟨2026, 1, 1⟩ = .nein ∧
    recht .anlagen none ⟨2010, 9, 30⟩ = .offen ∧ recht .unterricht none ⟨2010, 9, 30⟩ = .ja ∧
    recht .unterricht (some .ja) ⟨2010, 9, 30⟩ = .offen ∧ recht .fuehrenFreierSchiraum (some .offen) ⟨2026, 1, 1⟩ = .offen ∧
    gemeindeIstGebiet .keine = .ja ∧ gemeindeIstGebiet .teilweise = .offen ∧ gemeindeIstGebiet .ganz = .nein ∧
    darfHeranziehen (.sonstige .ja) .anlagen ⟨2026, 1, 1⟩ = .ja ∧ darfHeranziehen (.sonstige .ja) .anlagen ⟨2010, 9, 30⟩ = .offen ∧
    darfHeranziehen .lehrkraft .fuehrenFreierSchiraum ⟨2026, 1, 1⟩ = .offen ∧
    recht .unterricht none ⟨1995, 2, 2⟩ = .offen ∧ recht .unterricht none ⟨1995, 2, 3⟩ = .ja ∧
    darfHeranziehen .kinderbetreuungsperson .kinderbetreuung ⟨2026, 1, 1⟩ = .offen := by decide

end AustrianLawLean.TSchischG.Gebiete
