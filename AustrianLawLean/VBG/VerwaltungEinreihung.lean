import AustrianLawLean.VBG.Entlohnung
import AustrianLawLean.VBG.Beendigung
import AustrianLawLean.BDG.Verwaltungsdienst
import AustrianLawLean.BDG.Weiterbildung
import AustrianLawLean.Grundlagen.Datum

/-!
# Verwaltungsdienst und handwerklicher Dienst des Bundes (Schemata v und h): Anwendungsbereich, Einteilung, Grundausbildung, Verwendungsbezeichnungen (§§ 64 bis 67a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 64 (`NOR12116829`), § 65 (`NOR40230508`), § 66 (`NOR40249743`), § 67 (`NOR40267127`), § 67a (`NOR40230513`).

Personenkreis: Vertragsbedienstete des Bundes der Schemata v (Verwaltungsdienst) und h (handwerklicher Dienst). Beamtinnen und Beamte (§§ 137 bis 141a BDG, `BDG.Verwaltungsdienst`),
Landes- und Gemeindebedienstete fallen nicht darunter. Eine Ausbildungsphase gibt es seit 1. Jänner 2023 nicht mehr (§ 72 aufgehoben, § 66 neu gefasst).

Zitate:
* **§ 65 Abs 3 VBG:** „Die Einreihung in die Entlohnungsschemata v oder h setzt eine Verwendung auf einem nach § 137 BDG 1979 bewerteten und entsprechend den Richtverwendungen der Anlage 1 Z 1 bis 7 BDG 1979 einer Verwendungs- bzw. Funktionsgruppe zugeordneten Arbeitsplatz des Allgemeinen Verwaltungsdienstes voraus.“
* **§ 66 Abs 1 Satz 1 VBG:** „Solange Vertragsbedienstete eine für ihre gegenwärtige Verwendung vorgeschriebene Grundausbildung noch nicht erfolgreich absolviert haben, sind sie – ausgenommen Ersatzkräfte – nicht zu Vertretungstätigkeiten heranzuziehen, soweit nicht zwingende Gründe eine Ausnahme erfordern.“
* **§ 67 Abs 2 Satz 1 VBG:** „Die Vertragsbediensteten der Entlohnungsschemata v und h sind verpflichtet, innerhalb der nach § 32 Abs. 2 Z 4 lit. a für ihre Entlohnungsgruppe vorgesehenen Frist jene Grundausbildung zu absolvieren, die nach dem BDG 1979 und den auf Grund des BDG 1979 erlassenen Grundausbildungsverordnungen als Ernennungs- oder Definitivstellungserfordernis für einen Beamten vorgesehen ist, der auf dem betreffenden Arbeitsplatz verwendet wird oder verwendet werden soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: Justiz, Rechtssätze zu §§ 64 bis 67a (2. Jänner 2027).
* **OGH RS0119728 (8 ObA 93/04s):** »Für die Bewertung und Zuordnung von Arbeitsplätzen der Vertragsbediensteten ist daher §137 BDG anzuwenden.« Stützt die Voraussetzung in § 65 Abs 3 (`einreihungVoraussetzung`).
* RS0133220, RS0127883 und RS0119068 betreffen die frühere Fassung des § 66 (Ausbildungsphase) und werden nicht angewandt.
Für §§ 64, 67 und 67a kein Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

* **§ 66 Abs 2 Z 2 VBG Wortlaut:** Ausgenommen sind Verwendungen gemäß § 4a Abs 1 Z 1 (Kabinett), nicht die der Z 2 bis 4.
* **§ 65 Abs 4 Zuordnung Wortlaut:** Die Funktionsgruppen 7 und 8 der Verwendungsgruppe A 3 sind nur v3/5 zugeordnet; für h1 gibt es keine Bewertungsgruppe 5.

## Annahmen

* Ohne Funktionsgruppe (Grundlaufbahn) ist die Funktionsgruppe 0.
* Die Frist der Grundausbildung endet am Jahrestag des Dienstbeginns; Verlängerungen kommen nach § 32 Abs 3 hinzu.
* § 67 Abs 4: An die Stelle der Ernennung tritt die dauernde Betrauung oder die Betrauung nach § 68 Abs 1 oder 4; dieser Tag ist die Eingabe `betrautAm`.

