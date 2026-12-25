import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.VerjaehrungKlage

/-!
# Kärntner Straßengesetz 2017: Pauschalvergütung, Baubeginnfrist und Rückübereignung (§§ 38, 39)

Fassung: RIS, Landesrecht Kärnten, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. Geltende Dokumente: § 38 `LKT40018190`
(gültig ab 1. 7. 2023, LGBl. Nr. 44/2023), § 39 `LKT40011372` (gültig ab 10. 3. 2017).
Zitate (RIS, Landesrecht Kärnten, Gesetzesnummer 20000303):
* **§ 38 Abs 4:** „Den Enteigneten und den zu enteignenden Personen gebührt, wenn sie anwaltlich vertreten oder sachverständig beraten wurden, zur Abgeltung von Aufwendungen, die ihnen durch rechtsfreundliche Vertretung oder sachverständige Beratung im Verwaltungsverfahren entstanden sind, eine Pauschalvergütung von 1,5 vH der im Verwaltungsverfahren festgesetzten Enteignungsentschädigung, mindestens aber 365 Euro, ohne dass es eines Nachweises über die tatsächlichen Kosten bedarf. Wird der Antrag auf Enteignung ganz oder teilweise abgewiesen, ist für die Berechnung der Pauschalvergütung der Antrag der Straßenverwaltung maßgeblich.“
* **§ 38 Abs 5:** „Im Enteignungserkenntnis ist die Frist zu bestimmen, innerhalb der mit der Durchführung der Maßnahme, für die die Enteignung beansprucht wird, begonnen werden muss. Sie soll drei Jahre, gerechnet vom Eintritt der Rechtskraft des Enteignungserkenntnisses, nicht überschreiten und kann aus wichtigen Gründen auf Ansuchen von der Behörde, die das Enteignungserkenntnis gefällt hat, um höchstens zwei Jahre verlängert werden.“
* **§ 38 Abs 6:** „Eine Beschwerde gegen die im Verwaltungsweg zuerkannte Entschädigung an das Landesverwaltungsgericht ist nicht zulässig, doch kann jeder der beiden Teile, wenn er sich durch diese Entscheidung benachteiligt erachtet, binnen drei Monaten nach Zustellung des Enteignungsbescheides die Feststellung des Betrages der Entschädigung beim Landesgericht begehren.“
* **§ 39 Abs 1:** „Wurde mit der Durchführung der Arbeiten, für die die Enteignung ausgesprochen wurde, in der im Enteignungserkenntnis festgesetzten oder verlängerten Frist (§ 38 Abs. 5) nicht begonnen, ist der Enteignete oder dessen Rechtsnachfolger berechtigt, innerhalb von fünf Jahren nach Ablauf dieser Frist die Rückübereignung gegen Rückerstattung der empfangenen Entschädigung von demjenigen, für den die Enteignung erfolgte, zu begehren; dieser ist nach vorheriger Rückerstattung der empfangenen Entschädigung zur Rückübereignung an den Enteigneten oder dessen Rechtsnachfolger verpflichtet.“
* **§ 39 Abs 2:** „Wird die enteignete Grundfläche nur zum Teil für den Zweck, für den die Enteignung erfolgte, verwendet, gelten die Bestimmungen des Abs. 1 mit der Maßgabe, dass die Frist zur Geltendmachung des Rückübereignungsanspruchs mit der Fertigstellung der Arbeiten, für welche die Enteignung erfolgte, zu laufen beginnt.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026: `LStG Krnt 2017` § 39 und `K-StrG 2017` § 39, je 0 Treffer. OGH, VfGH und Entscheidungstexte nicht abgefragt. Auch `LStG Krnt 1991` § 39: 0 Treffer. Für § 38 ebenfalls 0 Treffer.

## Fristende an freien Tagen

Die fünf Jahre des § 39 sind eine materiellrechtliche Erklärungsfrist (Begehren auf Rückübereignung, mit dem Ablauf geht das Recht verloren). Die drei Monate des § 38 Abs 6 (Anrufung des Landesgerichts) sind eine Frist für eine Handlung, deren Einordnung als materiell- oder verfahrensrechtlich offen ist; an Samstag, Sonntag und Feiertag geben Art 5 EuFrÜb und § 126 Abs 2 ZPO denselben Tag. Nach VwGH 95/18/0786 gilt für materiellrechtliche Fristen nicht § 33 Abs 2 AVG, wohl aber Art 5
EuFrÜb (`Grundlagen.Fristende`, `Regel.zivilrecht`); keine Entscheidung zu diesem Gesetz. `offen` bleiben der Karfreitag und der
24. Dezember.

