import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Haushalten ohne Voranschlag in Niederösterreich, Oberösterreich und im Burgenland

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Fassung vom 27. Dezember 2026, CC BY 4.0. Die Steiermark (§ 77 Stmk. GemO) steht in `StmkGO/Haushalt.lean`.

* **§ 74 NÖ Gemeindeordnung 1973** (Gesetzesnummer 20000105, `LNO40038726`): „Solange der Gemeinderat noch keinen Voranschlag
  beschlossen hat, ist der Bürgermeister ermächtigt:“ lit a „die gesetzlichen und vertraglichen Verpflichtungen zu erfüllen, die
  laufende Verwaltung zu besorgen sowie die laufenden Mittelverwendungen zu leisten, die bei sparsamster Verwaltung notwendig
  sind“; lit b „soweit gesetzlich nicht anderes bestimmt ist, die Abgaben nach den Hebesätzen des Vorjahres und die sonstigen
  Mittelaufbringungen der Gemeinde einzuziehen“.
* **§ 78 Oö. Gemeindeordnung 1990** (Gesetzesnummer 10000288, `LOO40020337`): Ist der Voranschlag bei Beginn des Haushaltsjahres
  „noch nicht beschlossen oder wurde der Gemeindevoranschlag gemäß § 101 Abs. 2 aufgehoben“, ist die Bürgermeisterin oder der
  Bürgermeister bis zur Beschlussfassung ermächtigt: Z 1 „alle Mittelverwendungen zu leisten, die bei sparsamster Verwaltung
  erforderlich sind, um die bestehenden Gemeindeeinrichtungen im geordneten Gang zu erhalten und die gesetzlichen Aufgaben und
  rechtlichen Verpflichtungen zu erfüllen“; Z 2 Mittelaufbringungen „im Ausmaß des Vorjahres“; Z 3 „innerhalb der Grenzen des § 83
  einen Kassenkredit im unbedingt erforderlichen Ausmaß aufzunehmen“.
* **§ 69 Bgld. Gemeindeordnung 2003** (Gesetzesnummer 20000221, `LBG40004173`): Abs 1 Der Gemeinderat hat „für das erste Viertel
  des kommenden Haushaltsjahres ein Voranschlagsprovisorium zu beschließen“; Abs 2 „Solange ein solcher Beschluss des Gemeinderats
  nicht vorliegt, ist der Bürgermeister im ersten Viertel des kommenden Haushaltsjahres ermächtigt“ zu gesetzlichen Ausgaben,
  privatrechtlichen Verpflichtungen, notwendigen laufenden Ausgaben, Abgaben nach den Sätzen des Vorjahres und einem Kassenkredit;
  Abs 3 „Ist auch nach Ablauf des ersten Viertels des Haushaltsjahres vom Gemeinderat der Voranschlag noch nicht beschlossen, so
  ist für ein weiteres Vierteljahr Abs. 2 sinngemäß anzuwenden.“

## Geltungsbeginn

§ 74 NÖ im Modell ab dem 1. Jänner 2020; § 78 Oö. ab dem 1. Jänner 2020 (die Fassung gilt ab dem 17. September 2019, das Modell
beginnt mit dem ersten Haushaltsjahr danach); § 69 Bgld. ab dem 13. August 2003. Für einen früheren Stichtag gibt das Modell
`none`. Ältere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 in den Rechtssätzen (VwGH, Justiz, VfGH): ‚GdO NÖ 1973‘ § 74, ‚GdO OÖ 1990‘ § 78 und
‚GdO Bgld 2003‘ § 69, jeweils kein Treffer.

## Lesarten

* **Aufgehobener Voranschlag:** Nur § 78 Oö. regelt ihn; in Niederösterreich und im Burgenland ist die Grundlage dann `offen`.
* **Haushaltsjahr** ist das Kalenderjahr; die Viertel enden am 31. März und am 30. Juni.
* **Laufende Verwaltung (NÖ lit a):** Ihre Ausgaben werden wie die laufenden Mittelverwendungen an der Notwendigkeit gemessen.
* **Burgenland, zweites Viertel nach einem Provisorium des Gemeinderats:** Abs 3 wendet Abs 2 „sinngemäß“ an, und Abs 2 setzt
  voraus, dass ein Beschluss „nicht vorliegt“. Ob der Bürgermeister dann ermächtigt ist, bleibt `offen`.
