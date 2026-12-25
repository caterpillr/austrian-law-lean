import AustrianLawLean.VbgFwG.Mitglieder
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberg, Feuerpolizeiordnung: Entschädigung, Kostentragung, Strafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Feuerpolizeiordnung (LGBl. Nr. 16/1949; Gesetzesnummer 20000264), Gesamtfassung abgerufen am
25. Dezember 2026. Dokumente: § 22 `LVB40003611`, § 32 `LVB40003643`, § 35 `LVB40003645`, § 48 `LVB40042747`, § 58 `LVB40042750`,
§ 59 `LVB40042751`.

## Geltungsbeginn

§§ 48 und 58 in der Fassung LGBl. Nr. 43/2022, in Kraft seit 1. Jänner 2023 (§ 59 Abs 4); §§ 32 und 35 in der Fassung
LGBl. Nr. 44/2013, in Kraft seit 1. Jänner 2014. Die Funktionen mit Stichtag geben davor `none`.

**§ 48 Abs 6 Feuerpolizeiordnung (Auszug):** „… ist bei sonstigem Verlust des Anspruchs innerhalb von zwei Jahren geltend
zu machen …“ und „… spätestens ein Jahr nach Geltendmachung des Anspruchs die Festsetzung der Entschädigung bei der
Bezirkshauptmannschaft beantragen.“
**§ 58 Abs 2 Feuerpolizeiordnung (Auszug):** „… mit Geldstrafen bis zu 2.000 Euro zu bestrafen.“

## Lesarten

* **Fristende an freien Tagen:** Die Fristen des Abs 6 sind Ausschlussfristen; ob ein Ende an einem freien Tag nach
  § 33 Abs 2 AVG oder Art 5 EuFrÜb rückt, ist offen (`rechtzeitigAvgOderArt5`).

## Nicht modelliert

* § 48 Abs 1 bis 5 außer der Kostenträgerschaft der Gemeinde und dem Schadenersatz, §§ 49 bis 52 (Fonds), §§ 54 bis 57
  (Behörden), § 60 (Übergang für 2013 anhängige Verfahren).
* Die Höhe der Entschädigungen.

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 in den Entscheidungstexten (Suchworte ‚Feuerpolizeiordnung Vorarlberg
Feuerwehr‘: VwGH 4, LVwG 4, ordentliche Gerichte 1, VfGH 0 Treffer). Die Treffer betreffen Bau- und andere Fragen (etwa
§§ 6, 7, 9 und 17); keine legt die hier modellierten Regeln aus. Das Modell folgt dem Wortlaut.

## Befunde

* **Zwei Fristen (`frist_zwei_jahre`):** zwei Jahre für die Geltendmachung, danach ein Jahr für die Festsetzung.
-/

-- Modultabelle: §§ 32, 35, 48, 58 Feuerpolizeiordnung Vorarlberg (Entschädigung, Fristen, Nachbarhilfe, Strafrahmen) | `frist_zwei_jahre`, `schadenersatz_gemeinde`

namespace AustrianLawLean.VbgFwG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.VbgFwG.Mitglieder

/-- § 59 Abs 4: Geltungsbeginn der Fassung LGBl. Nr. 43/2022. -/
def giltAb2023 : Datum := ⟨2023, 1, 1⟩

/-- § 32 Abs 2: Angehörige der Feuerwehr haben Anspruch auf Lohnausfall, unvermeidliche Barauslagen und ohne
Verschulden erlittene Schäden an Bekleidung und Schuhen. -/
def anspruchFeuerwehrmitglied (lohnausfall barauslagen schadenOhneVerschulden : Bool) : Bool :=
  lohnausfall || barauslagen || schadenOhneVerschulden

/-- § 32 Abs 3: Entschädigung wie in der gesetzlichen Unfallversicherung nur, soweit kein Anspruch aus dieser selbst
besteht. -/
def ersatzUnfall (imDienstVerunglueckt ausUnfallversicherung : Bool) : Bool :=
  imDienstVerunglueckt && !ausUnfallversicherung

/-- § 48 Abs 3: Die Gemeinde ersetzt den Schaden an beigestellten Sachen (§ 14 Abs 2) und durch angeordnete Maßnahmen
(§ 14 Abs 3), sofern kein anderer zu ersetzen hat und die Maßnahme nach Abs 3 nicht zum Schutz der Person, der
Hausgenossen oder des Vermögens der Geschädigten selbst erfolgte. -/
def gemeindeErsatzpflicht (anDritterSache ausMassnahme vonAndererSeite zumEigenschutz : Bool) : Bool :=
  !vonAndererSeite && (anDritterSache || (ausMassnahme && !zumEigenschutz))

/-- § 48 Abs 6 erster Satz: Geltendmachung binnen zwei Jahren ab dem auslösenden Ereignis. -/
def geltendmachungRechtzeitig (ereignis geltendmachung : Datum) : Option Wertung :=
  if Datum.lt ereignis giltAb2023 then none
  else some (rechtzeitigAvgOderArt5 (Datum.plusJahre ereignis 2) geltendmachung)