## Geltungsbeginn

§ 38 ist erst ab 1. 7. 2023 modelliert (frühere Fassung ab 10. 3. 2017, `LKT40011371`, nicht ausgewertet), § 39 ab 10. 3. 2017. Vor dem
jeweiligen Tag sagen die Funktionen `none`.

## Befunde

* **Die Rückübereignung läuft ab dem Ende der Baubeginnfrist, bei teilweiser Verwendung erst ab der Fertigstellung (`teilverwendung_spaeter`).**
* **Die Pauschalvergütung hat einen Mindestbetrag von 365 Euro, aber keinen Höchstbetrag (`ktnstrg_pauschal_mindestens`).**

## Nicht modelliert

* @nicht-modelliert 20000303/p38/abs1: Antragstellung und Beilagen, Verfahrensablauf der Behörde ohne Frist, Zahl oder Ausnahme für die modellierten Fragen
* @nicht-modelliert 20000303/p38/abs2: Zuständigkeit für Notwendigkeit und Umfang, Verfahrensablauf der Behörde ohne Frist, Zahl oder Ausnahme für die modellierten Fragen
* @nicht-modelliert 20000303/p38/abs3: Bestimmung der Entschädigung durch Sachverständige nach dem EisbEG, das nicht gelesen ist
* @nicht-modelliert 20000303/p38/abs7: Vollzug nach Erlag, in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p38/abs8: Verweis auf das Verfahren nach dem EisbEG, das nicht gelesen ist
* **COVID-19:** Lief die Frist des § 39 über den 22. 3. bis 30. 4. 2020, antwortet das Modell in den 44 Tagen nach dem rechnerischen Ende
  `offen` (`mitHemmung`). § 2 1. COVID-19-JuBG (`NOR40221458`) erfasst nur Klagen, Anträge und Erklärungen bei Gericht; das Begehren auf
  Rückübereignung richtet sich an den Enteigner. Ob die Frist eine Verjährungsfrist nach § 2 Abs 1 Z 3 COVID-19-VwBG (`NOR40222503`) ist
  oder das Begehren ein verfahrenseinleitender Antrag nach Z 1, sagen weder das Gesetz noch die gelesene Rechtsprechung. Die Frist des § 38
  Abs 6 ist erst ab 1. 7. 2023 modelliert, die Begleitgesetze betreffen sie nicht.
* @nicht-modelliert 20000303/p38/abs5/satz1: Inhalt des Enteignungserkenntnisses; die darin bestimmte Frist ist Eingabe von `rueckuebereignung`
* @nicht-modelliert 20000303/p39/abs1/satz5: Ratenzahlung bei unbilligen Härten; Härte und Raten sind Entscheidung im Einzelfall
* § 36, § 37 (Enteignung und Entschädigung), § 38 Abs 1 bis 3, 7 und 8 (Verfahren, Vollzug), die Ratenzahlung des § 39 Abs 1 Satz 5.
* Ob eine wichtige Verlängerung bewilligt wird (Ermessen): die bewilligte Verlängerung ist Eingabe.
-/

-- Modultabelle: §§ 38, 39 Kärntner Straßengesetz 2017 (Pauschalvergütung, Baubeginnfrist, Klage auf Entschädigung, Rückübereignung binnen fünf Jahren) | `teilverwendung_spaeter`, `ktnstrg_pauschal_mindestens`