* **Burgenland ab Juli:** § 69 regelt nur zwei Vierteljahre; das Modell gibt `nichtGeregelt`, nicht „keine Ermächtigung“.

## Befunde

* **Niederösterreich und Oberösterreich kennen keine Frist (`ohne_frist`).** Die Ermächtigung läuft, solange kein Voranschlag
  beschlossen ist; das Burgenland regelt nur zwei Vierteljahre (`bgld_ab_juli`).
* **Neue freiwillige Investitionen deckt keine der drei Ermächtigungen (`neues_nie_gedeckt`).**
* **In Niederösterreich nennt § 74 keinen Kassenkredit (`noe_kassenkredit_nicht_geregelt`).**

## Nicht modelliert

* § 78 Z 4 Oö. ab 1. Jänner 2027 (LGBl. Nr. 121/2026: Verfügungsmittel und Repräsentationsausgaben, ein Zwölftel des Vorjahres
  je Monat) kennt `ausgabeDeckung` nicht; ein `nein` für Oberösterreich gilt ab 2027 nicht für solche Ausgaben
  (`OoeGO.Novelle2027.provisoriumZ4`).
* Ermächtigungen aus anderen Bestimmungen (etwa Dringlichkeitsrechte), der Kassenkreditrahmen (§ 83 Oö., § 74 Bgld.) außer als
  Eingabe, die sonstigen Einnahmen, § 101 Abs 2 Oö. (nur als Eingabe `aufgehoben`).
-/

-- Modultabelle: § 74 NÖ GemO, § 78 Oö. GemO, § 69 Bgld. GemO (Haushalten ohne Voranschlag) | `ohne_frist`, `bgld_ab_juli`, `neues_nie_gedeckt`

namespace AustrianLawLean.GemeindeOrdnung.Provisorium

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Die drei modellierten Länder. -/
inductive Land where
  | noe
  | ooe
  | bgld
  deriving DecidableEq, Repr

/-- Ab wann das Modell die Bestimmung des Landes rechnet. -/
def Land.beginn : Land → Datum
  | .noe | .ooe => ⟨2020, 1, 1⟩
  | .bgld => ⟨2003, 8, 13⟩

/-- Stand des Haushaltsjahres, in dem der Stichtag liegt. `aufgehoben`: nur Oberösterreich regelt diesen Fall, sonst ist das Ergebnis `offen`.
`provisoriumDesGemeinderats` zählt nur im Burgenland. -/
structure Lage where
  voranschlagBeschlossen : Bool
  aufgehoben : Bool
  provisoriumDesGemeinderats : Bool

/-- Auf welcher Grundlage gehaushaltet wird. -/
inductive Grundlage where
  | voranschlag
  | provisoriumDesGemeinderats
  | buergermeisterErmaechtigt
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 74 NÖ, § 78 Oö., § 69 Bgld.: Wonach wird am Stichtag gehaushaltet? -/
def grundlage (land : Land) (l : Lage) (stichtag : Datum) : Option Grundlage :=
  seit land.beginn stichtag
    (match land with
     | .noe => if l.voranschlagBeschlossen then (if l.aufgehoben then .offen else .voranschlag) else .buergermeisterErmaechtigt
     | .ooe => if l.voranschlagBeschlossen && !l.aufgehoben then .voranschlag else .buergermeisterErmaechtigt
     | .bgld =>
       if l.voranschlagBeschlossen then (if l.aufgehoben then .offen else .voranschlag)
       else if stichtag.monat ≤ 3 then
         if l.provisoriumDesGemeinderats then .provisoriumDesGemeinderats else .buergermeisterErmaechtigt
       else if stichtag.monat ≤ 6 then
         if l.provisoriumDesGemeinderats then .offen else .buergermeisterErmaechtigt
       else .nichtGeregelt)

