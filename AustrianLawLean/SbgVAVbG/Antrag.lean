import AustrianLawLean.SbgVAVbG.Volksbegehren

/-!
# Salzburger Volksbegehren: Antragsberechtigung, Gesetzesantrag, Mängel und Feststellung (§§ 2, 18, 19 Sbg. VAVbG)

Fassung: RIS, Landesrecht in der geltenden Fassung am 25. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Gesetzesnummer `10000485`. Dokumentnummern: § 2 `LSB12005708`, § 18 `LSB40012611`, § 19 `LSB40015526`, § 24
`LSB40015527`.

Zitate:
* **§ 2 Abs 1 Sbg. VAVbG:** „Den Gegenstand von Volksabstimmungen und Volksbegehren bilden Angelegenheiten der Landesgesetzgebung.“
* **§ 18 Abs 2 Satz 1:** „Der Gesetzesantrag hat entweder als Gesetzentwurf, der den Gegenstand der Beschlußfassung im Landtag bilden soll,
  abgefaßt zu sein oder in der nicht in Gesetzesform gefaßten, im Antrag deutlich hervorgehobenen genauen Darstellung einer inhaltlich
  bestimmten Gesetzesmaßnahme zu bestehen.“
* **§ 18 Abs 2 Satz 2:** „Begründende Ausführungen sind in den Gesetzesantrag selbst nicht aufzunehmen, sie können jedoch gesondert im Antrag
  enthalten sein oder diesem beigeschlossen werden.“
* **§ 19 Abs 1 Satz 2:** „Als behebbar gilt dabei ein Mangel, der den Inhalt des Antrages nicht ändert und nicht die Unterstützungserklärungen
  betrifft.“
* **§ 19 Abs 2 Satz 1:** „Erfüllt der Antrag - allenfalls nach erfolgter Verbesserung - die gesetzlichen Erfordernisse (insbesondere jene
  der §§ 2 und 18), so liegt ein Volksbegehren vor.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 19 gilt in der jetzigen Fassung seit dem 1. Jänner 2014 (§ 24 Abs 2), § 18 seit dem 1. Juni 2011 (`SbgVAVbG.Volksbegehren`). Die früheren Fassungen sind nicht gelesen: `feststellung` nimmt den Tag der Einbringung und gibt vor dem 1. Jänner 2014 `none`.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS beim Verfassungsgerichtshof, beim Verwaltungsgerichtshof und bei den Landesverwaltungsgerichten
(Rechtssätze und Entscheidungstexte) mit ‚Volksbegehren‘ UND ‚Verbesserung‘, UND ‚Bestätigung‘ UND ‚Wählerevidenz‘, UND ‚Bevollmächtigte‘.
Unter den angezeigten Treffern (höchstens zehn je Abfrage) ist nach Gericht und Geschäftszahl keine Entscheidung zum Salzburger Gesetz erkennbar;
die Entscheidungstexte sind nicht gelesen.

## Befunde

* **Ein Mangel, der den Inhalt ändern würde oder die Unterstützungserklärungen betrifft, lässt sich nicht beheben (`nicht_behebbar_scheitert`).**
  Verletzt er ein Erfordernis, liegt auch nach einer Nachreichung im Modell kein Volksbegehren vor (Annahme 1).
* **Ein Mangel schadet nur, wenn er ein Erfordernis verletzt (`feststellung_gdw`).** Ob er das tut, ist eine Eingabe.

**Annahmen (Lesarten):**
(1) „allenfalls nach erfolgter Verbesserung“ meint nur die Verbesserung nach Abs 1 Satz 2, also bei behebbaren Mängeln. Gegenlesart: auch eine
freiwillig nachgebesserte, nicht behebbare Schwäche zählt.
(2) Ob der Gegenstand eine Angelegenheit der Landesgesetzgebung ist (§ 2 Abs 1), ob eine Darstellung „genau“ und „inhaltlich bestimmt“ ist und
ob ein Mangel den Inhalt ändert, sind Eingaben.

## Nicht modelliert

