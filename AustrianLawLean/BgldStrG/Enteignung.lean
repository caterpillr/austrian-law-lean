import AustrianLawLean.NOeStrG.Enteignung

/-!
# Burgenländisches Straßengesetz 2005: Entschädigung, Vollzug und Rückübereignung (§§ 28, 30, 31)

Fassung: RIS, Landesrecht Burgenland, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000352. § 28 `LBG40005865` (gültig ab
1. 10. 2005), § 30 `LBG40015774`, § 31 `LBG40015775` (beide gültig ab 1. 1. 2014).
Zitate (RIS):
* **§ 28 Abs 1:** „Ist dieser Grundstücksrest unter Berücksichtigung seiner bisherigen Verwendung nicht mehr zweckmäßig nutzbar, so ist auf Verlangen des Eigentümers das ganze Grundstück einzulösen.“
* **§ 28 Abs 3:** „Wird der Enteigneten oder dem Enteigneten durch die Enteignung die den Hauptwohnsitz bildende Wohngelegenheit oder der den Unterhalt begründende Betrieb entzogen, so ist die Entschädigung unter Berücksichtigung der Bestimmung des Abs. 1 zumindest so zu bemessen, dass ihm der Erwerb einer nach Größe und Ausstattung ausreichenden Wohngelegenheit bzw. der Erwerb einer Betriebsanlage ermöglicht wird, die nach Größe und Ausstattung der enteigneten entspricht.“
* **§ 30 Abs 4:** „Der Vollzug der rechtskräftigen Enteignungsentscheidung kann jedoch nicht gehindert werden, sobald der von der Behörde ermittelte Entschädigungsbetrag oder eine Sicherheit für die erst nach Vollzug der Enteignung zu leistende Entschädigung gerichtlich erlegt ist.“
* **§ 31 Abs 1:** „Wird der Enteignungsgegenstand ganz oder zum Teil nicht für den Enteignungszweck verwendet, so kann die Enteignete oder der Enteignete die bescheidmäßige Rückübereignung des Enteignungsgegenstandes bzw. dessen Teiles nach Ablauf von drei Jahren ab Rechtskraft der Enteignungsentscheidung bei der Behörde beantragen, die unter sinngemäßer Anwendung der im Enteignungsverfahren zu beachtenden Bestimmungen des § 28 zu entscheiden hat.“ Er erlischt, wenn er nicht „binnen eines Jahres ab nachweislicher Aufforderung durch den Straßenerhalter bei der Behörde geltend macht, spätestens jedoch zehn Jahre nach Rechtskraft der Enteignungsentscheidung“; die Ausführungsfrist ist „eine angemessene, ein Jahr nicht überschreitende Ausführungsfrist“, und: „Eine Fristsetzung ist unzulässig, wenn den Straßenerhalter an der bislang nicht entsprechenden Verwendung des Enteignungsgegenstandes ein Verschulden trifft.“

Die Zeitrechnung teilt das Modul mit `NOeStrG.Enteignung` (`stand`, `entscheidung`). Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH und OGH (Rechtssätze), RIS-Normsuche vom 24. 12. 2026: `Bgld StraßenG 2005 §28` und `§31` je 0 Treffer.

## Lesarten

* Wie in `NOeStrG.Enteignung` (drei Jahre, Fristende an freien Tagen, zu frühe Aufforderung; COVID-19 nach § 2 Abs 1 Z 1 COVID-19-VwBG,
  `NOR40222503`, weil bei der Behörde zu beantragen ist). Die Ausführungsfrist wird in Burgenland
  nicht an die zehn Jahre angehängt, weil § 31 das nicht sagt (**Lesart**).

## Geltungsbeginn

§ 31 ab 1. 1. 2014 (§ 43 Abs 4 nennt § 31 Abs. 1 bis 3), für frühere Tage `none`. § 28 ab 1. 10. 2005. § 42 Abs 6 erstreckt die
Rückübereignung auch auf für Bundesstraßen enteignete, dem Land übertragene Liegenschaften; das Modell fragt nicht nach der Herkunft.

## Befunde

* **Die Ausführungsfrist ist in Burgenland auf ein Jahr begrenzt (`ausfuehrungsfrist_hoechstens_ein_jahr`, ausgewiesen), in Niederösterreich und Salzburg nicht.**
* **Ein neuer Hauptwohnsitz oder Betrieb hebt die Entschädigung auf mindestens die Kosten des Ersatzes (`ersatz_mindestens`, ausgewiesen).**

