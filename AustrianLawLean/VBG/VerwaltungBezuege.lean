import AustrianLawLean.VBG.VerwaltungEinreihung
import AustrianLawLean.VBG.Bezuege
import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.GehG.Gehaltsschema

/-!
# Funktionszulage, fixes Monatsentgelt, Ergänzungszulage, Prämien, Exekutivdienstzulage und Pensionskasse (§§ 73 bis 76, 78, 78a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 73 (`NOR40274557`), § 74 (`NOR40274558`), § 75 (`NOR40212527`), § 76 (`NOR12116841`), § 78 (`NOR40034711`), § 78a (`NOR40274559`), § 84c (`NOR40274562`).

Ergänzend gelesen: Gehaltsgesetz 1956 § 31 (`NOR40274362`), § 40a (`NOR40274364`), § 40b (`NOR40274365`) und § 40c (`NOR40274366`), nur für die verwendeten Beträge.

Personenkreis: Vertragsbedienstete des Bundes der Schemata v und h (§§ 73 bis 76 und 78); § 78a nennt weitere Bedienstete und die Landesvertragslehrpersonen. Beamtinnen und Beamte sowie sonstige Landes- und
Gemeindebedienstete fallen nicht darunter, soweit § 78a sie nicht nennt. § 72 gibt es seit 1. Jänner 2023 nicht mehr, § 77 steht in `VBG.Entlohnung`.

Zitate:
* **§ 84c Abs 1 Z 2 VBG:** „die Funktionszulage der Regelstufe spätestens mit jenem Tag, der auf den Tag folgt, mit dem die Ausbildungsphase nach § 66 in der bis zum Ablauf des 31. Dezember 2022 geltenden Fassung abgelaufen wäre.“
* **§ 73 Abs 2a Z 3 VBG:** „in den Entlohnungsgruppen v4 und h2 ab dem auf die Vollendung eines Besoldungsdienstalters von einem Jahr folgenden Monatsersten.“
* **§ 73 Abs 3 VBG:** „Durch die für die Bewertungsgruppen v1/4 und v2/6 vorgesehene Funktionszulage gelten alle Mehrleistungen des Vertragsbediensteten in zeitlicher und mengenmäßiger Hinsicht als abgegolten.“
* **§ 74 Abs 4 Satz 2 VBG:** „13,65% des fixen Monatsentgelts gelten als Abgeltung für zeitliche Mehrleistungen.“
* **§ 75 Abs 1 VBG (Auszug):** „gebührt ihm eine Ergänzungszulage, wenn das jeweilige Monatsentgelt in der neuen Verwendung niedriger ist als das Monatsentgelt, auf das der Vertragsbedienstete bisher Anspruch gehabt hat.“
* **§ 76 Abs 3 VBG:** „Die Summe der in einem Kalenderjahr dem Vertragsbediensteten zuerkannten Leistungsprämien darf nicht niedriger als 10% und nicht höher als 50% des ihm gebührenden Monatsentgeltes einschließlich allfälliger Zulagen sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: Justiz, Rechtssätze zu §§ 73, 74, 75, 76, 78 und 78a (2. Jänner 2027).
* **OGH RS0128214 (9 ObA 44/12d):** »Dem Verständnis eines auf die jeweilige Dauer der Befristung abstellenden Anspruchs auf Ergänzungszulage wurde mit der Dienstrechts‑Novelle 2007, BGBl I Nr 53/2007, in § 75 Abs 3 Z 4 VBG explizit Rechnung getragen« (Erlöschen auch bei anderen als fünfjährigen Befristungen; im Modell die Eingabe zu § 75 Abs 3 Z 4).
* RS0117627 (8 ObA 190/02b) betrifft das Bundesmuseen-Gesetz und nennt die Pensionskassenzusage nur als Folge des Übertritts in die Schemata v oder h; RS0114721 betrifft das Erbrecht und nicht diesen Paragraphen. Beide werden nicht verwendet.
Zu §§ 73, 74, 76 und 78 kein Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

### § 74 Abs 1 VBG: Verweis auf den aufgehobenen § 72
**Art:** Wortlaut
**Wortlaut:** Das fixe Monatsentgelt steht anstelle „des Monatsentgelts nach den §§ 71 oder 72“; § 72 ist seit 1. Jänner 2023 aufgehoben (§ 100 Abs 109 Z 5, BGBl. I Nr. 205/2022).
**Rechtsprechung:** keine gefunden.
**Modell:** Der Verweis läuft ins Leere und hat keine Folge. Eingetragen in `site/fehler/`.

### § 74 Abs 2 Z 3 Satz 2 VBG: Fixgehalt der Generalsekretärin
**Art:** Wortlaut
**Wortlaut:** Die Abweichung steht in Z 3 (v1/7), der verwiesene Satz des § 31 Abs 2 GehG gilt für die Funktionsgruppe 9. Ob sie auch in v1/5 und v1/6 gilt, sagt der Text nicht eindeutig.
**Rechtsprechung:** keine gefunden.
**Modell:** In v1/5 und v1/6 offen, in v1/7 gilt das Fixgehalt nach § 31 Abs 2 Z 3 lit b GehG.

### § 75 Abs 5 und 6 VBG: Bemessungsgrundlage
**Art:** Wortlaut
**Wortlaut:** Die Abs 5 und 6 sagen, dass 69,11 % der alten Funktionszulage beziehungsweise 86,35 % des alten fixen Monatsentgelts „der Bemessung der Ergänzungszulage“ zugrunde zu legen sind; wie sie mit der Differenzrechnung des Abs 2 zusammenwirken, sagt der Text nicht.
**Rechtsprechung:** keine gefunden.
**Modell:** Nur die Grundlage wird gerechnet (`grundlageNachAbs5`, `grundlageNachAbs6`); die Höhe der Ergänzungszulage aus beiden ist nicht kombiniert.

## Annahmen

* Anteile (30,89 %, 13,65 %, 69,11 %, 86,35 %) werden kaufmännisch auf ganze Cent gerundet (§ 18 Abs 3).
* Dauern in Monaten (§ 73 Abs 5 und 7, § 74 Abs 6) zählen angefangene Monate: sechs Monate und ein Tag sind 7, zwölf Monate und ein Tag 13.
* § 74 Abs 2: „für die ersten fünf Jahre“ sind die anrechenbaren Monate unter 60; ab dem 61. Monat der höhere Betrag.
* § 76 Abs 3: Wurde im Jahr keine Prämie zuerkannt, prüft die Grenze nichts.
* Die Gehaltsanpassung 2027 ist nicht kundgemacht; die Beträge sind die der geltenden Fassung.

## Nicht modelliert