namespace AustrianLawLean.KtnStrG.Enteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.VerjaehrungKlage (endeMitCovid)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-- Ab diesem Tag gilt die modellierte Fassung (10. 3. 2017, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2017, 3, 10⟩
/-- Ab diesem Tag gilt die modellierte Fassung (1. 7. 2023, siehe `## Geltungsbeginn`). -/
def giltAb38 : Datum := ⟨2023, 7, 1⟩

/-- Ist `tag` innerhalb der Frist mit dem rechnerischen Ende `ende`? Materiellrechtliche Frist, vor deren Ablauf zu handeln ist
    (siehe `## Fristende an freien Tagen`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach Art 5 EuFrÜb auf den nächsten
    Werktag (VwGH 95/18/0786). `offen` bleiben der Karfreitag (Notifikation offen) und der 24. Dezember (§ 33 Abs 2 AVG nennt ihn, Art 5
    nicht). -/
def bisEnde (k : Fristkalender) (ende : Datum) (tag : Datum) : Wertung :=
  if tag.jahr < 2000 then .ja -- liegt vor jedem Fristende; `Datum.toTag` zählt erst ab 2000
  else (Ende.aus (Regel.zivilrecht.ende k ende.toTag).frueh (Regel.avg33.ende k ende.toTag).spaet).rechtzeitig tag.toTag

/-- **§ 38 Abs 4**: Die Pauschalvergütung in Tausendstel Cent (damit 1,5 vH ohne Rundung bleibt): 1,5 vH der Entschädigung, mindestens
    365 Euro, nur bei anwaltlicher Vertretung oder sachverständiger Beratung. `massgeblichCent` ist die festgesetzte Entschädigung,
    bei ganz oder teilweise abgewiesenem Antrag der Antrag der Straßenverwaltung (Satz 2). `none` ohne Vertretung und Beratung: Dann
    gebührt die Pauschale nach Satz 1 nicht.
    @key 20000303/p38/abs4/satz1
    @key 20000303/p38/abs4/satz2 -/
def pauschalMilliCent (vertretenOderBeraten abgewiesen : Bool) (entschaedigungCent antragCent : Nat) : Option Nat :=
  if vertretenOderBeraten then
    some (max (36500 * 1000) ((if abgewiesen then antragCent else entschaedigungCent) * 15))
  else none

/-- **§ 38 Abs 5 Satz 2**: Regel für die Baubeginnfrist in Jahren ab Rechtskraft: Sie „soll“ drei Jahre nicht überschreiten; eine
    Verlängerung aus wichtigen Gründen auf Ansuchen ist um höchstens zwei Jahre möglich (dann Regel fünf). Das „soll“ schließt eine
    längere Grundfrist nicht sicher aus.
    @key 20000303/p38/abs5/satz2 -/
def baubeginnFristRegelJahre (verlaengert : Bool) : Nat := if verlaengert then 5 else 3

/-- **§ 38 Abs 6**: Feststellung der Entschädigung beim Landesgericht binnen drei Monaten nach Zustellung des Enteignungsbescheides.
    **Lesart:** Für das Ende an einem freien Tag rechnet das Modell wie bei den anderen Fristen des Moduls (`bisEnde`); beim
    Antrag an das Landesgericht ist § 33 AVG nicht ohne Weiteres der Rahmen.
    @key 20000303/p38/abs6 -/
def gerichtlicheFestsetzungRechtzeitig (k : Fristkalender) (zustellung tag : Datum) : Option Wertung :=
  if zustellung.lt giltAb38 then none else some (bisEnde k (zustellung.plusMonate 3) tag)

/-- **Liegt `tag` in einer Frist vom `beginn` bis `ende`, wenn der Zeitraum 22. 3. bis 30. 4. 2020 nicht eingerechnet wird?** Gemeinsame
    Rechnung für beide Begleitgesetze, die denselben Zeitraum nennen: § 2 1. COVID-19-JuBG (`NOR40221458`, Gerichtsfristen) und § 2 Abs 1
    COVID-19-VwBG (`NOR40222503`, verfahrenseinleitende Anträge, § 13 Abs 8 AVG). Die Tage werden wie in
    `ABGB.VerjaehrungKlage.endeMitCovid` gezählt, das Ende an freien Tagen wie in `bisEnde`. Welches Gesetz die Frist trifft, sagt die
    aufrufende Funktion. -/
def bisEndeCovid (k : Fristkalender) (beginn ende tag : Datum) : Wertung :=
  if tag.jahr < 2000 then .ja
  else
    let e := endeMitCovid k beginn.toTag ende.toTag
    (Ende.aus e.frueh (Regel.avg33.ende k e.spaet).spaet).rechtzeitig tag.toTag

/-- **COVID-Zeitraum als offene Frage:** Lief die Frist (`beginn` bis `ende`) über den Zeitraum 22. 3. bis 30. 4. 2020, dann wird
    ein ‚verspätet‘ für die 44 Tage nach `ende` (40 Tage und Verschiebung am Ende) zu `offen`, weil nicht feststeht, ob eines der
    Begleitgesetze diese Frist erfasst. -/
def mitHemmung (beginn ende tag : Datum) (w : Wertung) : Wertung :=
  if w == .nein && beginn.le ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende && decide (2000 ≤ tag.jahr ∧ tag.toTag ≤ ende.toTag + 44) then .offen else w

/-- **§ 39 Abs 1 und 2**: Rückübereignung begehrt am `tag`. `fristgerechtBegonnen`: Mit den Arbeiten wurde **in** der (verlängerten) Baubeginnfrist
    begonnen; ein späterer Beginn zählt nicht. Fünf Jahre laufen ab dem Ablauf der (verlängerten) Baubeginnfrist
    (`fristEnde`); bei nur teilweiser Verwendung ab der Fertigstellung der Arbeiten (`fertigstellung`). `none`, wenn der Fristbeginn
    vor dem Geltungsbeginn der Fassung liegt (`## Geltungsbeginn`). `ja` heißt: nach dem Wortlaut besteht das Recht und die Frist ist
    gewahrt; die Rückerstattung der Entschädigung ist Voraussetzung der Rückübereignung, nicht des Begehrens.
    @key 20000303/p39/abs1/satz1
    @key 20000303/p39/abs2 -/
def rueckuebereignung (k : Fristkalender) (fristgerechtBegonnen teilverwendet : Bool) (fristEnde : Datum) (fertigstellung : Option Datum)
    (tag : Datum) : Option Wertung :=
  let beginn : Option Datum := if teilverwendet then fertigstellung else some fristEnde
  match beginn with
  | none => some .offen
  | some b =>
    if b.lt giltAb then none
    else if fristgerechtBegonnen && !teilverwendet then some .nein
    else if tag.le b then some (if teilverwendet then .offen else .nein)
    else some (mitHemmung b (b.plusJahre 5) tag (bisEnde k (b.plusJahre 5) tag))

/-- **§ 39 Abs 1 Satz 2 bis 4**: Die zurückzuerstattende Entschädigung: Wertverminderungen am Gegenstand mindern, Werterhöhungen zählen
    nur, soweit ein Aufwand des aus der Enteignung Berechtigten sie herbeigeführt hat, höchstens die geleistete Entschädigung (Satz 2);
    dazu die Entschädigungen für Nebenberechtigte, soweit ihr Fehlen werterhöhend ist, und sonstige Ausgleichsbeträge für wegfallende
    Nachteile (Satz 3, `weitereCent`). Gezogene Nutzungen und Zinsen sind keine Eingabe (Satz 4). Beträge in Cent.
    **Offene Lesart:** ob die Obergrenze des Satzes 2 auch für die Beträge des Satzes 3 gilt; beide Lesarten werden gerechnet,
    `none`, wenn sie auseinanderfallen.
    @key 20000303/p39/abs1/satz2
    @key 20000303/p39/abs1/satz3
    @key 20000303/p39/abs1/satz4 -/
def rueckerstattungCent (entschaedigungCent minderungCent erhoehungAufwandCent weitereCent : Nat) : Option Nat :=
  let grund := min (entschaedigungCent + erhoehungAufwandCent - minderungCent) entschaedigungCent
  if grund + weitereCent ≤ entschaedigungCent then some (grund + weitereCent) else none

/-- Art des Streits nach der Rückübereignung. -/
inductive Streit where
  /-- Streit wegen der Rückübereignung. -/
  | rueckuebereignung
  /-- Streit aus den wechselseitigen vermögensrechtlichen Ansprüchen aus Anlass der Rückübereignung. -/
  | vermoegensrechtlich
  deriving DecidableEq, Repr

/-- Wer entscheidet. -/
inductive Zustaendig where
  /-- Die Behörde, die das Enteignungserkenntnis gefällt hat. -/
  | enteignungsbehoerde
  /-- Das Landesgericht. -/
  | landesgericht
  deriving DecidableEq, Repr

/-- **§ 39 Abs 1 Satz 6 zweiter Halbsatz und Satz 7**: Zuständigkeit je Streit. Die Kosten der Rückübereignung (Satz 6 erster Halbsatz)
    trägt stets, für wen enteignet wurde; dazu ist nichts zu unterscheiden.
    @key 20000303/p39/abs1/satz6
    @key 20000303/p39/abs1/satz7 -/
def zustaendig : Streit → Zustaendig
  | .rueckuebereignung => .enteignungsbehoerde
  | .vermoegensrechtlich => .landesgericht

example : rueckerstattungCent 1000 200 0 0 = some 800 ∧ rueckerstattungCent 1000 200 500 0 = some 1000 ∧
    rueckerstattungCent 1000 300 100 100 = some 900 ∧ rueckerstattungCent 1000 0 0 50 = none ∧
    rueckerstattungCent 1000 0 500 0 = some 1000 ∧ rueckerstattungCent 1000 100 0 100 = some 1000 ∧
    rueckerstattungCent 1000 100 0 101 = none := by decide
example : zustaendig .rueckuebereignung = .enteignungsbehoerde ∧ zustaendig .vermoegensrechtlich = .landesgericht := by decide

/-- **Die Rückerstattung übersteigt ohne weitere Beträge nie die Entschädigung.** -/
theorem rueckerstattung_ohne_weitere_le (e m h n : Nat) (hn : rueckerstattungCent e m h 0 = some n) : n ≤ e := by
  unfold rueckerstattungCent at hn
  simp only [Nat.add_zero] at hn
  split at hn
  · simp only [Option.some.injEq] at hn; omega
  · cases hn

/-- **Wurde fristgerecht mit den Arbeiten begonnen und nichts nur teilweise verwendet, besteht kein Anspruch.** -/
theorem begonnen_kein_anspruch (k : Fristkalender) (f tag : Datum) (h : f.lt giltAb = false) :
    rueckuebereignung k true false f none tag = some .nein := by
  simp [rueckuebereignung, h]

/-- **Die Pauschale ist nie unter 365 Euro.** -/
theorem ktnstrg_pauschal_mindestens (a : Bool) (e x : Nat) (n : Nat) (h : pauschalMilliCent true a e x = some n) : 36500 * 1000 ≤ n := by
  simp only [pauschalMilliCent, ite_true, Option.some.injEq] at h
  omega

/-- **Die Pauschale ist die Entschädigung mal 1,5 vH, sobald diese über dem Mindestbetrag liegt** (ab 24 333,34 Euro Entschädigung). -/
theorem pauschal_ohne_hoechstbetrag (e : Nat) (h : 36500 * 1000 ≤ e * 15) :
    pauschalMilliCent true false e 0 = some (e * 15) := by
  simp [pauschalMilliCent]; omega

/-- **Bei teilweiser Verwendung zählt die Fertigstellung, nicht das Ende der Baubeginnfrist** (§ 39 Abs 2). -/
theorem teilverwendung_spaeter (k : Fristkalender) (b : Bool) (f c tag : Datum) (h : c.lt giltAb = false) (ht : tag.le c = false) :
    rueckuebereignung k b true f (some c) tag = some (mitHemmung c (c.plusJahre 5) tag (bisEnde k (c.plusJahre 5) tag)) := by
  simp [rueckuebereignung, h, ht]

/-- `pauschalMilliCent` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb38`). -/
def pauschalAm (tag : Datum) (vertretenOderBeraten abgewiesen : Bool) (entschaedigungCent antragCent : Nat) : Option (Option Nat) :=
  if tag.lt giltAb38 then none else some (pauschalMilliCent vertretenOderBeraten abgewiesen entschaedigungCent antragCent)

/-- Kalender ohne Feiertage für die Beispiele. -/
def beispielKalender : Fristkalender := {}

example : pauschalMilliCent true false 3000000 0 = some 45000000 ∧ pauschalMilliCent true false 1000000 0 = some 36500000 ∧
    pauschalMilliCent true true 1000000 4000000 = some 60000000 ∧ pauschalMilliCent false false 3000000 0 = none ∧
    pauschalAm ⟨2023, 6, 30⟩ true false 3000000 0 = none ∧ pauschalAm ⟨2023, 7, 1⟩ false false 3000000 0 = some none := by decide
example : pauschalMilliCent true false 3000000 0 = some (3000000 * 15) := pauschal_ohne_hoechstbetrag 3000000 (by decide)
example : baubeginnFristRegelJahre false = 3 ∧ baubeginnFristRegelJahre true = 5 := by decide
example : gerichtlicheFestsetzungRechtzeitig beispielKalender ⟨2025, 1, 15⟩ ⟨2025, 4, 15⟩ = some .ja ∧
    gerichtlicheFestsetzungRechtzeitig beispielKalender ⟨2025, 1, 15⟩ ⟨2025, 4, 16⟩ = some .nein ∧
    gerichtlicheFestsetzungRechtzeitig beispielKalender ⟨2023, 6, 30⟩ ⟨2023, 7, 3⟩ = none := by decide +kernel
example : rueckuebereignung beispielKalender false false ⟨2020, 5, 1⟩ none ⟨2025, 4, 30⟩ = some .ja ∧
    rueckuebereignung beispielKalender false false ⟨2020, 5, 1⟩ none ⟨2025, 5, 3⟩ = some .nein ∧
    rueckuebereignung beispielKalender false false ⟨2020, 5, 1⟩ none ⟨2020, 5, 1⟩ = some .nein ∧
    rueckuebereignung beispielKalender true false ⟨2020, 5, 1⟩ none ⟨2021, 1, 1⟩ = some .nein ∧
    rueckuebereignung beispielKalender false true ⟨2018, 5, 1⟩ none ⟨2021, 1, 1⟩ = some .offen ∧
    rueckuebereignung beispielKalender false false ⟨2016, 1, 1⟩ none ⟨2018, 1, 1⟩ = none := by decide +kernel
example : rueckuebereignung beispielKalender false true ⟨2018, 5, 1⟩ (some ⟨2021, 6, 1⟩) ⟨2024, 6, 1⟩ = some .ja := by decide +kernel
example : rueckuebereignung beispielKalender false false ⟨2018, 5, 1⟩ none ⟨2024, 6, 3⟩ = some .nein := by decide +kernel

-- Frist bis Freitag, 20. 3. 2020: am 23. 3. abgelaufen. Frist bis 6. 4. 2020: 40 Tage länger (16. 5., Samstag), also bis 18. 5.
example : bisEndeCovid beispielKalender ⟨2010, 4, 6⟩ ⟨2020, 3, 20⟩ ⟨2020, 3, 23⟩ = .nein ∧
    bisEndeCovid beispielKalender ⟨2010, 4, 6⟩ ⟨2020, 4, 6⟩ ⟨2020, 5, 18⟩ = .ja ∧
    bisEndeCovid beispielKalender ⟨2010, 4, 6⟩ ⟨2020, 4, 6⟩ ⟨2020, 5, 19⟩ = .nein := by decide +kernel

-- Grenzen von `mitHemmung`: Fristbeginn bis 30. 4. 2020, Fristende ab 22. 3. 2020, 44 Tage danach, Tag ab 2000.
example : mitHemmung ⟨2020, 4, 30⟩ ⟨2025, 4, 30⟩ ⟨2025, 5, 1⟩ .nein = .offen ∧ mitHemmung ⟨2020, 5, 1⟩ ⟨2025, 5, 1⟩ ⟨2025, 5, 2⟩ .nein = .nein ∧
    mitHemmung ⟨2017, 3, 22⟩ ⟨2020, 3, 22⟩ ⟨2020, 4, 1⟩ .nein = .offen ∧ mitHemmung ⟨2017, 3, 21⟩ ⟨2020, 3, 21⟩ ⟨2020, 4, 1⟩ .nein = .nein ∧
    mitHemmung ⟨2017, 3, 22⟩ ⟨2020, 3, 22⟩ ⟨2020, 5, 5⟩ .nein = .offen ∧ mitHemmung ⟨2017, 3, 22⟩ ⟨2020, 3, 22⟩ ⟨2020, 5, 6⟩ .nein = .nein ∧
    mitHemmung ⟨2017, 3, 22⟩ ⟨2020, 3, 22⟩ ⟨2020, 4, 1⟩ .ja = .ja ∧ mitHemmung ⟨2017, 3, 22⟩ ⟨2020, 3, 22⟩ ⟨1999, 1, 1⟩ .nein = .nein ∧
    mitHemmung ⟨2017, 3, 22⟩ ⟨2020, 3, 22⟩ ⟨2000, 1, 1⟩ .nein = .offen := by decide +kernel

-- `bisEndeCovid`: Ein Tag vor 2000 liegt vor jedem Fristende, im Jahr 2000 zählt die Frist schon.
example : bisEndeCovid beispielKalender ⟨1999, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨1999, 12, 31⟩ = .ja ∧
    bisEndeCovid beispielKalender ⟨1990, 1, 1⟩ ⟨1999, 1, 10⟩ ⟨1999, 6, 1⟩ = .ja ∧
    bisEndeCovid beispielKalender ⟨1999, 1, 1⟩ ⟨2000, 1, 10⟩ ⟨2000, 6, 1⟩ = .nein := by decide +kernel

-- Ein Tag vor 2000 liegt vor jedem Fristende, das das Modul rechnet.
example : bisEnde beispielKalender ⟨2025, 1, 1⟩ ⟨1999, 12, 31⟩ = .ja := by decide +kernel

end AustrianLawLean.KtnStrG.Enteignung
