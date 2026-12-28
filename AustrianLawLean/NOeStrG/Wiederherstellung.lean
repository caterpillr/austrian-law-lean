import AustrianLawLean.NOeStrG.Enteignung

/-!
# NÖ Straßengesetz 1999: Rechte Dritter und Veräußerung bei Rückübereignung, Beseitigung und Ersitzung (§§ 11a, 13b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich (CC BY 4.0), Gesetzesnummer 20000791, abgerufen am 28. Dezember 2026. § 11a `LNO40007538`
(seit 1. 1. 2015), § 13b `LNO40082854` (seit 1. 1. 2026).

Zitate (RIS):
* **§ 11a Abs 4:** „Beantragen sie innerhalb von drei Monaten die Wiederherstellung ihrer Rechte, sind ihnen diese in sinngemäßer Anwendung der Abs. 2, 3, 6 und 7 im Rückübereignungsbescheid zuzuerkennen.“
* **§ 11a Abs 5:** „Bis zum Erlöschen des Rückübereignungsanspruches ist die Veräußerung des Enteignungsgegenstandes durch den Straßenerhalter unzulässig, es sei denn, der Rückübereignungsberechtigte hat auf seinen Anspruch verzichtet. Eine entgegen dieser Bestimmung vorgenommene Veräußerung ist nichtig.“
* **§ 11a Abs 7:** „Mit Rechtskraft der Entscheidung über die Rücküberenteignung und vollständiger Leistung oder Sicherstellung des Rückersatzes sind die früheren Rechte des Enteigneten wiederhergestellt und die seit der Enteignung begründeten dinglichen Rechte hinsichtlich des Enteignungsgegenstandes erloschen.“
* **§ 13b Abs 4:** „Die Behörde hat auf Antrag des Straßenerhalters die Beseitigung eines durch vorschriftswidriges Verhalten herbeigeführten Zustandes auf Kosten des Betroffenen anzuordnen.“

## Rechtsprechung

VwGH-Normsuche vom 28. 12. 2026: ‚LStG NÖ 1999 §11a‘ 0 Treffer; ‚§13b‘ drei Rechtssätze zu einer Entscheidung (VwGH 21. 10. 2014,
2012/03/0178, zum Ersitzungsverbot an einer Eisenbahnkreuzung, auf die das Gesetz nicht anzuwenden war; siehe
`NOeStrG.Bauabstand`). Zu den modellierten Sätzen wurde nichts Weiteres gefunden.

## Geltungsbeginn

Stichtag: § 11a ab 1. 1. 2015 (`Enteignung.giltAb`), § 13b ab 1. 1. 2026 (`giltAb13b`); davor `none`. `genugtuung` und
`rechteWiederhergestellt` haben keinen Stichtag und beschreiben nur die modellierte Fassung. § 27 Abs 3 nennt für die Fassung seit
2026 nur § 13b Abs 1; dass Abs 4 und 5 früher anders lauteten, ist damit nicht gesagt (nicht gelesen). Frühere Fassungen sind nicht
ausgewertet. Nach § 26 Abs 1 werden beim Inkrafttreten des Gesetzes anhängige Verfahren nach der bisherigen Rechtslage zu Ende
geführt und Bescheide bleiben bestehen; das ist nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der drei Monate (§ 11a Abs 4):** Der Absatz nennt keinen Anfang. Das Modell rechnet ab der Verständigung (bei öffentlicher
  Bekanntmachung ab dem Tag, an dem sie als bewirkt gilt, den der Aufrufer angibt); das ist eine Lesart. Für einen Antrag vor der
  Verständigung antwortet es `offen`.

* **Ersitzung an anderen Straßen (§ 13b Abs 5):** Der Paragraph heißt ‚Bauten an Landesstraßen‘; der Absatz selbst nennt die
  Straßenart nicht. Für andere Straßen als Landesstraßen antwortet das Modell `none`.

## Befunde

* **Ein Verzicht des Berechtigten hebt das Veräußerungsverbot auch dann auf, wenn der Anspruch noch besteht (`verzicht_genuegt`).**

## Nicht modelliert

* § 11a Abs 4 Satz 1 und 2: Verständigung und öffentliche Bekanntmachung selbst; die Voraussetzungen der ‚sinngemäßen Anwendung‘
  der Abs 2, 3, 6 und 7 auf die Wiederherstellung.