* Die Behebung nach § 13 Abs 3 AVG (Frist, Aufforderung) und die Zustellung des Bescheids an die Landesregierung (§ 19 Abs 2 Satz 3).
* Die Stimm- und Antragsberechtigung (§ 3 Abs 1 und 2: Wahlberechtigung am Abstimmungstag bzw. am Tag der Antragstellung, nach § 20 LTWO 1998).
* Die Zahl der Unterstützungserklärungen (§ 18 Abs 3) steht in `SbgVAVbG.Volksbegehren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 18, 19 Sbg. VAVbG (Antrag, Mängel, Feststellung) | `feststellung_gdw`, `nicht_behebbar_scheitert`, `form_grenzen`

namespace AustrianLawLean.SbgVAVbG.Antrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgVAVbG.Volksbegehren

/-- § 24 Abs 2: Beginn der jetzigen Fassung von § 19. -/
def geltungsbeginnFeststellung : Datum := ⟨2014, 1, 1⟩

/-- § 18 Abs 2 Satz 1: die zwei zulässigen Formen des Gesetzesantrags. -/
inductive Form where
  /-- Ein Gesetzentwurf. -/
  | entwurf
  /-- Keine Gesetzesform: `deutlich` hervorgehoben, `genau` dargestellt und `bestimmt` (inhaltlich bestimmte Gesetzesmaßnahme). -/
  | darstellung (deutlich genau bestimmt : Bool)

/-- § 18 Abs 2 Satz 1 und 2: die Form ist zulässig und der Gesetzesantrag selbst enthält keine Begründung. -/
def formGewahrt (f : Form) (begruendungImAntragstext : Bool) : Bool :=
  !begruendungImAntragstext &&
    match f with
    | .entwurf => true
    | .darstellung d g b => d && g && b

/-- Entwurf und vollständige Darstellung ja; ohne deutliche Hervorhebung oder mit Begründung im Antragstext nein. -/
theorem form_grenzen :
    formGewahrt .entwurf false = true ∧ formGewahrt (.darstellung true true true) false = true ∧
    formGewahrt (.darstellung false true true) false = false ∧ formGewahrt (.darstellung true false true) false = false ∧
    formGewahrt (.darstellung true true false) false = false ∧ formGewahrt .entwurf true = false := by
  decide

/-- Ein bei der Prüfung nach § 19 Abs 1 festgestellter Mangel. -/
structure Mangel where
  aendertInhalt : Bool
  betrifftErklaerungen : Bool
  /-- § 19 Abs 2 Satz 1: Der Antrag erfüllt wegen des Mangels ein gesetzliches Erfordernis nicht. -/
  verletztErfordernis : Bool
  /-- Der Mangel wurde verbessert. -/
  behoben : Bool

/-- § 19 Abs 1 Satz 2: behebbar ist, was weder den Inhalt ändert noch die Unterstützungserklärungen betrifft. -/
def behebbar (m : Mangel) : Bool := !m.aendertInhalt && !m.betrifftErklaerungen

/-- Die Angaben zum Antrag, soweit §§ 2, 3 und 18 sie verlangen. -/
structure Antrag where
  /-- § 2 Abs 1: Angelegenheit der Landesgesetzgebung. -/
  landesgesetzgebung : Bool
  form : Form
  begruendungImAntragstext : Bool
  /-- § 18 Abs 4: die Zahl der als Stellvertreter bezeichneten weiteren Antragsteller (ohne den Bevollmächtigten). -/
  stellvertreter : Nat
  /-- § 18 Abs 4: eines der Antragsteller ist als Bevollmächtigter bezeichnet (eine andere Person zählt nicht). -/
  vertreterBezeichnet : Bool
  /-- § 18 Abs 3 Satz 1: die erforderliche Zahl an Unterstützungen (`SbgVAVbG.Volksbegehren.antragReicht`). -/
  unterstuetzungen : Nat

/-- § 19 Abs 2 Satz 1: die gesetzlichen Erfordernisse ohne die Mängel. Mehr als zwei Stellvertreter lässt der Text offen
    (`stellvertreterZulaessig`). -/
def erfordernisse (a : Antrag) : Wertung.Wertung :=
  if !(a.landesgesetzgebung && formGewahrt a.form a.begruendungImAntragstext && a.vertreterBezeichnet && antragReicht a.unterstuetzungen)
  then .nein
  else stellvertreterZulaessig a.stellvertreter

/-- § 19 Abs 2 Satz 1: Ein Mangel steht nicht entgegen, wenn er kein Erfordernis verletzt oder behebbar und behoben ist. -/
def unschaedlich (m : Mangel) : Bool := !m.verletztErfordernis || (behebbar m && m.behoben)

/-- § 19 Abs 2 Satz 1: liegt nach allfälliger Verbesserung ein Volksbegehren vor? `none` vor dem 1. Jänner 2014. -/
def feststellung (einbringung : Datum) (a : Antrag) (maengel : List Mangel) : Option Wertung.Wertung :=
  if Datum.le geltungsbeginnFeststellung einbringung then
    some (if maengel.all unschaedlich then erfordernisse a else .nein)
  else none

/-- § 19 Abs 1 und 2: `ja` genau, wenn kein Mangel entgegensteht und die Erfordernisse erfüllt sind. -/
theorem feststellung_gdw (t : Datum) (a : Antrag) (ms : List Mangel) (h : Datum.le geltungsbeginnFeststellung t = true) :
    feststellung t a ms = some .ja ↔ (∀ m ∈ ms, unschaedlich m = true) ∧ erfordernisse a = .ja := by
  simp only [feststellung, h, ite_true, Option.some.injEq]
  split
  · next hb => exact ⟨fun hc => ⟨List.all_eq_true.mp hb, hc⟩, fun hc => hc.2⟩
  · next hb =>
    constructor
    · intro hc; cases hc
    · intro hc; exact absurd (List.all_eq_true.mpr hc.1) hb

/-- § 19 Abs 1: ein nicht behebbarer Mangel, der ein Erfordernis verletzt, führt zum Nein, auch wenn er nachgereicht wurde (Annahme 1). -/
theorem nicht_behebbar_scheitert (t : Datum) (a : Antrag) (ms : List Mangel) (m : Mangel) (hm : m ∈ ms)
    (hv : m.verletztErfordernis = true) (hn : behebbar m = false) (h : Datum.le geltungsbeginnFeststellung t = true) :
    feststellung t a ms = some .nein := by
  have : ms.all unschaedlich = false := by
    rw [List.all_eq_false]
    exact ⟨m, hm, by simp [unschaedlich, hv, hn]⟩
  simp [feststellung, h, this]

/-- Ein vollständiger Antrag mit 10 000 Unterstützungen. -/
def beispielAntrag : Antrag :=
  ⟨true, .entwurf, false, 2, true, 10000⟩

/-- Grenzen: behebbarer und behobener Mangel schadet nicht, ein offener schon; ein Mangel ohne verletztes Erfordernis (eine einzelne
    fehlerhafte Erklärung neben genügend gültigen) schadet nicht; 9 999 reichen nicht; ein Stellvertreter zu wenig; drei sind offen;
    vor 2014 `none`. -/
theorem feststellung_grenzen :
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [] = some .ja ∧
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [⟨false, false, true, true⟩] = some .ja ∧
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [⟨false, false, true, false⟩] = some .nein ∧
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [⟨true, false, true, true⟩] = some .nein ∧
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [⟨false, true, true, true⟩] = some .nein ∧
    feststellung ⟨2027, 3, 1⟩ beispielAntrag [⟨false, true, false, false⟩] = some .ja ∧
    feststellung ⟨2027, 3, 1⟩ { beispielAntrag with unterstuetzungen := 9999 } [] = some .nein ∧
    feststellung ⟨2027, 3, 1⟩ { beispielAntrag with stellvertreter := 1 } [] = some .nein ∧
    feststellung ⟨2027, 3, 1⟩ { beispielAntrag with stellvertreter := 3 } [] = some .offen ∧
    feststellung ⟨2027, 3, 1⟩ { beispielAntrag with landesgesetzgebung := false } [] = some .nein ∧
    feststellung ⟨2013, 12, 31⟩ beispielAntrag [] = none ∧
    feststellung ⟨2014, 1, 1⟩ beispielAntrag [] = some .ja := by
  decide +kernel

end AustrianLawLean.SbgVAVbG.Antrag