/-- § 48 Abs 6 zweiter Satz: Festsetzungsantrag bei der Bezirkshauptmannschaft spätestens ein Jahr nach Geltendmachung,
wenn keine Einigung zustande kommt. -/
def festsetzungRechtzeitig (geltendmachung antrag : Datum) : Option Wertung :=
  if Datum.lt geltendmachung giltAb2023 then none
  else some (rechtzeitigAvgOderArt5 (Datum.plusJahre geltendmachung 1) antrag)

/-- § 35 Abs 5 und 6: Nachbarhilfe im festgelegten engeren Nachbarbereich ist unentgeltlich; darüber hinaus darf Ersatz
verlangt werden (Befugnis). Nur für die Ortsfeuerwehr; eine nach § 39 Abs 2 herangezogene Betriebsfeuerwehr (§ 49 Abs 3)
ist nicht erfasst. -/
def kostenersatzVerlangbar (imEngerenNachbarbereich : Bool) : Bool := !imEngerenNachbarbereich

/-- § 58 Abs 1: ob eine Handlung strafbar ist (Auswahl der Tatbestände). -/
inductive Tatbestand where
  /-- lit a: etwa § 22 Abs 1 (Schadenfeuer nicht löschen) oder Abs 2 (nicht verständigen). -/
  | pflichtVerletzt
  /-- lit b: Anordnung nach §§ 14, 36 oder 38 und anderen nicht befolgt. -/
  | anordnungNichtBefolgt
  /-- lit e: ohne Wissen der Feuerwehr Rauch oder Licht verschuldet, die unnötig Maßnahmen auslösen. -/
  | rauchOderLicht
  /-- lit f: Medaille unbefugt getragen. -/
  | medaille
  deriving DecidableEq, Repr

/-- § 58 Abs 2 und 3: Geldstrafe bis 2000 Euro (in Cent), auch für den Versuch. Vor dem 1. Jänner 2023 `none`. -/
def hoechststrafe (_ : Tatbestand) (_versuch : Bool) (tat : Datum) : Option Nat :=
  if Datum.lt tat giltAb2023 then none else some 200000

/-- § 22 Abs 1 und 2: Wer ein Schadenfeuer entdeckt, hat es sofort zu löschen; ist zweifelhaft, ob das ohne Hilfe
gelingt, sind auch Eigentümer und Feuerwehr zu verständigen (oder für
deren zuverlässige Verständigung zu sorgen). -/
def verstaendigungspflicht (entdeckt : Bool) (loeschungZweifelhaft : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool entdeckt) loeschungZweifelhaft

/-! ## Sätze -/

/-- § 58 Abs 2 und 3: der Strafrahmen ist für jeden dieser Tatbestände und für den Versuch derselbe. -/
theorem hoechststrafe_gleich (t t' : Tatbestand) (v v' : Bool) (d : Datum) :
    hoechststrafe t v d = hoechststrafe t' v' d := rfl

/-- **Zwei Jahre, dann ein Jahr:** auch ein Ende am freien Tag (25. Dezember 2026) wird ausgewiesen. -/
theorem frist_zwei_jahre :
    geltendmachungRechtzeitig ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    geltendmachungRechtzeitig ⟨2025, 3, 1⟩ ⟨2027, 3, 3⟩ = some .nein ∧
    geltendmachungRechtzeitig ⟨2024, 12, 25⟩ ⟨2026, 12, 28⟩ = some .ja ∧
    geltendmachungRechtzeitig ⟨2024, 12, 25⟩ ⟨2026, 12, 29⟩ = some .nein ∧
    festsetzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = some .ja ∧
    festsetzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 3⟩ = some .nein ∧
    geltendmachungRechtzeitig ⟨2022, 12, 31⟩ ⟨2023, 1, 1⟩ = none := by decide +kernel

/-- **Schadenersatz der Gemeinde:** an beigestellten Sachen stets (außer anderer haftet), aus Maßnahmen nicht, wenn sie
dem Schutz der Geschädigten selbst dienten. -/
theorem schadenersatz_gemeinde :
    gemeindeErsatzpflicht true false false true = true ∧ gemeindeErsatzpflicht false true false false = true ∧
    gemeindeErsatzpflicht false true false true = false ∧ gemeindeErsatzpflicht true true true false = false := by decide

example : anspruchFeuerwehrmitglied false false false = false ∧ anspruchFeuerwehrmitglied true false false = true ∧
    ersatzUnfall true false = true ∧ ersatzUnfall true true = false ∧
    kostenersatzVerlangbar true = false ∧ kostenersatzVerlangbar false = true ∧
    verstaendigungspflicht true .ja = .ja ∧ verstaendigungspflicht true .offen = .offen ∧
    verstaendigungspflicht false .ja = .nein := by decide

example : hoechststrafe .rauchOderLicht true ⟨2027, 1, 1⟩ = some 200000 ∧
    hoechststrafe .pflichtVerletzt false ⟨2022, 12, 31⟩ = none := by decide

end AustrianLawLean.VbgFwG.Pflichten
