import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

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

## Geltungsbeginn

§ 38 ist erst ab 1. 7. 2023 modelliert (frühere Fassung ab 10. 3. 2017, `LKT40011371`, nicht ausgewertet), § 39 ab 10. 3. 2017. Vor dem
jeweiligen Tag sagen die Funktionen `none`.

## Befunde

* **Die Rückübereignung läuft ab dem Ende der Baubeginnfrist, bei teilweiser Verwendung erst ab der Fertigstellung (`teilverwendung_spaeter`).**
* **Die Pauschalvergütung hat einen Mindestbetrag von 365 Euro, aber keinen Höchstbetrag (`pauschal_mindestens`).**

## Nicht modelliert

* @nicht-modelliert 20000303/p38/abs1: Antragstellung und Beilagen, Verfahrensablauf der Behörde ohne Frist, Zahl oder Ausnahme für die modellierten Fragen
* @nicht-modelliert 20000303/p38/abs2: Zuständigkeit für Notwendigkeit und Umfang, Verfahrensablauf der Behörde ohne Frist, Zahl oder Ausnahme für die modellierten Fragen
* @nicht-modelliert 20000303/p38/abs3: Bestimmung der Entschädigung durch Sachverständige nach dem EisbEG, das nicht gelesen ist
* @nicht-modelliert 20000303/p38/abs7: Vollzug nach Erlag, in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p38/abs8: Verweis auf das Verfahren nach dem EisbEG, das nicht gelesen ist
* **COVID-19:** Lief die Frist über den 22. 3. bis 30. 4. 2020, antwortet das Modell in den 44 Tagen nach dem rechnerischen Ende `offen`
  (`mitHemmung`); die Rechtsfrage ist nicht geprüft.
* § 36, § 37 (Enteignung und Entschädigung), § 38 Abs 1 bis 3, 7 und 8 (Verfahren, Vollzug), die Höhe des Rückersatzes und die Ratenzahlung des § 39 Abs 1 Satz 2 bis 5.
* Ob eine wichtige Verlängerung bewilligt wird (Ermessen): die bewilligte Verlängerung ist Eingabe.
-/

-- Modultabelle: §§ 38, 39 Kärntner Straßengesetz 2017 (Pauschalvergütung, Baubeginnfrist, Klage auf Entschädigung, Rückübereignung binnen fünf Jahren) | `teilverwendung_spaeter`, `pauschal_mindestens`

namespace AustrianLawLean.KtnStrG.Enteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-- Ab diesem Tag gilt die modellierte Fassung (10. 3. 2017, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2017, 3, 10⟩
/-- Ab diesem Tag gilt die modellierte Fassung (1. 7. 2023, siehe `## Geltungsbeginn`). -/
def giltAb38 : Datum := ⟨2023, 7, 1⟩

/-- Ist `tag` innerhalb der Frist mit dem rechnerischen Ende `ende`? Bis zum rechnerischen Tag `ja`, nach dem verschobenen Tag
    (§ 33 Abs 2 AVG) `nein`, dazwischen `offen`: Ob §§ 38, 39 die Verschiebung mitmeinen, sagt das Gesetz nicht. -/
def bisEnde (k : Fristkalender) (ende : Datum) (tag : Datum) : Wertung :=
  if tag.jahr < 2000 then .ja -- liegt vor jedem Fristende; `Datum.toTag` zählt erst ab 2000
  else (Ende.aus ende.toTag (Regel.avg33.ende k ende.toTag).spaet).rechtzeitig tag.toTag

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

/-- **COVID-Unterbrechung als offene Frage:** Lief die Frist (`beginn` bis `ende`) über den Zeitraum 22. 3. bis 30. 4. 2020, dann wird
    ein ‚verspätet‘ für die 44 Tage nach `ende` (40 Tage und Verschiebung am Ende) zu `offen`: Ob das Verwaltungsrechtliche
    COVID-19-Begleitgesetz diese Frist erfasst (Text hier nicht gelesen), entscheidet das Modell nicht. -/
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

/-- **Wurde fristgerecht mit den Arbeiten begonnen und nichts nur teilweise verwendet, besteht kein Anspruch.** -/
theorem begonnen_kein_anspruch (k : Fristkalender) (f tag : Datum) (h : f.lt giltAb = false) :
    rueckuebereignung k true false f none tag = some .nein := by
  simp [rueckuebereignung, h]

/-- **Die Pauschale ist nie unter 365 Euro.** -/
theorem pauschal_mindestens (a : Bool) (e x : Nat) (n : Nat) (h : pauschalMilliCent true a e x = some n) : 36500 * 1000 ≤ n := by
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

end AustrianLawLean.KtnStrG.Enteignung