@nicht-modelliert 10008115/p73/abs5/satz2: Aufhebungsvermerk zu Abs 6
@nicht-modelliert 10008115/p74/abs3/z1: Die Hemmungen nach § 29c, § 29e Abs 5 und § 29h Abs 2 sind in den anrechenbaren Monaten (Eingabe) zu berücksichtigen
@nicht-modelliert 10008115/p74/abs3/satz1: Die Hemmungen nach § 29c, § 29e Abs 5 und § 29h Abs 2 sind in den anrechenbaren Monaten (Eingabe) zu berücksichtigen
@nicht-modelliert 10008115/p76/abs1: Leistungsprämien „können“ widerrufbar gezahlt werden: kein Anspruch
@nicht-modelliert 10008115/p76/abs2: Vorgabe für das Ermessen der Fachaufsicht (enger zeitlicher Zusammenhang, Leistungsbereitschaft, Mittel) ohne Zahl
@nicht-modelliert 10008115/p76/abs5/satz2: Aufteilung der Mittel nach Personalständen; Zuweisung der Dienststellen ohne Anspruch Einzelner
@nicht-modelliert 10008115/p78/t1/satz2: § 40c Abs 6 GehG betrifft nur Ansprüche für das Jahr 1999 auf Antrag
@nicht-modelliert 10008115/p78a/abs1/s1/satz2: Pflicht zum Abschluss eines Kollektivvertrags und eines Pensionskassenvertrags; Inhalt nicht Gegenstand
@nicht-modelliert 10008115/p78a/abs2/satz1: Kollektivvertrag abweichend vom ArbVG; Inhalt nicht Gegenstand
@nicht-modelliert 10008115/p78a/abs2/satz2: Mindestinhalt des Kollektivvertrags
@nicht-modelliert 10008115/p78a/abs2/satz3: Anwendung des ArbVG auf den Kollektivvertrag
@nicht-modelliert 10008115/p78a/abs2/satz4: Kundmachung des Kollektivvertrags durch den Bund
@nicht-modelliert 10008115/p78a/abs3: Vertretung des Bundes beim Abschluss
@nicht-modelliert 10008115/p78a/abs4/satz1: gesonderter Kollektivvertrag für Professoren
@nicht-modelliert 10008115/p78a/abs4/satz2: Zuständigkeit des Dachverbands
@nicht-modelliert 10008115/p78a/abs4/satz3: Zeitraum vom 1. Oktober 2001 bis 31. Dezember 2003, abgeschlossen und heute ohne neue Anwendung
@nicht-modelliert 10008115/p78a/abs4/satz4: Dienstgeberbeitrag für den abgeschlossenen Zeitraum 2001 bis 2003
@nicht-modelliert 10008115/p78a/abs4/satz5: Aufwandtragung für den abgeschlossenen Zeitraum 2001 bis 2003
@nicht-modelliert 10008115/p78a/abs5/z1: Die Länder dürfen auch eine überbetriebliche Zusage erteilen; Inhalt ohne Folge für den Anspruch dem Grunde nach
@nicht-modelliert 10008115/p78a/abs5/z2: Organe des Landes an Stelle der Bundesorgane
@nicht-modelliert 10008115/p78a/abs5/z3: Die Regelungen des Bundeskollektivvertrags gelten unmittelbar; Inhalt nicht Gegenstand
@nicht-modelliert 10008115/p78a/abs5/z4: ArbVG und BPG für die Landesvertragslehrpersonen, soweit nötig
@nicht-modelliert 10008115/p78a/abs6/satz1: Einleitung; die Wege der Z 1 bis 6 sind Länderrecht
@nicht-modelliert 10008115/p78a/abs6/z1/satz1: Anpassungsbestimmungen im Bundeskollektivvertrag
@nicht-modelliert 10008115/p78a/abs6/z1/satz2: Angebot der Bundespensionskasse an die Länder
@nicht-modelliert 10008115/p78a/abs6/z2/satz1: Verordnungsermächtigung der Länder
@nicht-modelliert 10008115/p78a/abs6/z2/satz2: Annahme des Angebots durch das Land
@nicht-modelliert 10008115/p78a/abs6/z2/satz3: Mitteilung der Verordnung an die Bundeskanzlerin oder den Bundeskanzler
@nicht-modelliert 10008115/p78a/abs6/z2/satz4: Rückwirkung nur für Verordnungen des Jahres 2009 bis 1. Jänner 2009
@nicht-modelliert 10008115/p78a/abs6/z3/satz1: Wirkung des Kollektivvertrags mit seinem Inhalt nach der Verordnung; Inhalt nicht Gegenstand
@nicht-modelliert 10008115/p78a/abs6/z3/satz2: Änderungen des Pensionskassenvertrags wirken für das Land
@nicht-modelliert 10008115/p78a/abs6/z6/satz1: Nachwirkung nach § 13 ArbVG nach Aufhebung einer Verordnung, bis ein Landeskollektivvertrag oder Einzelvereinbarungen bestehen
@nicht-modelliert 10008115/p78a/abs6/z6/satz2: Ablösung durch den Landeskollektivvertrag ohne § 3 Abs 1b und 1c BPG
@nicht-modelliert 10008115/p78a/abs7/satz1: Pflicht des Landes zur Kündigung bei Wegfall der Bundesverpflichtung; diese besteht heute
@nicht-modelliert 10008115/p78a/abs7/satz2: Rechte in diesem Fall nach § 6 Abs 2 und 3 BPG (nicht gelesen)
@nicht-modelliert 10008115/p78a/abs8/satz1: Kollektivvertragliche Pensionskassenregelungen nach dem BPK-Gesetz mit dem ÖGB
@nicht-modelliert 10008115/p78a/abs8/satz2: Einordnung dieser Kollektivverträge
@nicht-modelliert 10008115/p78a/abs8/satz3: ArbVG auf diese Kollektivverträge
@nicht-modelliert 10008115/p78a/abs8/satz4: Kundmachung durch den Bund
@nicht-modelliert 10008115/p78a/abs9/satz1: Kollektivvertragsfähigkeit eines vom Bund mitgegründeten Vereins
@nicht-modelliert 10008115/p78a/abs9/satz2: Beschränkung dieser Fähigkeit auf Abs 8
@nicht-modelliert 10008115/p78a/abs9/satz3: Erlöschen der Kollektivverträge bei Vereinsauflösung
@nicht-modelliert 10008115/p78a/abs10: Einbeziehung überlassener Arbeitskräfte in Kollektivverträgen ist möglich („können“)

* § 78 mit § 40a Abs 5 GehG: Anfall, Ruhen und Teilzeit der Vergütung für besondere Gefährdung richten sich nach § 82 Abs 2 und 4 bis 8 GehG (nicht gelesen); gerechnet ist nur der volle Monatsbetrag.
* § 75 Abs 11 Satz 2: die Bemessung nach § 36a GehG ist nicht gerechnet, nur die Obergrenze des Satzes 3.
* Die „entsprechende Verwendung“ im Sinne des § 78 (§§ 40a bis 40c GehG) ist Eingabe; welche Verwendung entspricht, ist offen.

Mutation: Die Überlebenden sind gleichwertig: `regelstufe` für Gruppen ohne Bewertungsgruppe (keine `Bewertung` führt dorthin), der Vergleichstag in
`erklaerungWirksamAb` (beide Seiten sind Monatserste), `<` oder `≤` in `zulageBeiHoehererFunktion` (bei Gleichheit dasselbe) und die Beispieldaten `ezMuster`
(0 oder 1 Monat, beides unter 36). `vbg_funktionszulage_regelstufe_hoeher` ist eine Eigenschaft der Tabelle; die Beträge hält `vbg_funktionszulage_spaltensummen` fest.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73, 74, 75, 76, 78, 78a VBG (Funktionszulage, fixes Monatsentgelt, Ergänzungszulage, Prämien, Vergütungen, Pensionskasse), OGH RS0128214 | `vbg_funktionszulage_regelstufe_hoeher`, `vbg_fixentgelt_je_gruppe`, `vbg_ergaenzungszulage_nur_bei_niedrigerem_entgelt`, `vbg_pensionskasse_jahrgang`

namespace AustrianLawLean.VBG.VerwaltungBezuege

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open VBG.Entlohnung (Entlohnungsgruppe EntlohnungsgruppeH wirksamNachVollendung)
open VBG.VerwaltungEinreihung (Gruppe anzahlBewertungsgruppen)
open VBG.Bezuege (rundung)
open GehG.Bezuege (folgemonatserster)

/-! ## Funktionszulage (§ 73) -/

/-- Eine Bewertungsgruppe mit Funktionszulage (§ 73 Abs 2). -/
inductive Bewertung where
  | v1_1 | v1_2 | v1_3 | v1_4
  | v2_1 | v2_2 | v2_3 | v2_4 | v2_5 | v2_6
  /-- v3/1 und h1/1 haben dieselben Beträge. -/
  | v3_1 | v3_2 | v3_3 | v3_4 | v3_5
  | h1_1 | h1_2 | h1_3 | h1_4
  | v4_1 | v4_2 | v4_3
  | h2_1 | h2_2 | h2_3
  deriving DecidableEq, Repr

/-- § 73 Abs 2: Die monatliche Funktionszulage in Cent: Einstiegsstufe und Regelstufe. v1/5 bis v1/7 haben keine (dort fixes Monatsentgelt, § 74).
    @key p73/abs2 -/
def funktionszulageBetraege : Bewertung → Nat × Nat
  | .v1_1 => (20340, 40670) | .v1_2 => (20340, 66180) | .v1_3 => (20340, 82760) | .v1_4 => (20340, 199800)
  | .v2_1 => (3620, 7240) | .v2_2 => (11090, 22190) | .v2_3 => (18550, 37110) | .v2_4 => (18550, 54320) | .v2_5 => (18550, 71370) | .v2_6 => (18550, 138400)
  | .v3_1 | .h1_1 => (2690, 5350) | .v3_2 | .h1_2 => (6000, 11990) | .v3_3 | .h1_3 => (9310, 18640) | .v3_4 | .h1_4 => (9310, 32960) | .v3_5 => (9310, 48540)
  | .v4_1 | .h2_1 => (2890, 5770) | .v4_2 | .h2_2 => (4890, 9750) | .v4_3 | .h2_3 => (6880, 13740)

example : funktionszulageBetraege .v1_4 = (20340, 199800) ∧ funktionszulageBetraege .v2_1 = (3620, 7240) ∧ funktionszulageBetraege .h1_4 = (9310, 32960) ∧
    funktionszulageBetraege .v3_5 = (9310, 48540) ∧ funktionszulageBetraege .h2_3 = (6880, 13740) ∧ funktionszulageBetraege .v4_1 = (2890, 5770) := by decide

