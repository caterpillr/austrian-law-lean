import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Alte Verkehrszeichen, alte Bewilligungen und Inkrafttreten der StVO (§§ 102 bis 106 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 102 (`NOR12146705`) in Kraft ab 1. Jänner 1961, § 103 (`NOR40280101`) in Kraft ab 30. Juli 2026, § 104 (`NOR40276997`) in Kraft ab 1. Mai 2026, § 105 (`NOR40276982`) in Kraft ab 24. April 2026, § 106 (`NOR40077272`) in Kraft ab 9. Mai 2006.

* **Alte Verkehrszeichen** waren nach fünf von sieben Regeln bis zu einem festen Tag zu ersetzen. Die letzte Frist endete am 31. Dezember 2024.
* **Zeichen, die nach der alten Fassung richtig angebracht waren,** aber der Novelle vom Oktober 2022 nicht entsprechen, bleiben gültig, bis sie neu angebracht werden.
* **Alte Bewilligungen** von vor 1961 gelten weiter, wenn sie der StVO nicht widersprechen.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach §§ 102 bis 104 StVO.

* **VwGH 98/02/0266** (Dokumentnummer `JWR_1998020266_20001103X01`): § 103 Abs 2c nennt für die 20. Novelle kein Datum, nur „xx. xxxxxxxx 1998“. »Auf Grund der fehlerhaften Kundmachung« gilt sie nach Art 49 B-VG ab 22. Juli 1998.

## Befunde

* **Gilt ein altes Verkehrszeichen noch?** (`stvo_altes_zeichen`): Bis zum Ende der Frist ja, soweit das Gesetz es sagt. Danach sagt § 104 nichts mehr dazu; das Modell gibt `offen`.
* **Ohne Frist** (`stvo_ersatzfristen`): Für Zeichen, die nur wegen der Novellen 2015 und 2022 nicht mehr richtig angebracht sind, gibt es kein Enddatum.
* **Lücke im Text:** § 104 Abs 14 nennt die Novelle mit „BGBl. I Nr. /2022“, ohne Nummer. Nach § 103 Abs 25 ist die Novelle gemeint, die seit 1. Oktober 2022 gilt.
* **Alte Bewilligung** (`stvo_alte_bewilligung`): Widerspricht sie der StVO, ist sie erloschen. Der Bescheid der Behörde stellt das nur fest.

## Auslegung

* **Stichtag der alten Zeichen:** Gemeint sind Zeichen, die nach der früheren Fassung richtig waren. Der letzte Tag der Frist zählt mit.

## Zeitlicher Bereich

* Das Modell rechnet mit dem Tag, an dem das Zeichen gelten soll. Eine untere Grenze prüft es nicht: Bevor die Änderung in Kraft war, galt das Zeichen schon als richtiges.

## Nicht modelliert

* @nicht-modelliert p102: Straßenverwaltungsgesetze, Eisenbahnrecht und Arbeitsrecht bleiben unberührt; Abgrenzung ohne Rechnung.
* @nicht-modelliert p102a: Verweise auf andere Bundesgesetze meinen deren jeweils geltende Fassung; Regel für das Lesen des Gesetzes ohne Rechnung.
* @nicht-modelliert p103/abs1/satz2, p103/abs2, p103/abs2a, p103/abs2b, p103/abs2c/satz2, p103/abs2c/satz3, p103/abs2e, p103/abs2f: Inkrafttreten alter Fassungen.
* @nicht-modelliert p103/abs3, p103/abs4, p103/abs6, p103/abs7, p103/abs8, p103/abs9, p103/abs10, p103/abs11, p103/abs12: Inkrafttreten alter Fassungen; Straßenpolizeigesetz 1946.
* @nicht-modelliert p103/abs13, p103/abs14, p103/abs15, p103/abs16, p103/abs17, p103/abs18, p103/abs19, p103/abs20, p103/abs21, p103/abs22, p103/abs23, p103/abs24: Inkrafttreten alter Fassungen.
* @nicht-modelliert p103/abs25, p103/abs26, p103/abs27, p103/abs28, p103/abs29, p103/abs30/satz1: Inkrafttreten der heutigen Fassungen; jedes Modul nennt es bei seiner Bestimmung.
* @nicht-modelliert p103/abs30/satz2: Ende des § 100 Abs 5c; siehe `StVO.Strafverfahren`.
* @nicht-modelliert p104/abs1, p104/abs3, p104/abs5, p104/abs6, p104/abs7/satz3: Fristen, die spätestens am 31. Dezember 2000 geendet haben.
* @nicht-modelliert p104/abs4, p104/abs8, p104/abs15: Verordnungen des Ministers und was bis dahin gilt.
* @nicht-modelliert p104/abs11/satz2: alte Verordnungen des Ministers für Autobahnen bleiben in Kraft.
* @nicht-modelliert p105: Welches Ministerium und welche Landesregierung das Gesetz vollziehen; siehe `StVO.Zustaendigkeit`.
* @nicht-modelliert p106: Hinweis auf die umgesetzte Tunnel-Richtlinie 2004/54/EG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 102 bis 106 StVO, VwGH 98/02/0266 | `stvo_geltungsbeginn`, `stvo_ersatzfristen`, `stvo_altes_zeichen`, `stvo_alte_bewilligung`

namespace AustrianLawLean.StVO.Uebergangsrecht

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Ab wann gelten die StVO selbst (`false`) und ihre 20. Novelle (`true`)? Das zweite Datum folgt aus VwGH 98/02/0266, nicht aus dem Text.
    * @key p103/abs1/satz1
    * @key p103/abs2c/satz1 -/
def geltungsbeginn (novelle20 : Bool) : Datum := if novelle20 then ⟨1998, 7, 22⟩ else ⟨1961, 1, 1⟩

/-- Befund: Am 22. Juni 1998 galt die 20. Novelle noch nicht (der Fall des VwGH), einen Monat später schon. -/
theorem stvo_geltungsbeginn :
    (geltungsbeginn true).le ⟨1998, 6, 22⟩ = false ∧ (geltungsbeginn true).le ⟨1998, 7, 21⟩ = false ∧ (geltungsbeginn true).le ⟨1998, 7, 22⟩ = true ∧ (geltungsbeginn false).le ⟨1960, 12, 31⟩ = false ∧ (geltungsbeginn false).le ⟨1961, 1, 1⟩ = true := by
  decide

/-- Die Änderung der StVO, der das alte Zeichen nicht mehr entspricht. -/
inductive Aenderung where
  /-- 19. Novelle 1994: Zeichen und Bodenmarkierungen (Abs 7). -/
  | novelle19
  /-- 20. Novelle 1998 (Abs 9). -/
  | novelle20
  /-- BGBl I 50/2002 (Abs 10). -/
  | bgbl2002
  /-- BGBl I 52/2005 (Abs 11). -/
  | bgbl2005
  /-- BGBl I 123/2015: nur die Art der Anbringung (Abs 12). -/
  | bgbl2015
  /-- BGBl I 18/2019: nur Bodenmarkierungen (Abs 13). -/
  | bgbl2019
  /-- Novelle, die seit 1. Oktober 2022 gilt: nur die Art der Anbringung (Abs 14). -/
  | bgbl2022
  deriving DecidableEq, Repr

/-- § 104 Abs 7 und 9 bis 14: Bis wann muss das Zeichen spätestens ersetzt sein? `none`: erst, wenn es ohnehin neu angebracht wird.
    * @key p104/abs7/satz1
    * @key p104/abs9/satz1
    * @key p104/abs10/satz1
    * @key p104/abs11/satz1
    * @key p104/abs12
    * @key p104/abs13
    * @key p104/abs14/satz1 -/
def ersatzfrist : Aenderung → Option Datum
  | .novelle19 | .novelle20 => some ⟨2003, 12, 31⟩
  | .bgbl2002 => some ⟨2005, 12, 31⟩
  | .bgbl2005 => some ⟨2015, 12, 31⟩
  | .bgbl2019 => some ⟨2024, 12, 31⟩
  | .bgbl2015 | .bgbl2022 => none

/-- Befund: Alle festen Fristen sind abgelaufen, die letzte mit Ende 2024. Nur zwei Änderungen haben keine. -/
theorem stvo_ersatzfristen :
    ersatzfrist .novelle19 = some ⟨2003, 12, 31⟩ ∧ ersatzfrist .novelle20 = some ⟨2003, 12, 31⟩ ∧ ersatzfrist .bgbl2002 = some ⟨2005, 12, 31⟩ ∧ ersatzfrist .bgbl2005 = some ⟨2015, 12, 31⟩ ∧ ersatzfrist .bgbl2019 = some ⟨2024, 12, 31⟩ ∧ ersatzfrist .bgbl2015 = none ∧ ersatzfrist .bgbl2022 = none := by
  decide

/-- Sagt § 104 ausdrücklich, dass alte Zeichen bis dahin zu beachten sind? -/
def Aenderung.ausdruecklichZuBeachten : Aenderung → Bool
  | .novelle19 | .novelle20 | .bgbl2002 | .bgbl2022 => true
  | .bgbl2005 | .bgbl2015 | .bgbl2019 => false

/-- § 104 Abs 7, 9, 10 und 14, je Satz 2: Muss man das alte, noch nicht ersetzte Zeichen beachten? `offen`: § 104 sagt es für diese Änderung nicht oder nicht mehr.
    * @key p104/abs7/satz2
    * @key p104/abs9/satz2
    * @key p104/abs10/satz2
    * @key p104/abs14/satz2 -/
def altesZeichenGilt (a : Aenderung) (tag : Datum) : Wertung :=
  if !a.ausdruecklichZuBeachten then offen else
    match ersatzfrist a with
    | none => ja
    | some ende => if tag.le ende then ja else offen

/-- Befund: Ein vor Oktober 2022 richtig angebrachtes Zeichen gilt auch heute. Nach Ablauf einer festen Frist gibt § 104 keine Antwort mehr. -/
theorem stvo_altes_zeichen :
    altesZeichenGilt .bgbl2022 ⟨2026, 12, 26⟩ = ja ∧ altesZeichenGilt .novelle19 ⟨2003, 12, 31⟩ = ja ∧ altesZeichenGilt .novelle19 ⟨2004, 1, 1⟩ = offen ∧ altesZeichenGilt .novelle20 ⟨2003, 12, 31⟩ = ja ∧ altesZeichenGilt .bgbl2002 ⟨2005, 12, 31⟩ = ja ∧ altesZeichenGilt .bgbl2002 ⟨2006, 1, 1⟩ = offen ∧
    altesZeichenGilt .bgbl2005 ⟨2010, 1, 1⟩ = offen ∧ altesZeichenGilt .bgbl2015 ⟨2026, 12, 26⟩ = offen ∧ altesZeichenGilt .bgbl2019 ⟨2020, 1, 1⟩ = offen := by
  decide

/-- § 104 Abs 2: Gilt eine rechtskräftige Bewilligung aus der Zeit vor 1961 weiter?
    * @key p104/abs2/satz1
    * @key p104/abs2/satz2 -/
def alteBewilligungGilt (rechtskraeftig : Bool) (widersprichtDerStVO : Wertung) : Wertung := und (ofBool rechtskraeftig) (nicht widersprichtDerStVO)

/-- Befund: Ohne Widerspruch gilt sie weiter, sonst ist sie erloschen. -/
theorem stvo_alte_bewilligung : alteBewilligungGilt true nein = ja ∧ alteBewilligungGilt true ja = nein ∧ alteBewilligungGilt true offen = offen ∧ alteBewilligungGilt false nein = nein := by
  decide

end AustrianLawLean.StVO.Uebergangsrecht