## Nicht modelliert

@nicht-modelliert 10008115/p65/abs5: Die Bewertungs- und Zuordnungsbestimmungen gelten auch für die Fernmeldebehörde; die Einreihung dort läuft ohne eigene Regel
@nicht-modelliert 10008115/p65/abs7: „in der Regel“ zu erfüllen: eine Ausnahme nennt der Satz nicht, ob die Ernennungserfordernisse im Einzelfall verlangt sind, bleibt offen
@nicht-modelliert 10008115/p67/abs3: Der Dienstgeber muss zuweisen und rechtzeitig vermitteln; die Folge eines Versäumnisses nennt der Absatz nicht, die Kündigung wegen fehlender Grundausbildung regelt § 32 Abs 2 Z 4
@nicht-modelliert 10008115/p67a/abs3: Verwendungsbezeichnungen an österreichischen Vertretungsbehörden nach Verordnung (§ 140 Abs 4 BDG, nicht gelesen); für sie gibt das Modell keine Bezeichnung
* Die Grundausbildungsverordnungen der Ressorts und die Ernennungserfordernisse der Anlage 1 BDG (auch für h) sind Eingaben.
* Die weibliche Form der Verwendungsbezeichnungen (§ 67a Abs 2 Satz 2) ändert nur den Wortlaut, nicht die Bezeichnung.