/-- Die Gruppe zu einer Bewertungsgruppe. -/
def gruppe : Bewertung → Gruppe
  | .v1_1 | .v1_2 | .v1_3 | .v1_4 => .v .v1
  | .v2_1 | .v2_2 | .v2_3 | .v2_4 | .v2_5 | .v2_6 => .v .v2
  | .v3_1 | .v3_2 | .v3_3 | .v3_4 | .v3_5 => .v .v3
  | .h1_1 | .h1_2 | .h1_3 | .h1_4 => .h .h1
  | .v4_1 | .v4_2 | .v4_3 => .v .v4
  | .h2_1 | .h2_2 | .h2_3 => .h .h2

/-- Die Angaben zum Übergang nach § 84c Abs 1. `anspruch31122022`: zum Ablauf des 31. Dezember 2022 Anspruch auf eine Funktionszulage nach § 73 alter
    Fassung, oder er hätte bestanden, wäre die Bewertungsgruppe eine mit Funktionszulage gewesen (Z 1). `ausbildungsphaseAblauf`: nur für wen sich die Person
    zum Ablauf des 31. Dezember 2022 in der Ausbildungsphase befand: der Tag, mit dem diese nach § 66 alter Fassung abgelaufen wäre, sonst `none` (Z 2). -/
structure Uebergang84c where
  anspruch31122022 : Bool
  ausbildungsphaseAblauf : Option Datum

def keinUebergang : Uebergang84c := ⟨false, none⟩

/-- § 84c Abs 1: Gebührt abweichend von § 73 Abs 2a schon auf Grund des Übergangs die Regelstufe? Z 1 ab 1. Jänner 2023; Z 2 ab dem Tag, der auf den
    Ablauf der Ausbildungsphase folgt (dieser erste Tag zählt schon). Vor dem 1. Jänner 2023 ist nichts geregelt (`false`).
    @key 10008115/p84c/abs1/satz1 @key 10008115/p84c/abs1/z1 @key 10008115/p84c/abs1/z2 -/
def regelstufeNach84c (u : Uebergang84c) (tag : Datum) : Bool :=
  le ⟨2023, 1, 1⟩ tag && (u.anspruch31122022 || match u.ausbildungsphaseAblauf with | some a => lt a tag | none => false)

/-- § 73 Abs 2a mit § 84c Abs 1: Gebührt die Regelstufe? In v1 ab Entlohnungsstufe 3; in v2, v3 und h1 ab Stufe 2; in v4 und h2 ab dem Monatsersten, der auf die
    Vollendung eines Besoldungsdienstalters von einem Jahr folgt; nach dem Übergang des § 84c Abs 1 schon vorher.
    @key p73/abs2a/satz1 @key p73/abs2a/satz2 @key p73/abs2a/z1 @key p73/abs2a/z2 @key p73/abs2a/z3 -/
def regelstufe (b : Bewertung) (entlohnungsstufe : Nat) (bdaBeginn tag : Datum) (u : Uebergang84c) : Bool :=
  regelstufeNach84c u tag ||
  match gruppe b with
  | .v .v1 => decide (3 ≤ entlohnungsstufe)
  | .v .v2 | .v .v3 | .h .h1 => decide (2 ≤ entlohnungsstufe)
  | .v .v4 | .h .h2 => le (wirksamNachVollendung bdaBeginn 12) tag
  | .v .v5 | .h .h3 | .h .h4 | .h .h5 => false

example : regelstufe .v1_1 2 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ keinUebergang = false ∧ regelstufe .v1_1 3 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ keinUebergang = true ∧
    regelstufe .v2_3 1 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ keinUebergang = false ∧ regelstufe .v2_3 2 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ keinUebergang = true ∧
    regelstufe .h1_2 2 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ keinUebergang = true ∧ regelstufe .v4_2 1 ⟨2026, 3, 17⟩ ⟨2027, 3, 31⟩ keinUebergang = false ∧
    regelstufe .v4_2 1 ⟨2026, 3, 17⟩ ⟨2027, 4, 1⟩ keinUebergang = true ∧ regelstufe .h2_1 1 ⟨2026, 3, 17⟩ ⟨2027, 4, 1⟩ keinUebergang = true := by decide

/-- Beispiel: In v1 Stufe 1 gibt der Übergang die Regelstufe: mit Anspruch am 31. Dezember 2022 ab 1. Jänner 2023, in der Ausbildungsphase erst am Tag nach
    deren Ablauf. -/
example : regelstufe .v1_1 1 ⟨2022, 1, 1⟩ ⟨2022, 12, 31⟩ ⟨true, none⟩ = false ∧ regelstufe .v1_1 1 ⟨2022, 1, 1⟩ ⟨2023, 1, 1⟩ ⟨true, none⟩ = true ∧
    regelstufe .v1_1 1 ⟨2022, 1, 1⟩ ⟨2024, 6, 30⟩ ⟨false, some ⟨2024, 6, 30⟩⟩ = false ∧
    regelstufe .v1_1 1 ⟨2022, 1, 1⟩ ⟨2024, 7, 1⟩ ⟨false, some ⟨2024, 6, 30⟩⟩ = true ∧
    regelstufeNach84c ⟨false, some ⟨2022, 1, 1⟩⟩ ⟨2022, 12, 31⟩ = false := by decide

/-- Befund: Wer zum 31. Dezember 2022 Anspruch auf eine Funktionszulage hatte (oder fiktiv gehabt hätte), hat ab 1. Jänner 2023 in jeder Bewertungsgruppe
    und Entlohnungsstufe die Regelstufe. -/
theorem vbg_funktionszulage_regelstufe_altanspruch (b : Bewertung) (stufe : Nat) (bda : Datum) (a : Option Datum) (tag : Datum)
    (h : le ⟨2023, 1, 1⟩ tag = true) : regelstufe b stufe bda tag ⟨true, a⟩ = true := by
  simp [regelstufe, regelstufeNach84c, h]

/-- § 73 Abs 1 und 5: Liegt eine Betrauung vor, die die Zulage auslöst? Normal die dauernde Betrauung; in Dienstbereichen mit Versetzungen die Übertragung einer Funktion für einen Zeitraum, der nach der
    Bestätigung der Personalstelle ein Jahr übersteigen soll. Eine dauernde Betrauung ist nie möglich, wenn schon eine andere Person dauernd betraut ist (Abs 1 Satz 3), auch nicht an Stelle der Übertragung
    (Lesart). Befristete Dienstverhältnisse und Ersatzkräfte stehen dem nicht entgegen.
    @key p73/abs1/satz2 @key p73/abs1/satz3 @key p73/abs5/satz1 -/
def betrauungGegeben (versetzungsbereich dauerndBetraut : Bool) (uebertragungBestaetigtMonate : Nat) (anderePersonDauerndBetraut : Bool) : Bool :=
  (if versetzungsbereich then decide (12 < uebertragungBestaetigtMonate) else dauerndBetraut) && !anderePersonDauerndBetraut

example : betrauungGegeben false true 0 false = true ∧ betrauungGegeben false false 99 false = false ∧ betrauungGegeben false true 0 true = false ∧
    betrauungGegeben true false 13 false = true ∧ betrauungGegeben true true 12 false = false := by decide

/-- § 73 Abs 1 Satz 1, Abs 2 und 2a: Die monatliche Funktionszulage in Cent. `none`: keine, weil keine Betrauung vorliegt.
    @key p73/abs1/satz1 -/
def funktionszulage (b : Bewertung) (betraut regel : Bool) : Option Nat :=
  if betraut then some (if regel then (funktionszulageBetraege b).2 else (funktionszulageBetraege b).1) else none

example : funktionszulage .v1_4 true true = some 199800 ∧ funktionszulage .v1_4 true false = some 20340 ∧ funktionszulage .v1_4 false true = none := by decide

/-- Befund: In jeder Bewertungsgruppe ist die Regelstufe höher als die Einstiegsstufe. -/
theorem vbg_funktionszulage_regelstufe_hoeher (b : Bewertung) : (funktionszulageBetraege b).1 < (funktionszulageBetraege b).2 := by
  cases b <;> decide