example : grundlage .noe ⟨false, false, false⟩ ⟨2027, 1, 1⟩ = some .buergermeisterErmaechtigt ∧
    grundlage .noe ⟨true, false, false⟩ ⟨2027, 1, 1⟩ = some .voranschlag ∧
    grundlage .noe ⟨true, true, false⟩ ⟨2027, 1, 1⟩ = some .offen ∧
    grundlage .ooe ⟨true, true, false⟩ ⟨2027, 1, 1⟩ = some .buergermeisterErmaechtigt ∧
    grundlage .ooe ⟨true, false, false⟩ ⟨2027, 1, 1⟩ = some .voranschlag ∧
    grundlage .bgld ⟨false, false, true⟩ ⟨2027, 3, 31⟩ = some .provisoriumDesGemeinderats ∧
    grundlage .bgld ⟨false, false, true⟩ ⟨2027, 4, 1⟩ = some .offen ∧
    grundlage .bgld ⟨false, false, false⟩ ⟨2027, 6, 30⟩ = some .buergermeisterErmaechtigt ∧
    grundlage .bgld ⟨false, false, false⟩ ⟨2027, 7, 1⟩ = some .nichtGeregelt ∧
    grundlage .bgld ⟨true, false, false⟩ ⟨2027, 7, 1⟩ = some .voranschlag ∧
    grundlage .noe ⟨false, false, false⟩ ⟨2019, 12, 31⟩ = none ∧
    grundlage .ooe ⟨false, false, false⟩ ⟨2019, 12, 31⟩ = none ∧
    grundlage .bgld ⟨false, false, false⟩ ⟨2003, 8, 12⟩ = none := by decide +kernel

/-- Ohne Voranschlag bleibt der Bürgermeister in Niederösterreich und Oberösterreich an jedem Tag ab 2020 ermächtigt. -/
theorem ohne_frist (land : Land) (hl : land = .noe ∨ land = .ooe) (a p : Bool) (s : Datum) (hs : Datum.le ⟨2020, 1, 1⟩ s = true) :
    grundlage land ⟨false, a, p⟩ s = some .buergermeisterErmaechtigt := by
  rcases hl with rfl | rfl <;> simp [grundlage, seit, Land.beginn, hs]

example : grundlage .noe ⟨false, false, false⟩ ⟨2027, 12, 31⟩ = some .buergermeisterErmaechtigt :=
  ohne_frist .noe (.inl rfl) false false ⟨2027, 12, 31⟩ (by decide)

/-- Im Burgenland ist ab Juli ohne Voranschlag nichts geregelt. -/
theorem bgld_ab_juli (a p : Bool) (s : Datum) (hm : 6 < s.monat) (hs : Datum.le ⟨2003, 8, 13⟩ s = true) :
    grundlage .bgld ⟨false, a, p⟩ s = some .nichtGeregelt := by
  have h3 : ¬ s.monat ≤ 3 := by omega
  have h6 : ¬ s.monat ≤ 6 := by omega
  simp [grundlage, seit, Land.beginn, hs, h3, h6]

example : grundlage .bgld ⟨false, false, true⟩ ⟨2027, 9, 1⟩ = some .nichtGeregelt :=
  bgld_ab_juli false true ⟨2027, 9, 1⟩ (by decide) (by decide)

/-- § 69 Abs 3 Satz 2 Bgld.: Ist nach dem ersten Viertel nichts beschlossen, hat der Bürgermeister die Aufsichtsbehörde
unverzüglich zu verständigen. -/
def aufsichtZuVerstaendigen (voranschlagBeschlossen : Bool) (stichtag : Datum) : Option Bool :=
  seit Land.bgld.beginn stichtag (!voranschlagBeschlossen && decide (3 < stichtag.monat))

example : aufsichtZuVerstaendigen false ⟨2027, 3, 31⟩ = some false ∧ aufsichtZuVerstaendigen false ⟨2027, 4, 1⟩ = some true ∧
    aufsichtZuVerstaendigen true ⟨2027, 4, 1⟩ = some false := by decide +kernel

/-! ## Was die Ermächtigung deckt -/

/-- Die folgenden Antworten gelten nur während der Ermächtigung: `none`, wenn am Stichtag nach Voranschlag, nach einem
Provisorium des Gemeinderats oder gar nicht geregelt gehaushaltet wird; `offen`, wenn die Ermächtigung offen ist. -/
def waehrendErmaechtigung (land : Land) (l : Lage) (stichtag : Datum) (w : Wertung) : Option Wertung :=
  match grundlage land l stichtag with
  | some .buergermeisterErmaechtigt => some w
  | some .offen => some .offen
  | _ => none