## Nicht modelliert

* § 27 Abs 1: Zwecke und Gegenstände der Enteignung; Notwendigkeit ist Wertung
* § 28 Abs 2: wer Enteigneter ist
* § 30 Abs 1: Verfahren nach dem EisbEG
* § 30 Abs 3: Beschwerde an das Landesverwaltungsgericht, Frist nach dem VwGVG (nicht gelesen)
* § 31 Abs 3: Verständigung der Nebenberechtigten und ihre Dreimonatsfrist
* § 31 Abs 5: Veräußerungsverbot und Haftung
* Die Rückersatzfestsetzung im Einzelnen außer der Obergrenze (`rueckersatzCent`), die Ratenzahlung bei unbilligen Härten.
* § 28 Abs 3 Satz 2: Rücksicht auf die Wohnversorgung der Bestandnehmer und Nutzungsberechtigten.
-/

-- Modultabelle: §§ 28, 30, 31 Burgenländisches Straßengesetz 2005 (Mindestentschädigung bei Wohnung oder Betrieb, Vollzug, Rückübereignung) | `ausfuehrungsfrist_hoechstens_ein_jahr`, `ersatz_mindestens`

namespace AustrianLawLean.BgldStrG.Enteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.KtnStrG.Enteignung (rueckerstattungCent)
open AustrianLawLean.NOeStrG.Enteignung (Ergebnis Stand stand entscheidung fristWahrt beispielKalender)

/-- Ab diesem Tag gilt § 31 in der modellierten Fassung. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-- **§ 31 Abs 1**: Antrag auf Rückübereignung am `tag`. `ausfuehrung`: `none`, wenn keine Ausführungsfrist bestimmt und keine zu bestimmen ist, sonst ob sie eingehalten
    wurde. `none` vor dem 1. 1. 2014. -/
def rueckuebereignung (k : Fristkalender) (nichtVerwendet : Wertung) (rechtskraft : Datum) (aufforderung : Option Datum)
    (ausfuehrung : Option Wertung) (tag : Datum) : Option Ergebnis :=
  if tag.lt giltAb then none
  else some (entscheidung nichtVerwendet
    (stand k rechtskraft (rechtskraft.plusJahre 3) (some (rechtskraft.plusJahre 10)) aufforderung tag) ausfuehrung)

/-- **§ 31 Abs 1**: Die Ausführungsfrist ist zu bestimmen, wenn die Verwendung unmittelbar bevorsteht oder aus nicht zu vertretenden
    Gründen vorläufig unmöglich ist, aber in absehbarer Zeit erfolgt, und den Straßenerhalter kein Verschulden trifft. -/
def ausfuehrungsfristZuBestimmen (verschulden bevorstehend unmoeglichOhneVertreten absehbar : Wertung) : Wertung :=
  verschulden.nicht.und (bevorstehend.oder (unmoeglichOhneVertreten.und absehbar))

/-- **§ 31 Abs 1**: Die Ausführungsfrist dauert höchstens ein Jahr, von ihrem `beginn` bis zu ihrem `ende`. `none` vor dem 1. 1. 2014. -/
def ausfuehrungsfristZulaessig (beginn ende : Datum) : Option Bool :=
  if beginn.lt giltAb then none else some (ende.le (beginn.plusJahre 1))

/-- **§ 30 Abs 4**: Der Vollzug kann nicht gehindert werden, sobald Betrag oder Sicherheit gerichtlich erlegt ist (rechtskräftige
    Entscheidung). `false` heißt nur, dass diese Sperre nicht greift, nicht dass der Vollzug unzulässig ist. -/
def vollzugNichtHinderbar (rechtskraeftig betragErlegt sicherheitErlegt : Bool) : Bool :=
  rechtskraeftig && (betragErlegt || sicherheitErlegt)

/-- **§ 31 Abs 2**: Rückersatz in Cent. Werterhöhungen zählen nur, soweit ein Aufwand des aus der Enteignung Berechtigten sie herbeigeführt
    hat; `weitere` sind die Beträge für Nebenberechtigte, wenn ihr Nichtaufleben werterhöhend ist. `none`, wenn offen ist, ob die
    Obergrenze auch diese erfasst. -/