/-- Die Spaltensummen der Funktionszulagen (Abschrift-Kontrolle, Einstiegs- und Regelstufe). -/
theorem vbg_funktionszulage_spaltensummen :
    ([Bewertung.v1_1, .v1_2, .v1_3, .v1_4, .v2_1, .v2_2, .v2_3, .v2_4, .v2_5, .v2_6, .v3_1, .v3_2, .v3_3, .v3_4, .v3_5, .h1_1, .h1_2, .h1_3, .h1_4,
      .v4_1, .v4_2, .v4_3, .h2_1, .h2_2, .h2_3].map (fun b => (funktionszulageBetraege b).1)).sum = 263520 ∧
    ([Bewertung.v1_1, .v1_2, .v1_3, .v1_4, .v2_1, .v2_2, .v2_3, .v2_4, .v2_5, .v2_6, .v3_1, .v3_2, .v3_3, .v3_4, .v3_5, .h1_1, .h1_2, .h1_3, .h1_4,
      .v4_1, .v4_2, .v4_3, .h2_1, .h2_2, .h2_3].map (fun b => (funktionszulageBetraege b).2)).sum = 964980 := by decide

/-- § 73 Abs 3 Satz 1: Gelten durch die Zulage alle Mehrleistungen als abgegolten? In v1/4 und v2/6.
    @key p73/abs3/satz1 -/
def alleMehrleistungenAbgegolten (b : Bewertung) (ausschlussErklaert : Bool) : Bool := (b = .v1_4 || b = .v2_6) && !ausschlussErklaert

/-- § 73 Abs 3 Satz 2: Der Anteil von 30,89 % für zeitliche Mehrleistungen in Cent.
    @key p73/abs3/satz2 -/
def zeitlicherAnteil (zulage : Nat) : Nat := rundung (zulage * 3089) 10000

/-- § 73 Abs 3b Satz 1: Die um 30,89 % verminderte Zulage nach einer Erklärung.
    @key p73/abs3b/satz1 -/
def reduzierteZulage (zulage : Nat) : Nat := zulage - zeitlicherAnteil zulage

example : alleMehrleistungenAbgegolten .v1_4 false = true ∧ alleMehrleistungenAbgegolten .v2_6 false = true ∧ alleMehrleistungenAbgegolten .v1_3 false = false ∧
    alleMehrleistungenAbgegolten .v1_4 true = false ∧ zeitlicherAnteil 199800 = 61718 ∧ reduzierteZulage 199800 = 138082 := by decide

/-- § 73 Abs 3a: Ab wann wirkt die Erklärung? `none`: sie ist wegen einer Bedingung unwirksam. Frühestens mit dem Monatsersten des Abgabemonats; ein später bestimmter Zeitpunkt wirkt mit dem Monatsersten seines Monats.
    @key p73/abs3a/satz1 @key p73/abs3a/satz2 @key p73/abs3a/satz3 @key p73/abs3a/satz4 -/
def erklaerungWirksamAb (abgabe : Datum) (bestimmterZeitpunkt : Option Datum) (mitBedingung : Bool) : Option Datum :=
  if mitBedingung then none
  else
    let ab : Datum := ⟨abgabe.jahr, abgabe.monat, 1⟩
    match bestimmterZeitpunkt with
    | some z => some (if le ab ⟨z.jahr, z.monat, 1⟩ then ⟨z.jahr, z.monat, 1⟩ else ab)
    | none => some ab

example : erklaerungWirksamAb ⟨2027, 3, 17⟩ none false = some ⟨2027, 3, 1⟩ ∧ erklaerungWirksamAb ⟨2027, 3, 17⟩ (some ⟨2027, 5, 20⟩) false = some ⟨2027, 5, 1⟩ ∧
    erklaerungWirksamAb ⟨2027, 3, 17⟩ (some ⟨2027, 1, 20⟩) false = some ⟨2027, 3, 1⟩ ∧ erklaerungWirksamAb ⟨2027, 3, 17⟩ none true = none := by decide

/-- § 73 Abs 3a Satz 1 und 5: Der letzte Tag des Ausschlusses: nach zwölf Monaten, oder früher mit dem Ende des Monats der Abberufung vom Arbeitsplatz oder der Beendigung der Betrauung.
    @key p73/abs3a/satz5 -/
def ausschlussEndet (wirksamAb : Datum) (abberufung : Option Datum) : Datum :=
  let zwoelf := vortag (plusMonate wirksamAb 12)
  match abberufung with
  | some a =>
    let monatsende := vortag (folgemonatserster a)
    if lt monatsende zwoelf then monatsende else zwoelf
  | none => zwoelf

example : ausschlussEndet ⟨2027, 3, 1⟩ none = ⟨2028, 2, 29⟩ ∧ ausschlussEndet ⟨2027, 3, 1⟩ (some ⟨2027, 5, 10⟩) = ⟨2027, 5, 31⟩ ∧
    ausschlussEndet ⟨2027, 3, 1⟩ (some ⟨2029, 1, 1⟩) = ⟨2028, 2, 29⟩ := by decide

/-- § 73 Abs 3b Satz 2 und 3: Wie viele Stunden Mehrdienst im Monat sind als Überstunden zulässig und wie viele darüber sind 1:1 in Freizeit auszugleichen?
    @key p73/abs3b/satz2 @key p73/abs3b/satz3 -/
def mehrdienstAufteilung (stundenImMonat : Nat) : Nat × Nat := (min stundenImMonat 40, stundenImMonat - 40)

example : mehrdienstAufteilung 40 = (40, 0) ∧ mehrdienstAufteilung 41 = (40, 1) ∧ mehrdienstAufteilung 12 = (12, 0) := by decide

/-- § 73 Abs 4: Für das Schema h bei dauernder Betrauung mit einer Funktion einer höheren Entlohnungsgruppe: die höhere Zulage, außer die eigene ist höher.
    @key p73/abs4/satz1 @key p73/abs4/satz2 -/
def zulageBeiHoehererFunktion (eigene hoehere : Nat) : Nat := if hoehere < eigene then eigene else hoehere

example : zulageBeiHoehererFunktion 5350 11990 = 11990 ∧ zulageBeiHoehererFunktion 32960 11990 = 32960 := by decide

/-- § 73 Abs 7: Bei vorübergehender Betrauung mit einem Arbeitsplatz einer höheren Bewertungsgruppe des Schemas v für mehr als sechs Monate die Zulage dieser Gruppe, sonst die bisherige (`none`: keine).
    `dauerMonate` zählt angefangene Monate (sechs Monate und ein Tag: 7). Die Entlohnungsstufe für die Regelstufe ist nach §§ 15 und 77 zu ermitteln (Eingabe `regel`).
    @key p73/abs7/satz1 @key p73/abs7/satz2 -/
def zulageBeiVoruebergehender (bisher : Option Nat) (hoeher : Bewertung) (regel : Bool) (dauerMonate : Nat) : Option Nat :=
  if 6 < dauerMonate then funktionszulage hoeher true regel else bisher

example : zulageBeiVoruebergehender (some 5350) .v2_2 true 6 = some 5350 ∧ zulageBeiVoruebergehender (some 5350) .v2_2 true 7 = some 22190 ∧
    zulageBeiVoruebergehender none .v2_2 false 7 = some 11090 := by decide

/-! ## Fixes Monatsentgelt (§ 74) -/

/-- Die Bewertungsgruppen mit fixem Monatsentgelt. -/
inductive Fixgruppe where
  | v1_5
  | v1_6
  | v1_7
  deriving DecidableEq, Repr

/-- § 74 Abs 1 und 2: Das fixe Monatsentgelt in Cent; `monate` sind die nach Abs 3 anrechenbaren Monate. `generalsekretaerin`: Verwendung als Generalsekretärin oder Generalsekretär oder als Sprecherin oder Sprecher der
    Bundesregierung; dann in v1/7 das Fixgehalt nach § 31 Abs 2 Z 3 lit b GehG (`none` in v1/5 und v1/6: offen).
    @key p74/abs1 @key p74/abs2/satz1 @key p74/abs2/z1 @key p74/abs2/z2 @key p74/abs2/z3/satz1 @key p74/abs2/z3/satz2 -/
def fixesEntgelt (g : Fixgruppe) (monate : Nat) (generalsekretaerin : Bool) : Option Nat :=
  if generalsekretaerin then (if g = .v1_7 then some 1458630 else none)
  else
    let (erste, spaeter) : Nat × Nat := match g with
      | .v1_5 => (1141180, 1204530)
      | .v1_6 => (1216310, 1279640)
      | .v1_7 => (1279640, 1366780)
    some (if 60 ≤ monate then spaeter else erste)

/-- Befund: Ab dem sechsten Jahr gebührt in jeder Gruppe mehr, und v1/7 beginnt beim höheren Betrag von v1/6. -/
theorem vbg_fixentgelt_je_gruppe :
    fixesEntgelt .v1_5 59 false = some 1141180 ∧ fixesEntgelt .v1_5 60 false = some 1204530 ∧ fixesEntgelt .v1_6 0 false = some 1216310 ∧
    fixesEntgelt .v1_6 60 false = some 1279640 ∧ fixesEntgelt .v1_7 59 false = some 1279640 ∧ fixesEntgelt .v1_7 60 false = some 1366780 := by decide