Mutation: Überlebend ist nur `0 <` zu `1 <` in `amtstitel` (gleichwertig: keine Gruppe hat genau eine Bewertungsgruppe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64, 65, 66, 67, 67a VBG (Schemata v und h), OGH RS0119728 | `vbg_zuordnung_a3`, `vbg_grundausbildung_vertretung_verbot`, `vbg_grundausbildungfrist_je_gruppe`, `vbg_hofrat_v1`

namespace AustrianLawLean.VBG.VerwaltungEinreihung

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open VBG.Entlohnung (Entlohnungsgruppe EntlohnungsgruppeH)
open BDG.Verwaltungsdienst (AGruppe Amtstitel)

/-! ## Anwendungsbereich (§ 64) -/

/-- Die beiden Schemata. -/
inductive Schema where
  | v
  | h
  | andere
  deriving DecidableEq, Repr

/-- § 64 Abs 1: Ist der Abschnitt VI anzuwenden? Für die Schemata v und h.
    @key p64/abs1 -/
def abschnittSechsGilt : Schema → Bool
  | .v | .h => true
  | .andere => false

/-- § 64 Abs 2: Gilt Abschnitt I? Für v und h, soweit Abschnitt VI nichts anderes bestimmt.
    @key p64/abs2 -/
def abschnittEinsGilt (s : Schema) (abschnittSechsBestimmtAnderes : Bool) : Bool := abschnittSechsGilt s && !abschnittSechsBestimmtAnderes

example : abschnittSechsGilt .v = true ∧ abschnittSechsGilt .h = true ∧ abschnittSechsGilt .andere = false ∧ abschnittEinsGilt .v false = true ∧
    abschnittEinsGilt .h true = false ∧ abschnittEinsGilt .andere false = false := by decide

/-! ## Gruppen und Bewertungsgruppen (§ 65) -/

/-- Eine Entlohnungsgruppe der Schemata v oder h (§ 65 Abs 1). -/
inductive Gruppe where
  | v (g : Entlohnungsgruppe)
  | h (g : EntlohnungsgruppeH)
  deriving DecidableEq, Repr

/-- § 65 Abs 2: Wie viele Bewertungsgruppen hat die Entlohnungsgruppe? v5, h3, h4 und h5 haben keine.
    @key p65/abs1 @key p65/abs2/satz1 @key p65/abs2/z1 @key p65/abs2/z2 @key p65/abs2/z3 @key p65/abs2/z4 @key p65/abs2/z5 @key p65/abs2/z6 -/
def anzahlBewertungsgruppen : Gruppe → Nat
  | .v .v1 => 7
  | .v .v2 => 6
  | .v .v3 => 5
  | .v .v4 => 3
  | .v .v5 => 0
  | .h .h1 => 4
  | .h .h2 => 3
  | .h .h3 | .h .h4 | .h .h5 => 0

example : anzahlBewertungsgruppen (.v .v1) = 7 ∧ anzahlBewertungsgruppen (.v .v2) = 6 ∧ anzahlBewertungsgruppen (.v .v3) = 5 ∧
    anzahlBewertungsgruppen (.v .v4) = 3 ∧ anzahlBewertungsgruppen (.v .v5) = 0 ∧ anzahlBewertungsgruppen (.h .h1) = 4 ∧
    anzahlBewertungsgruppen (.h .h2) = 3 ∧ anzahlBewertungsgruppen (.h .h3) = 0 ∧ anzahlBewertungsgruppen (.h .h5) = 0 := by decide

/-- § 65 Abs 3: Die Einreihung setzt die Verwendung auf einem bewerteten und zugeordneten Arbeitsplatz des Allgemeinen Verwaltungsdienstes voraus: notwendig, nicht hinreichend.
    @key p65/abs3 -/
def einreihungVoraussetzung (arbeitsplatzBewertetUndZugeordnet : Bool) : Wertung := if arbeitsplatzBewertetUndZugeordnet then .offen else .nein

example : einreihungVoraussetzung true = .offen ∧ einreihungVoraussetzung false = .nein := by decide

/-- § 65 Abs 4: Die Entlohnungs- und Bewertungsgruppe zu einer Verwendungs- und Funktionsgruppe (`fg` = 0: Grundlaufbahn). `handwerklich` wählt das Schema h. Die Bewertungsgruppe 0
    heißt: die Gruppe hat keine. `none`: der Absatz ordnet nichts zu.
    @key p65/abs4 -/
def zuordnung (a : AGruppe) (fg : Nat) (handwerklich : Bool) : Option (Gruppe × Nat) :=
  match a, handwerklich with
  | .a1, false =>
    if fg ≤ 1 then some (.v .v1, 1) else if fg = 2 then some (.v .v1, 2) else if fg ≤ 4 then some (.v .v1, 3)
    else if fg ≤ 6 then some (.v .v1, 4) else if fg = 7 then some (.v .v1, 5) else if fg = 8 then some (.v .v1, 6)
    else if fg = 9 then some (.v .v1, 7) else none
  | .a2, false =>
    if fg ≤ 1 then some (.v .v2, 1) else if fg = 2 then some (.v .v2, 2) else if fg ≤ 4 then some (.v .v2, 3)
    else if fg ≤ 6 then some (.v .v2, 4) else if fg = 7 then some (.v .v2, 5) else if fg = 8 then some (.v .v2, 6) else none
  | .a3, false =>
    if fg ≤ 1 then some (.v .v3, 1) else if fg = 2 then some (.v .v3, 2) else if fg ≤ 4 then some (.v .v3, 3)
    else if fg ≤ 6 then some (.v .v3, 4) else if fg ≤ 8 then some (.v .v3, 5) else none
  | .a3, true =>
    if fg ≤ 1 then some (.h .h1, 1) else if fg = 2 then some (.h .h1, 2) else if fg ≤ 4 then some (.h .h1, 3)
    else if fg ≤ 6 then some (.h .h1, 4) else none
  | .a4, false => if fg ≤ 1 then some (.v .v4, 2) else if fg = 2 then some (.v .v4, 3) else none
  | .a4, true => if fg = 0 then some (.h .h2, 1) else if fg = 1 then some (.h .h2, 2) else if fg = 2 then some (.h .h2, 3) else none
  | .a5, false => if fg = 0 then some (.v .v4, 1) else none
  | .a5, true => if fg = 0 then some (.h .h3, 0) else none
  | .a6, true => if fg = 0 then some (.h .h4, 0) else none
  | .a7, false => if fg = 0 then some (.v .v5, 0) else none
  | .a7, true => if fg = 0 then some (.h .h5, 0) else none
  | _, _ => none

/-- § 65 Abs 4, alle Funktionsgruppen 0 bis 9 der gestuften Verwendungsgruppen. -/
example : (List.range 10).map (fun f => (zuordnung .a1 f false).map (·.2)) = [some 1, some 1, some 2, some 3, some 3, some 4, some 4, some 5, some 6, some 7] ∧
    (List.range 10).map (fun f => (zuordnung .a2 f false).map (·.2)) = [some 1, some 1, some 2, some 3, some 3, some 4, some 4, some 5, some 6, none] ∧
    (List.range 10).map (fun f => (zuordnung .a3 f false).map (·.2)) = [some 1, some 1, some 2, some 3, some 3, some 4, some 4, some 5, some 5, none] ∧
    (List.range 10).map (fun f => (zuordnung .a3 f true).map (·.2)) = [some 1, some 1, some 2, some 3, some 3, some 4, some 4, none, none, none] := by decide

/-- Befund: Dieselbe Verwendungsgruppe A 3 führt in v3 und h1 zu denselben Bewertungsgruppen, nur v3 hat die fünfte. -/
theorem vbg_zuordnung_a3 :
    zuordnung .a3 5 false = some (.v .v3, 4) ∧ zuordnung .a3 5 true = some (.h .h1, 4) ∧ zuordnung .a3 8 false = some (.v .v3, 5) ∧
    zuordnung .a3 8 true = none := by decide

example : zuordnung .a1 0 false = some (.v .v1, 1) ∧ zuordnung .a1 1 false = some (.v .v1, 1) ∧ zuordnung .a1 2 false = some (.v .v1, 2) ∧
    zuordnung .a1 4 false = some (.v .v1, 3) ∧ zuordnung .a1 5 false = some (.v .v1, 4) ∧ zuordnung .a1 7 false = some (.v .v1, 5) ∧
    zuordnung .a1 8 false = some (.v .v1, 6) ∧ zuordnung .a1 9 false = some (.v .v1, 7) ∧ zuordnung .a1 10 false = none ∧
    zuordnung .a1 3 true = none ∧ zuordnung .a2 1 false = some (.v .v2, 1) ∧ zuordnung .a2 2 false = some (.v .v2, 2) ∧
    zuordnung .a2 3 false = some (.v .v2, 3) ∧ zuordnung .a2 6 false = some (.v .v2, 4) ∧ zuordnung .a2 7 false = some (.v .v2, 5) ∧
    zuordnung .a2 8 false = some (.v .v2, 6) ∧ zuordnung .a2 9 false = none := by decide

example : zuordnung .a3 1 false = some (.v .v3, 1) ∧ zuordnung .a3 2 false = some (.v .v3, 2) ∧ zuordnung .a3 4 false = some (.v .v3, 3) ∧
    zuordnung .a3 9 false = none ∧ zuordnung .a3 0 true = some (.h .h1, 1) ∧ zuordnung .a3 2 true = some (.h .h1, 2) ∧
    zuordnung .a3 3 true = some (.h .h1, 3) ∧ zuordnung .a4 0 false = some (.v .v4, 2) ∧ zuordnung .a4 1 false = some (.v .v4, 2) ∧
    zuordnung .a4 2 false = some (.v .v4, 3) ∧ zuordnung .a4 3 false = none ∧ zuordnung .a4 0 true = some (.h .h2, 1) ∧
    zuordnung .a4 1 true = some (.h .h2, 2) ∧ zuordnung .a4 2 true = some (.h .h2, 3) ∧ zuordnung .a4 3 true = none := by decide

example : zuordnung .a5 0 false = some (.v .v4, 1) ∧ zuordnung .a5 1 false = none ∧ zuordnung .a5 0 true = some (.h .h3, 0) ∧
    zuordnung .a5 1 true = none ∧ zuordnung .a6 0 true = some (.h .h4, 0) ∧ zuordnung .a6 1 true = none ∧ zuordnung .a6 0 false = none ∧
    zuordnung .a7 0 false = some (.v .v5, 0) ∧ zuordnung .a7 1 false = none ∧ zuordnung .a7 0 true = some (.h .h5, 0) ∧ zuordnung .a7 1 true = none := by decide

/-- § 65 Abs 6 Satz 2: Die Entlohnungsgruppe h zur Verwendungsgruppe eines Beamten in handwerklicher Verwendung (A 3 bis A 7).
    @key p65/abs6 -/
def entsprechungHandwerklich : AGruppe → Option EntlohnungsgruppeH
  | .a3 => some .h1
  | .a4 => some .h2
  | .a5 => some .h3
  | .a6 => some .h4
  | .a7 => some .h5
  | .a1 | .a2 => none

/-- Befund: Die Entsprechung des Abs 6 stimmt mit der Zuordnung des Abs 4 überein (Grundlaufbahn). -/
theorem vbg_handwerk_wie_zuordnung (a : AGruppe) :
    (entsprechungHandwerklich a).map Gruppe.h = (zuordnung a 0 true).map (fun p => p.1) := by
  cases a <;> decide

/-! ## Grundausbildung (§§ 66, 67) -/

/-- § 66: Darf die oder der Vertragsbedienstete zu Vertretungstätigkeiten herangezogen werden? `.nein` heißt: nicht heranzuziehen; `.offen` heißt: der Paragraph verbietet es nicht.
    Das Verbot gilt nur, solange eine vorgeschriebene Grundausbildung fehlt, nicht für Ersatzkräfte, für Leitungsfunktionen aus einer Ausschreibung und für Verwendungen nach
    § 4a Abs 1 Z 1; probeweise Verwendungen auf wechselnden Arbeitsplätzen sind keine Vertretung; zwingende Gründe erlauben eine Ausnahme. Der Rechenkern ist der des § 138
    Abs 4 BDG.
    @key p66/abs1/satz1 @key p66/abs1/satz2 @key p66/abs2/satz1 @key p66/abs2/z1 @key p66/abs2/z2 -/
def vertretungstaetigkeit (grundausbildungVorgeschrieben grundausbildungAbsolviert ersatzkraft leitungDurchAusschreibung verwendungNach4aZ1 nurProbeweise : Bool)
    (zwingendeGruende : Wertung) : Wertung :=
  BDG.Verwaltungsdienst.vertretungZulaessig
    (grundausbildungVorgeschrieben && !grundausbildungAbsolviert && !ersatzkraft && !leitungDurchAusschreibung && !verwendungNach4aZ1) nurProbeweise zwingendeGruende

/-- Befund: Fehlt die Grundausbildung und greift keine Ausnahme, ist ohne zwingende Gründe nicht zu vertreten; mit Gründen und in jedem Ausnahmefall verbietet der Paragraph nichts. -/
theorem vbg_grundausbildung_vertretung_verbot :
    vertretungstaetigkeit true false false false false false .nein = .nein ∧ vertretungstaetigkeit true false false false false false .ja = .offen ∧
    vertretungstaetigkeit true false false false false false .offen = .offen ∧ vertretungstaetigkeit false false false false false false .nein = .offen ∧
    vertretungstaetigkeit true true false false false false .nein = .offen ∧ vertretungstaetigkeit true false true false false false .nein = .offen ∧
    vertretungstaetigkeit true false false true false false .nein = .offen ∧ vertretungstaetigkeit true false false false true false .nein = .offen ∧
    vertretungstaetigkeit true false false false false true .nein = .offen := by decide

/-- § 67 Abs 1: Ist eine Bestimmung des 3. Abschnitts des Allgemeinen Teils des BDG (Ausbildung) auf Vertragsbedienstete anzuwenden? Nicht, wenn sie für die Zuweisung oder Zulassung
    ausbildungsbezogene Ernennungserfordernisse oder Dienst- oder Verwendungszeiten verlangt.
    @key p67/abs1/satz1 @key p67/abs1/satz2 -/
def bdgBestimmungAnwendbar (verlangtAusbildungsbezogeneErnennungserfordernisse verlangtZeiten : Bool) : Bool :=
  !verlangtAusbildungsbezogeneErnennungserfordernisse && !verlangtZeiten

example : bdgBestimmungAnwendbar false false = true ∧ bdgBestimmungAnwendbar true false = false ∧ bdgBestimmungAnwendbar false true = false := by decide

/-- Die Gruppen, für die § 32 Abs 2 Z 4 lit a eine Frist nennt (v1 bis v3, v4, h1 bis h3); v5, h4 und h5 haben keine. -/
def fristGruppe : Gruppe → Option VBG.Beendigung.GrundausbildungGruppe
  | .v .v1 => some .v1
  | .v .v2 => some .v2
  | .v .v3 => some .v3
  | .v .v4 => some .v4
  | .h .h1 => some .h1
  | .h .h2 => some .h2
  | .h .h3 => some .h3
  | .v .v5 | .h .h4 | .h .h5 => none

/-- § 67 Abs 2: Die Frist der Grundausbildung in Monaten ab Dienstbeginn, mit den Verlängerungen des § 32 Abs 3 (`mutterschutzKarenz`, `dienstOderAusbildungsKarenz` in Monaten);
    `none`: für die Gruppe ist keine Frist vorgesehen.
    @key p67/abs2/satz1 -/
def grundausbildungFristMonate (g : Gruppe) (mutterschutzKarenz dienstOderAusbildungsKarenz : Nat) : Option Nat :=
  (fristGruppe g).map (fun f => VBG.Beendigung.grundausbildungFristMonate (VBG.Beendigung.grundausbildungFristJahre f) mutterschutzKarenz dienstOderAusbildungsKarenz)

/-- Befund: Die Frist beträgt in v1 und v2 vier, in v3 und h1 zwei, in v4, h2 und h3 ein Jahr. -/
theorem vbg_grundausbildungfrist_je_gruppe :
    grundausbildungFristMonate (.v .v1) 0 0 = some 48 ∧ grundausbildungFristMonate (.v .v2) 0 0 = some 48 ∧ grundausbildungFristMonate (.v .v3) 0 0 = some 24 ∧
    grundausbildungFristMonate (.h .h1) 0 0 = some 24 ∧ grundausbildungFristMonate (.v .v4) 0 0 = some 12 ∧ grundausbildungFristMonate (.h .h2) 0 0 = some 12 ∧
    grundausbildungFristMonate (.h .h3) 0 0 = some 12 ∧ grundausbildungFristMonate (.v .v5) 0 0 = none ∧ grundausbildungFristMonate (.h .h4) 0 0 = none ∧
    grundausbildungFristMonate (.h .h5) 0 0 = none ∧ grundausbildungFristMonate (.v .v3) 12 0 = some 36 := by decide

/-- § 67 Abs 2 Satz 2: Darf die Frist im Dienstvertrag erstreckt werden? Aus berücksichtigungswürdigen Gründen ist es erlaubt; ohne sie sagt der Satz nichts.
    @key p67/abs2/satz2 -/
def fristErstreckbar (beruecksichtigungswuerdigeGruende : Bool) : Wertung := if beruecksichtigungswuerdigeGruende then .ja else .offen

example : fristErstreckbar true = .ja ∧ fristErstreckbar false = .offen := by decide

/-- § 67 Abs 4 mit § 32 Abs 5 und § 284 Abs 118 Z 6 BDG: Besteht die Pflicht zum Management-Training? `betrautAm` ist der Tag der dauernden Betrauung oder der nach § 68 Abs 1 oder 4,
    der an die Stelle der Ernennung tritt.
    @key p67/abs4 -/
def trainingPflicht (leitungsfunktion bereitsAbgeschlossen : Bool) (betrautAm : Datum) : Wertung :=
  BDG.Weiterbildung.leitungstrainingPflicht leitungsfunktion bereitsAbgeschlossen betrautAm

/-- § 67 Abs 4 mit § 32 Abs 6 BDG: Bis wann ist das Training zu absolvieren? Fünf Jahre ab der Übernahme, mit den Verlängerungen; `karenzNach29c` (höchstens 24 Monate zusammen mit Präsenz-, Ausbildungs- oder Zivildienst)
    tritt an die Stelle des Karenzurlaubs nach § 75a BDG.
    @key p67/abs4 -/
def trainingFristEnde (uebernahme : Datum) (mschgVkgMonate karenzNach29cUndDiensteMonate : Nat) : Datum :=
  BDG.Weiterbildung.fristEnde uebernahme mschgVkgMonate karenzNach29cUndDiensteMonate

example : trainingPflicht true false ⟨2026, 3, 1⟩ = .ja ∧ trainingPflicht true false ⟨2020, 3, 1⟩ = .offen ∧ trainingPflicht false false ⟨2026, 3, 1⟩ = .nein ∧
    trainingFristEnde ⟨2026, 3, 1⟩ 0 12 = ⟨2032, 3, 1⟩ ∧
    trainingFristEnde ⟨2026, 3, 1⟩ 30 0 = ⟨2033, 9, 1⟩ := by decide

/-! ## Verwendungsbezeichnungen (§ 67a) -/

/-- § 67a Abs 1: Die Verwendungsbezeichnung nach Gruppe, Bewertungsgruppe (bei Gruppen ohne Bewertungsgruppen ohne Bedeutung) und Besoldungsdienstalter in Monaten. `none`:
    die Bewertungsgruppe gibt es in der Gruppe nicht.
    @key p67a/abs1 -/
def amtstitel (g : Gruppe) (bew bda : Nat) : Option Amtstitel :=
  if 0 < anzahlBewertungsgruppen g && (bew = 0 || decide (anzahlBewertungsgruppen g < bew)) then none
  else some (match g with
  | .v .v1 =>
    if 5 ≤ bew then .hofrat
    else if bew = 4 && decide (210 ≤ bda) then .hofrat
    else if (bew = 2 || bew = 3) && decide (234 ≤ bda) then .hofrat
    else if 162 ≤ bda then .oberrat else if 120 ≤ bda then .rat else .kommissaer
  | .v .v2 => if 198 ≤ bda then (if bew ≤ 2 then .amtsrat else .amtsdirektor) else if 120 ≤ bda then .oberrevident else .revident
  | .v .v3 | .h .h1 => if 204 ≤ bda then (if bew ≤ 2 then .fachinspektor else .fachoberinspektor) else if 120 ≤ bda then .oberkontrollor else .kontrollor
  | .v .v4 => if 204 ≤ bda && bew = 2 then .kontrollor else if 204 ≤ bda && bew = 3 then .oberkontrollor else if 120 ≤ bda then .oberamtsassistent else .amtsassistent
  | .h .h2 => if 204 ≤ bda && bew = 1 then .kontrollor else if 204 ≤ bda then .oberkontrollor else if 120 ≤ bda then .oberamtsassistent else .amtsassistent
  | .h .h3 => if 204 ≤ bda then .oberamtsassistent else .amtsassistent
  | .v .v5 | .h .h4 | .h .h5 => if 204 ≤ bda then .oberamtswart else .amtswart)

/-- Befund: In v1 hängt der Hofratstitel von Bewertungsgruppe und Dienstalter ab: ab v1/5 sofort, v1/4 ab 17,5 Jahren, v1/2 und v1/3 ab 19,5 Jahren, v1/1 nie. -/
theorem vbg_hofrat_v1 :
    amtstitel (.v .v1) 5 0 = some .hofrat ∧ amtstitel (.v .v1) 4 209 = some .oberrat ∧ amtstitel (.v .v1) 4 210 = some .hofrat ∧
    amtstitel (.v .v1) 3 233 = some .oberrat ∧ amtstitel (.v .v1) 3 234 = some .hofrat ∧ amtstitel (.v .v1) 2 234 = some .hofrat ∧
    amtstitel (.v .v1) 1 600 = some .oberrat := by decide

example : amtstitel (.v .v1) 1 119 = some .kommissaer ∧ amtstitel (.v .v1) 1 120 = some .rat ∧ amtstitel (.v .v1) 1 161 = some .rat ∧
    amtstitel (.v .v1) 1 162 = some .oberrat ∧ amtstitel (.v .v1) 8 0 = none ∧ amtstitel (.v .v1) 0 0 = none ∧
    amtstitel (.v .v2) 1 119 = some .revident ∧ amtstitel (.v .v2) 1 120 = some .oberrevident ∧ amtstitel (.v .v2) 2 198 = some .amtsrat ∧
    amtstitel (.v .v2) 3 198 = some .amtsdirektor ∧ amtstitel (.v .v2) 2 197 = some .oberrevident := by decide

example : amtstitel (.v .v3) 1 119 = some .kontrollor ∧ amtstitel (.h .h1) 1 120 = some .oberkontrollor ∧ amtstitel (.v .v3) 2 204 = some .fachinspektor ∧
    amtstitel (.h .h1) 3 204 = some .fachoberinspektor ∧ amtstitel (.v .v4) 1 119 = some .amtsassistent ∧ amtstitel (.v .v4) 1 600 = some .oberamtsassistent ∧
    amtstitel (.v .v4) 2 204 = some .kontrollor ∧ amtstitel (.v .v4) 2 203 = some .oberamtsassistent ∧ amtstitel (.v .v4) 3 204 = some .oberkontrollor := by decide

example : amtstitel (.h .h2) 1 204 = some .kontrollor ∧ amtstitel (.h .h2) 2 204 = some .oberkontrollor ∧ amtstitel (.h .h2) 3 204 = some .oberkontrollor ∧
    amtstitel (.h .h2) 1 120 = some .oberamtsassistent ∧ amtstitel (.h .h2) 1 119 = some .amtsassistent ∧ amtstitel (.h .h3) 0 203 = some .amtsassistent ∧
    amtstitel (.h .h3) 0 204 = some .oberamtsassistent ∧ amtstitel (.h .h4) 0 203 = some .amtswart ∧ amtstitel (.h .h5) 0 204 = some .oberamtswart ∧
    amtstitel (.v .v5) 0 204 = some .oberamtswart := by decide

example : amtstitel (.v .v3) 2 203 = some .oberkontrollor ∧ amtstitel (.v .v4) 3 203 = some .oberamtsassistent ∧ amtstitel (.v .v4) 1 120 = some .oberamtsassistent ∧
    amtstitel (.h .h2) 1 203 = some .oberamtsassistent ∧ amtstitel (.h .h2) 2 203 = some .oberamtsassistent := by decide

/-- § 67a Abs 1 Satz 2: Wie heißt der Hofratstitel? Der Wortlaut entspricht dem des § 140 Abs 1 BDG (`BDG.Verwaltungsdienst.hofratStattMinisterialrat`).
    @key p67a/abs1 -/
def hofratTitel (zentralstelle parlamentsdirektion : Bool) : String := BDG.Verwaltungsdienst.hofratStattMinisterialrat zentralstelle parlamentsdirektion

/-- § 67a Abs 2 Satz 1 und Abs 3: Gilt eine andere Verwendungsbezeichnung als die der Tabelle? Bei einer Verwendung mit Bezeichnung nach § 140 Abs 3 BDG oder an einer Vertretungsbehörde
    oder im höheren auswärtigen Dienst; dann gibt das Modell keine Bezeichnung.
    @key p67a/abs2/satz1 @key p67a/abs2/satz2 -/
def tabelleVerdraengt (bezeichnungNach140Abs3 vertretungsbehoerdeOderHoehererAuswaertigerDienst : Bool) : Bool :=
  bezeichnungNach140Abs3 || vertretungsbehoerdeOderHoehererAuswaertigerDienst

example : tabelleVerdraengt false false = false ∧ tabelleVerdraengt true false = true ∧ tabelleVerdraengt false true = true ∧
    hofratTitel true false = "Ministerialrätin oder Ministerialrat" ∧ hofratTitel false true = "Parlamentsrätin oder Parlamentsrat" := by decide

end AustrianLawLean.VBG.VerwaltungEinreihung