* § 11a Abs 6: Ratenzahlung bei unbilligen Härten; die Rechnung des Rückersatzes steht in `NOeStrG.Enteignung`.
* @nicht-modelliert 20000791/p11a/abs4/satz1: Verständigung der dinglich Berechtigten, selbst nicht gerechnet
* @nicht-modelliert 20000791/p11a/abs4/satz2: öffentliche Bekanntmachung an unbekannte Berechtigte
* @nicht-modelliert 20000791/p11a/abs7/satz2: Herstellung des Grundbuchstandes
* Höhe der Genugtuung (§ 1323 ABGB).
* @nicht-modelliert 20000791/p11a/abs1: Antrag auf Rückübereignung, steht in `NOeStrG.Enteignung`
* @nicht-modelliert 20000791/p11a/abs2: Erlöschen des Anspruchs, steht in `NOeStrG.Enteignung`
* @nicht-modelliert 20000791/p11a/abs3: Ausführungsfrist, steht in `NOeStrG.Enteignung`
* @nicht-modelliert 20000791/p11a/abs6: Rückersatz, steht in `NOeStrG.Enteignung`
* @nicht-modelliert 20000791/p13b/abs1: Bauverbot an Landesstraßen, steht in `NOeStrG.Bauabstand`
* @nicht-modelliert 20000791/p13b/abs2: Zustimmung des Straßenerhalters, steht in `NOeStrG.Bauabstand`
* @nicht-modelliert 20000791/p13b/abs3: Messpunkt, steht in `NOeStrG.Bauabstand`
-/

-- Modultabelle: §§ 11a Abs 4, 5, 7 und 13b Abs 4, 5 NÖ Straßengesetz 1999 (Wiederherstellung, Veräußerungsverbot, Beseitigung, keine Ersitzung) | `verzicht_genuegt`, `nichtig_ohne_verzicht`

namespace AustrianLawLean.NOeStrG.Wiederherstellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)

/-! ## § 11a Abs 4: Wiederherstellung der Rechte dinglich Berechtigter -/

/-- **§ 11a Abs 4**: Ist der Antrag auf Wiederherstellung am `tag` rechtzeitig? Drei Monate ab der Verständigung (Lesart, siehe
    `## Spannungen`). `none`: vor der Fassung. Ein Tag vor der Verständigung ist `offen`.
    @key 20000791/p11a/abs4/satz3 -/
def wiederherstellungRechtzeitig (k : Fristkalender) (verstaendigt tag : Datum) : Option Wertung :=
  if Datum.lt verstaendigt Enteignung.giltAb then none
  else if Datum.lt tag verstaendigt then some offen
  else some (Enteignung.fristWahrtOffen k verstaendigt (verstaendigt.plusMonate 3) tag)

/-- Drei Monate: am letzten Tag ja, am Tag danach nein; vor der Verständigung offen. -/
example : wiederherstellungRechtzeitig {} ⟨2026, 1, 12⟩ ⟨2026, 4, 13⟩ = some ja
    ∧ wiederherstellungRechtzeitig {} ⟨2026, 1, 12⟩ ⟨2026, 4, 14⟩ = some nein
    ∧ wiederherstellungRechtzeitig {} ⟨2026, 1, 12⟩ ⟨2026, 1, 11⟩ = some offen
    ∧ wiederherstellungRechtzeitig {} ⟨2014, 12, 31⟩ ⟨2015, 1, 5⟩ = none := by decide +kernel

/-! ## § 11a Abs 5: Veräußerungsverbot -/

/-- Was mit einer Veräußerung durch den Straßenerhalter ist. -/
inductive Wirkung where
  | zulaessig
  /-- Entgegen dem Verbot vorgenommen: nichtig. -/
  | nichtig
  | offen
  deriving DecidableEq, Repr

/-- **§ 11a Abs 5 Satz 1 und 2**: Veräußerung des Enteignungsgegenstandes durch den Straßenerhalter am `tag`. `erloschen`: Ist der
    Rückübereignungsanspruch erloschen? `verzichtet`: Hat der Berechtigte verzichtet? `none`: vor der Fassung.
    @key 20000791/p11a/abs5/satz1
    @key 20000791/p11a/abs5/satz2 -/
def veraeusserung (tag : Datum) (erloschen : Wertung) (verzichtet : Bool) : Option Wirkung :=
  if Datum.lt tag Enteignung.giltAb then none
  else some <|
    if verzichtet then .zulaessig
    else match erloschen with
      | ja => .zulaessig
      | nein => .nichtig
      | Wertung.offen => .offen

/-- **Der Verzicht genügt, auch wenn der Anspruch nicht erloschen ist.** -/
theorem verzicht_genuegt (tag : Datum) (e : Wertung) (h : Datum.lt tag Enteignung.giltAb = false) :
    veraeusserung tag e true = some .zulaessig := by
  simp [veraeusserung, h]

/-- **Ohne Verzicht ist die Veräußerung vor dem Erlöschen nichtig.** -/
theorem nichtig_ohne_verzicht (tag : Datum) (h : Datum.lt tag Enteignung.giltAb = false) :
    veraeusserung tag nein false = some .nichtig := by
  simp [veraeusserung, h]