example : fixesEntgelt .v1_7 0 true = some 1458630 ∧ fixesEntgelt .v1_5 0 true = none ∧ fixesEntgelt .v1_6 90 true = none := by decide

/-- § 74 Abs 3 Z 2: Zählt eine Zeit für die Vorrückung in das höhere Fixgehalt? Zeiten in derselben oder einer höheren Bewertungsgruppe und Bundesdienstzeiten außerhalb des Schemas in gleich- oder höher zuzuordnender Verwendung.
    @key p74/abs3/z2/satz1 @key p74/abs3/z2/lita @key p74/abs3/z2/litb -/
def zeitZaehlt (gleicheOderHoehereBewertungsgruppe bundesdienstGleichOderHoeherZuzuordnen : Bool) : Bool :=
  gleicheOderHoehereBewertungsgruppe || bundesdienstGleichOderHoeherZuzuordnen

example : zeitZaehlt true false = true ∧ zeitZaehlt false true = true ∧ zeitZaehlt false false = false := by decide

/-- § 74 Abs 4: Der als Abgeltung für zeitliche Mehrleistungen geltende Anteil von 13,65 %.
    @key p74/abs4/satz1 @key p74/abs4/satz2 -/
def zeitlicherAnteilFix (fix : Nat) : Nat := rundung (fix * 1365) 10000

example : zeitlicherAnteilFix 1141180 = 155771 := by decide

/-- § 74 Abs 5: Kommt eine Ergänzungszulage nach § 15a in Betracht, wenn eine Person der Bewertungsgruppe v1/5, v1/6 oder v1/7 in eine andere Entlohnungsgruppe eingestuft wird? Nein.
    @key p74/abs5 -/
def ergaenzungszulage15aMoeglich (warInV15bisV17 andereEntlohnungsgruppe : Bool) : Wertung :=
  if warInV15bisV17 && andereEntlohnungsgruppe then .nein else .offen

example : ergaenzungszulage15aMoeglich true true = .nein ∧ ergaenzungszulage15aMoeglich false true = .offen := by decide

/-- § 74 Abs 6: Vorübergehende Betrauung mit einem Arbeitsplatz der Bewertungsgruppe v1/5 bis v1/7 für mehr als sechs Monate, ohne nach § 68 Abs 1 betraut zu sein: das fixe Monatsentgelt des Platzes; `none`: Abs 6 greift nicht.
    `dauerMonate` zählt angefangene Monate (sechs Monate und ein Tag: 7).
    @key p74/abs6 -/
def fixBeiVoruebergehender (g : Fixgruppe) (monate dauerMonate : Nat) (betrautNach68Abs1 : Bool) : Option Nat :=
  if decide (6 < dauerMonate) && !betrautNach68Abs1 then fixesEntgelt g monate false else none

example : fixBeiVoruebergehender .v1_5 0 7 false = some 1141180 ∧ fixBeiVoruebergehender .v1_5 0 6 false = none ∧ fixBeiVoruebergehender .v1_5 0 7 true = none := by decide

/-! ## Ergänzungszulage (§ 75) -/

/-- Die Angaben zur Ergänzungszulage nach § 75 Abs 1 und 8. -/
structure EzFall where
  /-- Einstufung in eine niedrigere Bewertungsgruppe derselben Entlohnungsgruppe. -/
  niedrigereBewertungsgruppe : Bool
  /-- Abberufung von einem Arbeitsplatz gemäß § 68 Abs 1a. -/
  abberufungNach68Abs1a : Bool
  /-- Überstellung in ein anderes Entlohnungsschema oder eine andere Entlohnungsgruppe (Abs 8 Z 1). -/
  anderesSchemaOderEntlohnungsgruppe : Bool
  /-- Der neue Arbeitsplatz gehört einer höheren Entlohnungsgruppe an (Z 2). -/
  neuerPlatzHoehereEntlohnungsgruppe : Bool
  /-- Die zeitlich begrenzte Funktion endet ohne Weiterbestellung, oder nach vorzeitiger Abberufung läuft die vorgesehene Dauer ab (Z 3). -/
  befristeteFunktionAbgelaufen : Bool
  /-- Abberufung von einer Funktion nach § 68 Abs 1a, dem Büro einer Generalsekretärin oder einem Arbeitsplatz nach § 4a Abs 1 Z 1 (Z 4). -/
  abberufungVonBesonderemPlatz : Bool
  /-- Verwendungszeiten nach Abs 9 am Tag der Wirksamkeit in Monaten. -/
  verwendungszeitenMonate : Nat
  /-- Bei Abberufung nach § 68 Abs 1a: die frühere Funktion wurde während der Betrauung weiter ausgeübt oder der Personalstand einer anderen Dienststelle beibehalten (Z 5). -/
  frueheFunktionWeiterAusgeuebt : Bool

/-- Muster: niedrigere Bewertungsgruppe, sonst nichts. -/
def ezMuster : EzFall :=
  { niedrigereBewertungsgruppe := true, abberufungNach68Abs1a := false, anderesSchemaOderEntlohnungsgruppe := false, neuerPlatzHoehereEntlohnungsgruppe := false,
    befristeteFunktionAbgelaufen := false, abberufungVonBesonderemPlatz := false, verwendungszeitenMonate := 0, frueheFunktionWeiterAusgeuebt := false }

/-- § 75 Abs 1 und 8: Gebührt eine Ergänzungszulage? `neu` und `bisher` sind die Monatsentgelte in Cent;
    hat die alte Zulage oder das alte fixe Entgelt Mehrleistungen abgegolten, ist `bisher` nach Abs 5 und 6 mit der verminderten Grundlage anzusetzen (Lesart, siehe Spannungen). Nur bei niedrigerer Bewertungsgruppe oder Abberufung nach § 68 Abs 1a und niedrigerem Entgelt; nicht in den Fällen des Abs 8.
    @key p75/abs1 @key p75/abs8/satz1 @key p75/abs8/z1 @key p75/abs8/z2 @key p75/abs8/z3 @key p75/abs8/z4/satz1 @key p75/abs8/z4/lita @key p75/abs8/z4/litb @key p75/abs8/z4/litc @key p75/abs8/z4/s1 @key p75/abs8/z5 -/
def ergaenzungszulageGebuehrt (f : EzFall) (neu bisher : Nat) : Bool :=
  (f.niedrigereBewertungsgruppe || f.abberufungNach68Abs1a) && decide (neu < bisher) &&
  !f.anderesSchemaOderEntlohnungsgruppe && !f.neuerPlatzHoehereEntlohnungsgruppe && !f.befristeteFunktionAbgelaufen &&
  !(f.abberufungVonBesonderemPlatz && decide (f.verwendungszeitenMonate < 36)) && !(f.abberufungNach68Abs1a && f.frueheFunktionWeiterAusgeuebt)

/-- Befund: Ohne niedrigeres Entgelt in der neuen Verwendung gibt es keine Ergänzungszulage. -/
theorem vbg_ergaenzungszulage_nur_bei_niedrigerem_entgelt (f : EzFall) (n b : Nat) (h : b ≤ n) : ergaenzungszulageGebuehrt f n b = false := by
  have : decide (n < b) = false := by simp; omega
  simp [ergaenzungszulageGebuehrt, this]

example : ergaenzungszulageGebuehrt ezMuster 300000 400000 = true ∧ ergaenzungszulageGebuehrt { ezMuster with niedrigereBewertungsgruppe := false } 300000 400000 = false ∧
    ergaenzungszulageGebuehrt { ezMuster with niedrigereBewertungsgruppe := false, abberufungNach68Abs1a := true } 300000 400000 = true ∧
    ergaenzungszulageGebuehrt { ezMuster with anderesSchemaOderEntlohnungsgruppe := true } 300000 400000 = false ∧
    ergaenzungszulageGebuehrt { ezMuster with neuerPlatzHoehereEntlohnungsgruppe := true } 300000 400000 = false ∧
    ergaenzungszulageGebuehrt { ezMuster with befristeteFunktionAbgelaufen := true } 300000 400000 = false ∧
    ergaenzungszulageGebuehrt { ezMuster with abberufungVonBesonderemPlatz := true, verwendungszeitenMonate := 35 } 300000 400000 = false ∧
    ergaenzungszulageGebuehrt { ezMuster with abberufungVonBesonderemPlatz := true, verwendungszeitenMonate := 36 } 300000 400000 = true ∧
    ergaenzungszulageGebuehrt { ezMuster with abberufungNach68Abs1a := true, frueheFunktionWeiterAusgeuebt := true } 300000 400000 = false ∧
    ergaenzungszulageGebuehrt { ezMuster with frueheFunktionWeiterAusgeuebt := true } 300000 400000 = true := by decide