def rueckersatzCent (entschaedigung minderung erhoehungAufwand weitere : Nat) : Option Nat :=
  rueckerstattungCent entschaedigung minderung erhoehungAufwand weitere

example : rueckersatzCent 100000 20000 0 0 = some 80000 ∧ rueckersatzCent 100000 0 30000 0 = some 100000 ∧
    rueckersatzCent 100000 0 0 1 = none := by decide

/-- **§ 28 Abs 3**: Mindestentschädigung in Cent bei Entzug der Hauptwohnung oder des den Unterhalt begründenden Betriebs: wenigstens
    die Kosten des Erwerbs (`ersatzCent`): bei der Wohnung einer nach Größe und Ausstattung ausreichenden Wohngelegenheit, beim Betrieb
    einer Betriebsanlage, die der enteigneten entspricht. Die Funktion entfaltet nur das „zumindest“ (ausgewiesen). -/
def entschaedigungMindestens (entzogen : Bool) (schadenCent ersatzCent : Nat) : Nat :=
  if entzogen then max schadenCent ersatzCent else schadenCent

/-- **§ 28 Abs 1**: Ganzes Grundstück einlösen, wie in Niederösterreich (`NOeStrG.Enteignung.restEinzuloesen`). -/
def restEinzuloesen (verlangt : Bool) (nichtMehrNutzbar : Wertung) : Wertung :=
  AustrianLawLean.NOeStrG.Enteignung.restEinzuloesen verlangt nichtMehrNutzbar

/-- Ausgewiesen: folgt aus der Definition. -/
theorem ersatz_mindestens (s e : Nat) : e ≤ entschaedigungMindestens true s e ∧ s ≤ entschaedigungMindestens true s e := by
  simp [entschaedigungMindestens]; omega

/-- Ausgewiesen: folgt aus der Definition. -/
theorem ausfuehrungsfrist_hoechstens_ein_jahr (b e : Datum) (h : ausfuehrungsfristZulaessig b e = some true) :
    e.le (b.plusJahre 1) = true := by
  unfold ausfuehrungsfristZulaessig at h
  split at h
  · simp at h
  · exact Option.some.inj h

/-- **Verschulden schließt die Fristsetzung aus.** -/
theorem bgld_verschulden_keine_frist (b u a : Wertung) : ausfuehrungsfristZuBestimmen .ja b u a = .nein := by
  cases b <;> cases u <;> cases a <;> rfl

/-- **Ohne gerichtlichen Erlag greift die Sperre nie.** -/
theorem ohne_erlag_keine_sperre (r : Bool) : vollzugNichtHinderbar r false false = false := by
  cases r <;> rfl

example : entschaedigungMindestens true 5000000 8000000 = 8000000 ∧ entschaedigungMindestens false 5000000 8000000 = 5000000 := by decide
example : vollzugNichtHinderbar true false true = true ∧ vollzugNichtHinderbar false true true = false := by decide
example : ausfuehrungsfristZulaessig ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ = some true ∧
    ausfuehrungsfristZulaessig ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ = some false ∧
    ausfuehrungsfristZulaessig ⟨2013, 1, 15⟩ ⟨2013, 6, 1⟩ = none := by decide
example : ausfuehrungsfristZuBestimmen .nein .nein .ja .ja = .ja ∧ ausfuehrungsfristZuBestimmen .nein .nein .nein .ja = .nein := by decide
example : ausfuehrungsfristZuBestimmen .ja .ja .ja .ja = .nein := bgld_verschulden_keine_frist _ _ _
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none none ⟨2024, 3, 1⟩ = some .zuFrueh ∧
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none none ⟨2024, 3, 2⟩ = some .stattzugeben ∧
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none none ⟨2031, 3, 4⟩ = some .erloschen ∧
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none (some .ja) ⟨2024, 3, 4⟩ = some .abzuweisen ∧
    rueckuebereignung beispielKalender .ja ⟨2010, 3, 1⟩ none none ⟨2013, 12, 31⟩ = none := by decide
example : restEinzuloesen true .ja = .ja ∧ restEinzuloesen false .ja = .nein := by decide

end AustrianLawLean.BgldStrG.Enteignung