/-- Eine Ausgabe während der Ermächtigung. `gesetzlichOderVertraglichGeschuldet`: gesetzliche oder privatrechtliche
Verpflichtung; `dientBestandOderPflicht`: § 78 Z 1 Oö. (bestehende Einrichtungen, gesetzliche Aufgaben, Verpflichtungen). -/
structure Ausgabe where
  gesetzlichOderVertraglichGeschuldet : Bool
  dientBestandOderPflicht : Bool
  laufend : Bool
  sparsamNotwendig : Wertung := .offen

/-- § 74 lit a NÖ, § 78 Z 1 Oö., § 69 Abs 2 Z 1 Bgld.: Deckt die Ermächtigung die Ausgabe? `nein` heißt nur: nicht nach dieser
Bestimmung. -/
def ausgabeDeckung (land : Land) (a : Ausgabe) : Wertung :=
  match land with
  | .noe | .bgld =>
    (Wertung.ofBool a.gesetzlichOderVertraglichGeschuldet).oder ((Wertung.ofBool a.laufend).und a.sparsamNotwendig)
  | .ooe => (Wertung.ofBool (a.gesetzlichOderVertraglichGeschuldet || a.dientBestandOderPflicht)).und a.sparsamNotwendig

/-- `ausgabeDeckung` während der Ermächtigung. -/
def ausgabeGedeckt (land : Land) (l : Lage) (stichtag : Datum) (a : Ausgabe) : Option Wertung :=
  waehrendErmaechtigung land l stichtag (ausgabeDeckung land a)

example : ausgabeDeckung .noe ⟨true, true, false, .nein⟩ = .ja ∧ ausgabeDeckung .noe ⟨false, false, true, .ja⟩ = .ja ∧
    ausgabeDeckung .noe ⟨false, true, true, .offen⟩ = .offen ∧ ausgabeDeckung .bgld ⟨false, true, false, .ja⟩ = .nein ∧
    ausgabeDeckung .ooe ⟨false, true, false, .ja⟩ = .ja ∧ ausgabeDeckung .ooe ⟨true, false, false, .ja⟩ = .ja ∧
    ausgabeDeckung .ooe ⟨true, true, false, .nein⟩ = .nein ∧ ausgabeDeckung .ooe ⟨false, false, true, .ja⟩ = .nein := by
  decide +kernel

/-- Lesart zu § 74 lit a NÖ: Auch Ausgaben der laufenden Verwaltung sind an die Notwendigkeit gebunden. Die Gegenlesart
(„die laufende Verwaltung zu besorgen“ ohne diese Schranke) ergäbe hier `ja`. -/
example : ausgabeDeckung .noe ⟨false, true, true, .nein⟩ = .nein := by decide +kernel

example : ausgabeGedeckt .noe ⟨false, false, false⟩ ⟨2027, 8, 2⟩ ⟨true, true, false, .ja⟩ = some .ja ∧
    ausgabeGedeckt .bgld ⟨false, false, false⟩ ⟨2027, 8, 2⟩ ⟨true, true, false, .ja⟩ = none ∧
    ausgabeGedeckt .bgld ⟨false, false, true⟩ ⟨2027, 4, 1⟩ ⟨true, true, false, .ja⟩ = some .offen ∧
    ausgabeGedeckt .noe ⟨true, false, false⟩ ⟨2027, 2, 1⟩ ⟨true, true, false, .ja⟩ = none := by decide +kernel

/-- Eine neue, nicht geschuldete, nicht laufende Ausgabe, die auch nichts Bestehendes erhält, deckt keine Ermächtigung. -/
theorem neues_nie_gedeckt (land : Land) (w : Wertung) : ausgabeDeckung land ⟨false, false, false, w⟩ = .nein := by
  cases land <;> cases w <;> rfl

example : ausgabeDeckung .ooe ⟨false, false, false, .ja⟩ = .nein := neues_nie_gedeckt .ooe .ja