/-- Von welchem Arbeitsplatz abberufen wird (§ 75 Abs 9). -/
inductive Abberufungsart where
  /-- Arbeitsplatz nach § 68 Abs 1a oder 5. -/
  | nachParagraf68
  /-- Arbeitsplatz nach § 69 Abs 7 Z 1, ohne Büro einer Generalsekretärin. -/
  | nachParagraf69Abs7
  /-- Leitung des Büros einer Generalsekretärin oder eines Generalsekretärs (Abs 8 Z 4 lit b). -/
  | bueroGeneralsekretaer
  deriving DecidableEq, Repr

/-- Eine frühere Verwendung. -/
inductive Verwendungsort where
  /-- Bewertungsgruppe v1/5 bis v1/7 oder zumindest gleichwertig im Dienst einer inländischen Gebietskörperschaft. -/
  | v157OderGleichwertig
  /-- Kabinett, Einrichtung nach § 7 Abs 3 BMG mit Beratung der Kanzlerin, Büro eines obersten Organs oder der Sprecherin der Bundesregierung. -/
  | kabinettUndGleichgestellte
  /-- Leitung des Büros einer Generalsekretärin oder eines Generalsekretärs. -/
  | leitungBueroGeneralsekretaer
  | andere
  deriving DecidableEq, Repr

/-- § 75 Abs 9: Zählt die Verwendung für die Verwendungszeiten des Abs 8 Z 4? Je nach dem Arbeitsplatz, von dem abberufen wird.
    @key p75/abs9/satz1 @key p75/abs9/z1 @key p75/abs9/z2 @key p75/abs9/z3 -/
def verwendungszeitZaehlt (a : Abberufungsart) (v : Verwendungsort) : Bool :=
  match a, v with
  | .nachParagraf68, .v157OderGleichwertig => true
  | .nachParagraf69Abs7, .kabinettUndGleichgestellte => true
  | .bueroGeneralsekretaer, .leitungBueroGeneralsekretaer => true
  | _, _ => false

example : verwendungszeitZaehlt .nachParagraf68 .v157OderGleichwertig = true ∧ verwendungszeitZaehlt .nachParagraf68 .kabinettUndGleichgestellte = false ∧
    verwendungszeitZaehlt .nachParagraf69Abs7 .kabinettUndGleichgestellte = true ∧ verwendungszeitZaehlt .nachParagraf69Abs7 .leitungBueroGeneralsekretaer = false ∧
    verwendungszeitZaehlt .bueroGeneralsekretaer .leitungBueroGeneralsekretaer = true ∧ verwendungszeitZaehlt .bueroGeneralsekretaer .andere = false := by decide

/-- § 75 Abs 2: Die Höhe ist die Differenz zwischen dem jeweiligen Entgelt auf dem alten Arbeitsplatz und dem jeweiligen Entgelt nach der Abberufung; spätere Vorrückungen zählen nur beim neuen Entgelt, der alte Betrag bleibt.
    @key p75/abs2/satz1 @key p75/abs2/z1 @key p75/abs2/z2 @key p75/abs2/s1 -/
def ergaenzungszulageHoehe (entgeltNeuJetzt entgeltAlterPlatz : Nat) : Nat := entgeltAlterPlatz - entgeltNeuJetzt

example : ergaenzungszulageHoehe 300000 400000 = 100000 ∧ ergaenzungszulageHoehe 410000 400000 = 0 := by decide

/-- § 75 Abs 4: Sind die Voraussetzungen für das Erlöschen durch unterlassene Bewerbung erfüllt? Dieselbe Bewertungsgruppe, Erfordernisse erfüllt und bei anderem Dienstort zumutbar (außer in Dienstbereichen mit Versetzungen).
    @key p75/abs4/satz1 @key p75/abs4/z1 @key p75/abs4/z2 @key p75/abs4/z3 @key p75/abs4/s1 -/
def bewerbungZumutbar (gleicheBewertungsgruppe erfuelltErfordernisse andererDienstort zumutbar versetzungsbereich : Bool) : Bool :=
  gleicheBewertungsgruppe && erfuelltErfordernisse && (versetzungsbereich || !andererDienstort || zumutbar)

example : bewerbungZumutbar true true false false false = true ∧ bewerbungZumutbar true true true false false = false ∧ bewerbungZumutbar true true true true false = true ∧
    bewerbungZumutbar true true true false true = true ∧ bewerbungZumutbar false true false false false = false ∧ bewerbungZumutbar true false false false false = false := by decide

/-- § 75 Abs 3: Erlischt der Anspruch? Z 1: neues Entgelt erreicht das bisherige. Z 2: erneute Einstufung in dieselbe oder eine höhere Bewertungsgruppe (nach Abberufung von § 68 Abs 1a nur bei neuerlicher Betrauung als Generalsekretärin oder
    Sprecher). Z 3: Aufforderung zur Bewerbung nicht befolgt und Voraussetzungen des Abs 4 erfüllt (nicht nach § 68 Abs 1a). Z 4: die befristete Bestellung würde bei Beibehalten des Arbeitsplatzes enden.
    @key p75/abs3/satz1 @key p75/abs3/z1 @key p75/abs3/z2 @key p75/abs3/z3 @key p75/abs3/z4 @key p75/abs3/s1 -/
def ergaenzungszulageErlischt (abberufungNach68Abs1a : Bool) (entgeltNeu entgeltBisher : Nat) (wiederGleicheOderHoehereBewertungsgruppe neuerlichGsOderSprecher bewerbungNichtBefolgt bewerbungZumutbarNachAbs4
    befristungWaereBeendet : Bool) : Bool :=
  decide (entgeltBisher ≤ entgeltNeu) ||
  (wiederGleicheOderHoehereBewertungsgruppe && (!abberufungNach68Abs1a || neuerlichGsOderSprecher)) ||
  (!abberufungNach68Abs1a && bewerbungNichtBefolgt && bewerbungZumutbarNachAbs4) || befristungWaereBeendet

example : ergaenzungszulageErlischt false 400000 400000 false false false false false = true ∧ ergaenzungszulageErlischt false 399999 400000 false false false false false = false ∧
    ergaenzungszulageErlischt false 300000 400000 true false false false false = true ∧ ergaenzungszulageErlischt true 300000 400000 true false false false false = false ∧
    ergaenzungszulageErlischt true 300000 400000 true true false false false = true ∧ ergaenzungszulageErlischt false 300000 400000 false false true true false = true ∧
    ergaenzungszulageErlischt false 300000 400000 false false true false false = false ∧ ergaenzungszulageErlischt true 300000 400000 false false true true false = false ∧
    ergaenzungszulageErlischt false 300000 400000 false false false true false = false ∧ ergaenzungszulageErlischt true 300000 400000 false false false false true = true := by decide

/-- § 75 Abs 5: Grundlage der Bemessung, wenn die alte Funktionszulage alle Mehrleistungen abgegolten hat und die neue das nicht tut oder es keine gibt: 69,11 % der alten; sonst `none` (Abs 5 greift nicht).
    @key p75/abs5/satz1 @key p75/abs5/z1 @key p75/abs5/z2 @key p75/abs5/s1 -/
def grundlageNachAbs5 (alteZulage : Nat) (alteAbgegolten neueVorhanden neueAbgegolten : Bool) : Option Nat :=
  if alteAbgegolten && (!neueVorhanden || !neueAbgegolten) then some (rundung (alteZulage * 6911) 10000) else none

example : grundlageNachAbs5 199800 true true false = some 138082 ∧ grundlageNachAbs5 199800 true false false = some 138082 ∧
    grundlageNachAbs5 199800 true true true = none ∧ grundlageNachAbs5 199800 false false false = none := by decide

/-- § 75 Abs 6: Grundlage der Bemessung, wenn bisher ein fixes Monatsentgelt gebührte und die neue Funktionszulage die Mehrleistungen nicht abgilt oder weder fixes Entgelt noch Funktionszulage besteht: 86,35 % des alten fixen Entgelts.
    @key p75/abs6/satz1 @key p75/abs6/z1 @key p75/abs6/z2 @key p75/abs6/s1 -/
def grundlageNachAbs6 (altesFix : Nat) (neuesFix neueZulage neueZulageAbgegolten : Bool) : Option Nat :=
  if (neueZulage && !neueZulageAbgegolten) || (!neuesFix && !neueZulage) then some (rundung (altesFix * 8635) 10000) else none