example : veraeusserung ⟨2026, 1, 1⟩ nein true = some .zulaessig := verzicht_genuegt _ _ (by decide)
example : veraeusserung ⟨2026, 1, 1⟩ nein false = some .nichtig := nichtig_ohne_verzicht _ (by decide)
example : veraeusserung ⟨2026, 1, 1⟩ ja false = some .zulaessig ∧ veraeusserung ⟨2026, 1, 1⟩ offen false = some .offen
    ∧ veraeusserung ⟨2014, 12, 31⟩ ja true = none := by decide

/-- **§ 11a Abs 5 Satz 3**: Hat der Straßenerhalter volle Genugtuung zu leisten? Wenn dem gutgläubigen Erwerber durch eine nichtige
    Veräußerung ein Schaden entstanden ist. `nein` heißt nur: nicht nach Abs 5.
    @key 20000791/p11a/abs5/satz3 -/
def genugtuung (w : Wirkung) (gutglaeubig : Wertung) (schadenDadurch : Bool) : Wertung :=
  if !schadenDadurch then nein
  else match w with
    | .zulaessig => nein
    | .nichtig => gutglaeubig
    | .offen => und offen gutglaeubig

example : genugtuung .nichtig ja true = ja ∧ genugtuung .nichtig nein true = nein ∧ genugtuung .nichtig ja false = nein
    ∧ genugtuung .zulaessig ja true = nein ∧ genugtuung .offen ja true = offen ∧ genugtuung .offen nein true = nein := by decide

/-! ## § 11a Abs 7: Wiederherstellung -/

/-- **§ 11a Abs 7 Satz 1**: Sind die früheren Rechte wiederhergestellt (und die seit der Enteignung begründeten dinglichen Rechte
    erloschen)? Rechtskraft der Entscheidung **und** vollständige Leistung oder Sicherstellung des Rückersatzes.
    @key 20000791/p11a/abs7/satz1 -/
def rechteWiederhergestellt (rechtskraft geleistet sichergestellt : Bool) : Bool :=
  rechtskraft && (geleistet || sichergestellt)

example : rechteWiederhergestellt true true false = true ∧ rechteWiederhergestellt true false true = true
    ∧ rechteWiederhergestellt true false false = false ∧ rechteWiederhergestellt false true true = false := by decide

/-! ## § 13b Abs 4 und 5 -/

/-- Ab diesem Tag gilt die modellierte Fassung des § 13b. -/
def giltAb13b : Datum := ⟨2026, 1, 1⟩

/-- **§ 13b Abs 4**: Hat die Behörde die Beseitigung auf Kosten des Betroffenen anzuordnen? `vorschriftswidrig`: Der Zustand ist durch
    vorschriftswidriges Verhalten herbeigeführt. Ohne Antrag des Straßenerhalters nicht. `none`: keine Landesstraße (§ 13b handelt von Bauten an Landesstraßen) oder vor der
    Fassung.
    @key 20000791/p13b/abs4 -/
def beseitigungAnzuordnen (tag : Datum) (landesstrasse : Bool) (vorschriftswidrig : Wertung) (antragErhalter : Bool) :
    Option Wertung :=
  if Datum.lt tag giltAb13b || !landesstrasse then none
  else some (if antragErhalter then vorschriftswidrig else nein)

example : beseitigungAnzuordnen ⟨2026, 1, 1⟩ true ja true = some ja ∧ beseitigungAnzuordnen ⟨2026, 1, 1⟩ true offen true = some offen
    ∧ beseitigungAnzuordnen ⟨2026, 1, 1⟩ true ja false = some nein ∧ beseitigungAnzuordnen ⟨2025, 12, 31⟩ true ja true = none
    ∧ beseitigungAnzuordnen ⟨2026, 1, 1⟩ false ja true = none := by decide

/-- Was ersessen werden soll. -/
inductive Gegenstand where
  | strassengrund
  /-- Straßenbauwerk nach § 4 Z 2. -/
  | strassenbauwerk
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 13b Abs 5**: Ist die Ersitzung eines Rechts ausgeschlossen? `none`: Der Absatz nennt den Gegenstand nicht (andere Regeln
    bleiben), es ist keine Landesstraße (siehe `## Spannungen`) oder der Tag liegt vor der Fassung.
    @key 20000791/p13b/abs5 -/
def ersitzungAusgeschlossen (tag : Datum) (landesstrasse : Bool) : Gegenstand → Option Bool
  | .sonstiger => none
  | _ => if Datum.lt tag giltAb13b || !landesstrasse then none else some true

example : ersitzungAusgeschlossen ⟨2026, 6, 1⟩ true .strassengrund = some true
    ∧ ersitzungAusgeschlossen ⟨2026, 6, 1⟩ true .strassenbauwerk = some true
    ∧ ersitzungAusgeschlossen ⟨2026, 6, 1⟩ true .sonstiger = none
    ∧ ersitzungAusgeschlossen ⟨2026, 6, 1⟩ false .strassengrund = none
    ∧ ersitzungAusgeschlossen ⟨2025, 12, 31⟩ true .strassengrund = none := by decide

end AustrianLawLean.NOeStrG.Wiederherstellung