/-- § 74 lit b NÖ (Hebesätze), § 69 Abs 2 Z 2 Bgld. (Sätze), § 78 Z 2 Oö. (Ausmaß): Darf eine Abgabe mit diesem Satz
eingehoben werden? Bei abweichender gesetzlicher Bestimmung sagen NÖ und Burgenland nichts (`offen`). In Oberösterreich ist
ein anderer Satz nur bei einer jährlich zu beschließenden Abgabe ausgeschlossen, sonst `offen`. -/
def abgabensatzDeckung (land : Land) (satzCent vorjahrCent : Nat) (gesetzBestimmtAnderes jaehrlichZuBeschliessen : Bool) : Wertung :=
  if land ≠ .ooe ∧ gesetzBestimmtAnderes = true then .offen
  else if satzCent = vorjahrCent then .ja
  else if land = .ooe ∧ jaehrlichZuBeschliessen = false then .offen
  else .nein

/-- `abgabensatzDeckung` während der Ermächtigung. -/
def abgabensatzGedeckt (land : Land) (l : Lage) (stichtag : Datum) (satzCent vorjahrCent : Nat)
    (gesetzBestimmtAnderes jaehrlichZuBeschliessen : Bool) : Option Wertung :=
  waehrendErmaechtigung land l stichtag
    (abgabensatzDeckung land satzCent vorjahrCent gesetzBestimmtAnderes jaehrlichZuBeschliessen)

example : abgabensatzDeckung .noe 500 500 false true = .ja ∧ abgabensatzDeckung .noe 600 500 false true = .nein ∧
    abgabensatzDeckung .bgld 600 500 true true = .offen ∧ abgabensatzDeckung .ooe 600 500 true true = .nein ∧
    abgabensatzDeckung .ooe 600 500 false false = .offen ∧
    abgabensatzGedeckt .noe ⟨false, false, false⟩ ⟨2027, 2, 1⟩ 500 500 false true = some .ja := by decide +kernel

/-- § 78 Z 3 Oö., § 69 Abs 2 Z 3 Bgld.: Darf während der Ermächtigung ein Kassenkredit aufgenommen werden? Niederösterreichs
§ 74 nennt keinen (`none`: nicht geregelt). `zweck`: zur Leistung der Ausgaben nach Z 1; `rahmenGewahrt`: Grenzen des § 83 Oö.
bzw. § 74 Bgld.; `unbedingtErforderlich` verlangt nur Oberösterreich. -/
def kassenkreditGedeckt (land : Land) (l : Lage) (stichtag : Datum) (zweck rahmenGewahrt : Bool)
    (unbedingtErforderlich : Wertung) : Option Wertung :=
  match land with
  | .noe => none
  | .ooe => waehrendErmaechtigung land l stichtag ((Wertung.ofBool (zweck && rahmenGewahrt)).und unbedingtErforderlich)
  | .bgld => waehrendErmaechtigung land l stichtag (Wertung.ofBool (zweck && rahmenGewahrt))

theorem noe_kassenkredit_nicht_geregelt (l : Lage) (s : Datum) (z r : Bool) (w : Wertung) :
    kassenkreditGedeckt .noe l s z r w = none := rfl

example : kassenkreditGedeckt .noe ⟨false, false, false⟩ ⟨2027, 2, 1⟩ true true .ja = none :=
  noe_kassenkredit_nicht_geregelt _ _ true true .ja

example : kassenkreditGedeckt .ooe ⟨false, false, false⟩ ⟨2027, 2, 1⟩ true true .ja = some .ja ∧
    kassenkreditGedeckt .ooe ⟨false, false, false⟩ ⟨2027, 2, 1⟩ true true .nein = some .nein ∧
    kassenkreditGedeckt .bgld ⟨false, false, false⟩ ⟨2027, 2, 1⟩ true true .nein = some .ja ∧
    kassenkreditGedeckt .bgld ⟨false, false, false⟩ ⟨2027, 2, 1⟩ true false .ja = some .nein ∧
    kassenkreditGedeckt .bgld ⟨false, false, false⟩ ⟨2027, 8, 2⟩ true true .ja = none := by decide +kernel

end AustrianLawLean.GemeindeOrdnung.Provisorium