example : grundlageNachAbs6 1141180 false true false = some 985409 ∧ grundlageNachAbs6 1141180 false false false = some 985409 ∧
    grundlageNachAbs6 1141180 false true true = none ∧ grundlageNachAbs6 1141180 true false false = none := by decide

/-- § 75 Abs 7: Sind die Ergänzungszulagen nach Abs 5 und 6 der Bemessung von Nebengebühren für Mehrleistungen zugrunde zu legen? Nein.
    @key p75/abs7 -/
def grundlageFuerNebengebuehren (nachAbs5Oder6 : Bool) : Wertung := if nachAbs5Oder6 then .nein else .offen

example : grundlageFuerNebengebuehren true = .nein ∧ grundlageFuerNebengebuehren false = .offen := by decide

/-- § 75 Abs 10: Endet ein in einem befristeten Dienstverhältnis entstandener Anspruch mit dessen Umwandlung in ein unbefristetes?
    @key p75/abs10 -/
def endetMitUmwandlung (imBefristetenEntstanden umgewandelt : Bool) : Bool := imBefristetenEntstanden && umgewandelt

example : endetMitUmwandlung true true = true ∧ endetMitUmwandlung true false = false ∧ endetMitUmwandlung false true = false := by decide

/-- § 75 Abs 11: Bei dauernder Betrauung im Schema v mit einem Arbeitsplatz des § 254 Abs 16 BDG gebührt eine Ergänzungszulage; sie darf die durchschnittliche Höhe bei vergleichbaren Beamten (`hoechstens`) nicht übersteigen. `bemessen` ist der nach § 36a GehG
    ermittelte Betrag (Eingabe). `none`: Abs 11 greift nicht.
    @key p75/abs11/satz1 @key p75/abs11/satz3 @nicht-modelliert p75/abs11/satz2: die Bemessung nach § 36a GehG ist Eingabe -/
def ergaenzungszulageNachAbs11 (schemaVDauerndNach254Abs16 : Bool) (bemessen hoechstens : Nat) : Option Nat :=
  if schemaVDauerndNach254Abs16 then some (min bemessen hoechstens) else none

example : ergaenzungszulageNachAbs11 true 500 400 = some 400 ∧ ergaenzungszulageNachAbs11 true 300 400 = some 300 ∧ ergaenzungszulageNachAbs11 false 500 400 = none := by decide

/-! ## Leistungsprämie (§ 76) -/

/-- § 76 Abs 3: Liegt die Summe der im Kalenderjahr zuerkannten Prämien zwischen 10 % und 50 % des gebührenden Monatsentgelts samt Zulagen? `none`: es wurde keine zuerkannt.
    @key p76/abs3 -/
def praemiensummeZulaessig (summeImJahr monatsentgeltMitZulagen : Nat) : Option Bool :=
  if summeImJahr = 0 then none
  else some (decide (monatsentgeltMitZulagen ≤ summeImJahr * 10) && decide (summeImJahr * 2 ≤ monatsentgeltMitZulagen))

example : praemiensummeZulaessig 30000 300000 = some true ∧ praemiensummeZulaessig 29999 300000 = some false ∧ praemiensummeZulaessig 150000 300000 = some true ∧
    praemiensummeZulaessig 150001 300000 = some false ∧ praemiensummeZulaessig 0 300000 = none := by decide

/-- § 76 Abs 4: Darf die Prämie für die vorgesetzte Person aus den Mitteln für ihre Mitarbeiter kommen? Nein.
    @key p76/abs4 -/
def praemieAusMitarbeitermitteln (empfaengerIstVorgesetzte : Bool) : Wertung := if empfaengerIstVorgesetzte then .nein else .offen

example : praemieAusMitarbeitermitteln true = .nein ∧ praemieAusMitarbeitermitteln false = .offen := by decide

/-- § 76 Abs 5 Satz 1: Die jährlich bereitzustellenden Mittel: 0,25 % der Entgeltsumme (Monatsentgelte, Zulagen, Sonderzahlungen) der Vertragsbediensteten der Schemata v und h.
    @key p76/abs5/satz1 -/
def praemienmittel (entgeltsumme : Nat) : Nat := rundung (entgeltsumme * 25) 10000

example : praemienmittel 1000000000 = 2500000 := by decide

/-! ## Exekutivdienstzulage und Vergütungen (§ 78) -/

/-- § 78 Satz 1 mit § 40a Abs 1 GehG: Exekutivdienstzulage in Cent, für entsprechend verwendete Vertragsbedienstete der Schemata v und h (`entsprechendVerwendet`: die Verwendung entspricht einer des § 40a Abs 1). `none`: nach § 78 nichts.
    @key p78/t1/satz1 -/
def exekutivdienstzulage (schemaVoderH entsprechendVerwendet : Bool) : Option Nat :=
  if schemaVoderH && entsprechendVerwendet then some 14910 else none

example : exekutivdienstzulage true true = some 14910 ∧ exekutivdienstzulage true false = none ∧ exekutivdienstzulage false true = none := by decide

/-- Die Verwendungen des § 40a Abs 3 GehG. -/
inductive Gefaehrdung where
  /-- Höherer Dienst mit ständigem leitenden Vollzugsdienst in einer Justizanstalt. -/
  | justizanstalt
  /-- Rechtskundiger Dienst bei den Landespolizeidirektionen. -/
  | rechtskundigLpd
  /-- Amtsärztlicher Dienst bei den Landespolizeidirektionen. -/
  | amtsarztLpd
  deriving DecidableEq, Repr

/-- § 40a Abs 4 GehG: Der Prozentsatz des Referenzbetrags in Hundertstelprozent. -/
def gefaehrdungAnteil : Gefaehrdung → Nat
  | .justizanstalt => 1095
  | .rechtskundigLpd => 748
  | .amtsarztLpd => 730

/-- § 78 Satz 1 mit § 40a Abs 3 und 4 GehG: Vergütung für besondere Gefährdung in Cent; `referenzbetrag` ist der nach § 3 Abs 4 GehG (`GehG.Gehaltsschema.referenzbetrag`).
    @key p78/t1/satz1 -/
def gefaehrdungsVerguetung (g : Gefaehrdung) (referenzbetrag : Nat) : Nat := rundung (referenzbetrag * gefaehrdungAnteil g) 10000

example : gefaehrdungsVerguetung .justizanstalt 352235 = 38570 ∧ gefaehrdungsVerguetung .rechtskundigLpd 352235 = 26347 ∧
    gefaehrdungsVerguetung .amtsarztLpd 352235 = 25713 := by decide

/-- Die Tätigkeiten des militärluftfahrttechnischen Dienstes nach § 40b Abs 2 GehG. -/
inductive Luftfahrttechnik where
  | assistenzOhneBerufsausbildung
  | assistenzMitBerufsausbildung
  | wartMitGrundbefaehigung
  | wartErsterKlasse
  | pruefUndWerkmeister
  | leitendA2
  | leitendA1
  deriving DecidableEq, Repr

/-- § 40b Abs 2 GehG: die Beträge in Cent. -/
def luftfahrtBetrag : Luftfahrttechnik → Nat
  | .assistenzOhneBerufsausbildung => 1580
  | .assistenzMitBerufsausbildung => 3040
  | .wartMitGrundbefaehigung => 25710
  | .wartErsterKlasse => 43620
  | .pruefUndWerkmeister => 60240
  | .leitendA2 => 56470
  | .leitendA1 => 47550

example : [Luftfahrttechnik.assistenzOhneBerufsausbildung, .assistenzMitBerufsausbildung, .wartMitGrundbefaehigung, .wartErsterKlasse, .pruefUndWerkmeister, .leitendA2, .leitendA1].map luftfahrtBetrag =
    [1580, 3040, 25710, 43620, 60240, 56470, 47550] := by decide

/-- § 78 Satz 1 mit § 40b Abs 1, 2 und 5 GehG: Vergütung im militärluftfahrttechnischen Dienst; `berechtigtUndAusgeuebt`: Berechtigung nach der Militärluftfahrt-Personalverordnung und tatsächliche Ausübung; Teilzeit im
    Verhältnis `teil` zu `gesamt`.
    @key p78/t1/satz1 -/
def luftfahrtVerguetung (l : Luftfahrttechnik) (berechtigtUndAusgeuebt : Bool) (teil gesamt : Nat) : Option Nat :=
  if berechtigtUndAusgeuebt then some (GehG.Bezuege.teilbezug (luftfahrtBetrag l) teil gesamt) else none

example : luftfahrtVerguetung .assistenzOhneBerufsausbildung true 40 40 = some 1580 ∧ luftfahrtVerguetung .assistenzMitBerufsausbildung true 40 40 = some 3040 ∧
    luftfahrtVerguetung .wartMitGrundbefaehigung true 20 40 = some 12855 ∧ luftfahrtVerguetung .wartErsterKlasse true 40 40 = some 43620 ∧
    luftfahrtVerguetung .pruefUndWerkmeister true 40 40 = some 60240 ∧ luftfahrtVerguetung .leitendA2 true 40 40 = some 56470 ∧
    luftfahrtVerguetung .leitendA1 true 40 40 = some 47550 ∧ luftfahrtVerguetung .leitendA1 false 40 40 = none := by decide

/-- § 78 Satz 1 mit § 40c Abs 1 und 4 GehG: Vergütung für ärztliche Aufgaben in einer öffentlichen Krankenanstalt; `kaAzgVoll`: eine Vereinbarung nach dem Krankenanstalten-Arbeitszeitgesetz, die die Grenzen voll ausschöpft.
    @key p78/t1/satz1 -/
def aerztlicheVerguetung (mitwirkung kaAzgVoll : Bool) (teil gesamt : Nat) : Option Nat :=
  if mitwirkung then some (GehG.Bezuege.teilbezug (if kaAzgVoll then 76130 else 55770) teil gesamt) else none

example : aerztlicheVerguetung true false 40 40 = some 55770 ∧ aerztlicheVerguetung true true 40 40 = some 76130 ∧ aerztlicheVerguetung true false 20 40 = some 27885 ∧
    aerztlicheVerguetung false false 40 40 = none := by decide

/-! ## Pensionskassenvorsorge (§ 78a) -/

/-- Die Bediensteten des § 78a Abs 1. -/
inductive Bediensteter where
  /-- Z 1: Schemata v und h. -/
  | vh
  /-- Z 2: Beamte nach § 136b Abs 4 BDG. -/
  | beamte136b
  /-- Z 3: Sondervertrag. -/
  | sondervertrag
  /-- Z 4: Professoren nach §§ 49f bis 49k. -/
  | professor
  /-- Z 5: Assistenten nach §§ 49l bis 49r. -/
  | assistent
  /-- Z 6: Staff Scientists nach §§ 49s bis 49v. -/
  | staffScientist
  /-- Z 7: wissenschaftliche (künstlerische) Mitarbeiter nach § 6 AbgeltungsG. -/
  | mitarbeiterAbgeltungsG
  /-- Anderer Vertragsbediensteter (Z 8). -/
  | sonstigerVertragsbediensteter
  /-- Niemand der Z 1 bis 8. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 78a Abs 1: Hat der Bund eine Pensionskassenzusage zu erteilen? Z 1 bis 7 ohne Rücksicht auf das Geburtsjahr; andere Vertragsbedienstete, wenn sie nach dem 31. Dezember 1954 geboren sind; sonst sagt die Bestimmung nichts.
    @key p78a/abs1/satz1 @key p78a/abs1/z1 @key p78a/abs1/z2 @key p78a/abs1/z3 @key p78a/abs1/z4 @key p78a/abs1/z5 @key p78a/abs1/z6 @key p78a/abs1/z7 @key p78a/abs1/z8 @key p78a/abs1/s1/satz1 @key p78a/abs1/s1/satz3 -/
def pensionskassenzusage (b : Bediensteter) (geboren : Datum) : Wertung :=
  match b with
  | .nichtGenannt => .offen
  | .sonstigerVertragsbediensteter => if le ⟨1955, 1, 1⟩ geboren then .ja else .offen
  | _ => .ja

/-- Befund: Für die Auffangziffer entscheidet das Geburtsdatum; wer in die Schemata v und h eingereiht ist, bekommt die Zusage unabhängig davon. -/
theorem vbg_pensionskasse_jahrgang :
    pensionskassenzusage .sonstigerVertragsbediensteter ⟨1954, 12, 31⟩ = .offen ∧ pensionskassenzusage .sonstigerVertragsbediensteter ⟨1955, 1, 1⟩ = .ja ∧
    pensionskassenzusage .vh ⟨1950, 1, 1⟩ = .ja := by decide

example : pensionskassenzusage .beamte136b ⟨1950, 1, 1⟩ = .ja ∧ pensionskassenzusage .sondervertrag ⟨1950, 1, 1⟩ = .ja ∧ pensionskassenzusage .professor ⟨1950, 1, 1⟩ = .ja ∧
    pensionskassenzusage .assistent ⟨1950, 1, 1⟩ = .ja ∧ pensionskassenzusage .staffScientist ⟨1950, 1, 1⟩ = .ja ∧
    pensionskassenzusage .mitarbeiterAbgeltungsG ⟨1950, 1, 1⟩ = .ja ∧ pensionskassenzusage .nichtGenannt ⟨1990, 1, 1⟩ = .offen := by decide

/-- § 78a Abs 5: Sind die Abs 1 bis 3 auf Landesvertragslehrpersonen nach dem LVG 1966 oder dem LLVG anzuwenden? Wenn nach dem 31. Dezember 1954 geboren; die Maßgaben der Z 1 bis 4 (Organe, Kollektivvertrag) sind Länderrecht.
    @key p78a/abs5/satz1 -/
def landeslehrpersonMitZusage (landesvertragslehrpersonNachLvgOderLlvg : Bool) (geboren : Datum) : Wertung :=
  if landesvertragslehrpersonNachLvgOderLlvg && le ⟨1955, 1, 1⟩ geboren then .ja else .offen

example : landeslehrpersonMitZusage true ⟨1955, 1, 1⟩ = .ja ∧ landeslehrpersonMitZusage true ⟨1954, 12, 31⟩ = .offen ∧ landeslehrpersonMitZusage false ⟨1990, 1, 1⟩ = .offen := by decide

/-- § 78a Abs 6 Z 4: Wird die Kündigung eines Pensionskassenvertrags des Landes wirksam? Erst wenn die nach Z 2 erlassene Verordnung außer Kraft getreten ist.
    @key p78a/abs6/z4 -/
def landeskuendigungWirksam (verordnungAusserKraft : Bool) : Wertung := if verordnungAusserKraft then .offen else .nein

example : landeskuendigungWirksam false = .nein ∧ landeskuendigungWirksam true = .offen := by decide

/-- Der Anlass des Landes, die Verordnung aufzuheben (§ 78a Abs 6 Z 5). -/
inductive Aufhebungsgrund where
  /-- lit a: Änderung des Bundeskollektivvertrags, die nicht ohnehin binden würde. -/
  | kvAenderung
  /-- lit a: Änderung, die auch ohne Verordnung verbindlich wäre. -/
  | kvAenderungOhnehinVerbindlich
  /-- lit b: Änderung des Pensionskassenvertrags mit Wirkung für das Land. -/
  | vertragsAenderung
  /-- lit c: Fortführung wegen Vertragsverletzung unzumutbar. -/
  | unzumutbar
  deriving DecidableEq, Repr

/-- § 78a Abs 6 Z 5 samt Schlussteil: Kann das Land die Verordnung aufheben? In den Fällen lit a und b nur, wenn es die Absicht binnen drei Monaten ab Wirksamwerden der Änderung der Gewerkschaft und der Bundespensionskasse schriftlich mitgeteilt hat.
    @key p78a/abs6/z5/satz1 @key p78a/abs6/z5/lita @key p78a/abs6/z5/litb @key p78a/abs6/z5/litc @key p78a/abs6/z5/s1 -/
def verordnungAufhebbar (g : Aufhebungsgrund) (aenderungWirksam : Datum) (mitteilung : Option Datum) : Bool :=
  let rechtzeitig := match mitteilung with
    | some m => le m (plusMonate aenderungWirksam 3)
    | none => false
  match g with
  | .kvAenderung | .vertragsAenderung => rechtzeitig
  | .kvAenderungOhnehinVerbindlich => false
  | .unzumutbar => true

example : verordnungAufhebbar .kvAenderung ⟨2027, 1, 10⟩ (some ⟨2027, 4, 10⟩) = true ∧ verordnungAufhebbar .kvAenderung ⟨2027, 1, 10⟩ (some ⟨2027, 4, 11⟩) = false ∧
    verordnungAufhebbar .vertragsAenderung ⟨2027, 1, 10⟩ none = false ∧ verordnungAufhebbar .kvAenderungOhnehinVerbindlich ⟨2027, 1, 10⟩ (some ⟨2027, 2, 1⟩) = false ∧
    verordnungAufhebbar .unzumutbar ⟨2027, 1, 10⟩ none = true := by decide

end AustrianLawLean.VBG.VerwaltungBezuege
