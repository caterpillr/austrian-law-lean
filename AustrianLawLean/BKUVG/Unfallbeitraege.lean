import AustrianLawLean.BKUVG.BeitraegeKrankenversicherung

/-!
# Beamten-Kranken- und Unfallversicherung: Beiträge der Unfallversicherung, Mittelverwendung und Unterstützungsfonds (§§ 25 bis 30 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 25 (`NOR40211581`), § 26 (`NOR40243378`), § 26a (`NOR40264446`), § 26b (`NOR12095494`), § 26c (`NOR40125163`), § 26d (`NOR40211631`),
§ 26e (`NOR40211632`), § 27 (`NOR40144718`), § 27a (`NOR40211584`), § 27b (`NOR40027196`), § 27c (`NOR40211633`), § 28 (`NOR40211585`),
§ 29 (`NOR40211586`), § 30 (`NOR12095500`).
Jahresbeitrag nach § 26a Abs 2 für 2027: 30,22 Euro (Kundmachung BGBl. II Nr. 386/2026 § 7 Z 2); 2026: 29,25 Euro (Anmerkung des RIS).

Zitate:
* **§ 25 Abs 2:** „sowie für Personen, die das 60. Lebensjahr vollendet haben und nach § 1 Abs. 1 Z 25 bis 28, 31 bis 33, 34 lit. a und b sowie 35 und 37 pflichtversichert sind, der Beitrag zur Unfallversicherung aus Mitteln der Unfallversicherung zu zahlen.“
* **§ 26 Abs 2:** „Sonderzahlungen sind bei der Bemessung der Beiträge außer Betracht zu lassen.“
* **§ 26a Abs 1 Satz 1:** „höchstens mit 0,5%. dieser Grundlage, durch die Satzung der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau festzusetzen ist.“
* **§ 26b:** „daß die Beiträge gemäß § 26a Abs. 2 bei der Versicherungsanstalt bis zum 31. März eines jeden Jahres einzuzahlen sind.“
* **§ 29 Abs 1 Z 1:** „bis zu 25 v. H. des im Rechnungsabschluß nachgewiesenen Gebarungsüberschusses, höchstens jedoch 1 v. H. der Erträge an Beiträgen in der Krankenversicherung oder“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Wortlautfragen (nicht entschieden):**
* § 26a Abs 1 Satz 1 schreibt „0,5%. dieser Grundlage“; gemeint ist wohl der Höchstsatz von 0,5 % (Schreibfehler im Text).
* § 26 Abs 5 erklärt für Z 25 bis 37 § 19 Abs 6 und § 21 anwendbar, § 26 Abs 2 lässt Sonderzahlungen außer Betracht. Das Modell liest Abs 5 als Ausnahme: Für diese Gruppen zählen Sonderzahlungen nach § 21.

## Befunde

* **Der Beitrag zur Unfallversicherung trifft den Dienstgeber; bei Lehrlingen und bestimmten Beschäftigten ab 60 zahlt ihn die Unfallversicherung selbst (`bkuvg_uv_traeger`).**
* **Für Funktionäre und Ehrenamtliche gibt es einen Jahresbeitrag, 2027 30,22 Euro (`bkuvg_jahresbeitrag_2027`).**

## Annahmen

* Der Hundertsatz nach § 26a Abs 1 ist Parameter (Satzung der Versicherungsanstalt); die Satzung 2027 wurde nicht abgerufen. Höchstens 0,5 %.
* ‚Vollendung des 60. Lebensjahres‘: ab dem 60. Geburtstag.
* Beträge in Cent, Rundung auf Cent kaufmännisch.

## Nicht modelliert

* Die Informationspflichten und die Verwendung der Mittel jenseits der Zwecke (§§ 27, 27a).
* Die Richtlinien des Verwaltungsrats für Unterstützungen (§ 28 Abs 2).
* § 109 und § 110 ASVG, auf die § 30 verweist: der Verweis ist vermerkt, ihr Inhalt nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 30 B-KUVG (Beiträge der Unfallversicherung, Jahresbeitrag, Mittelverwendung, Unterstützungsfonds) | `bkuvg_uv_traeger`, `bkuvg_jahresbeitrag_2027`, `bkuvg_uv_satz_deckel`, `bkuvg_unterstuetzungsfonds`

namespace AustrianLawLean.BKUVG.Unfallbeitraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BKUVG.Pflichtversicherung
open AustrianLawLean.BKUVG.BeitraegeKrankenversicherung

/-- Die Gruppen, für die § 26 Abs 1 Z 4, § 26 Abs 5 und § 26d gelten (Z 25 bis 28, 31 bis 33, 34 lit a und b, 35, 37). -/
def betriebsKreis : List Nr := [.z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z34ab, .z 35, .z 37]

/-- Wer den Beitrag zur Unfallversicherung trägt. -/
inductive UvTraeger where
  /-- Der Dienstgeber. -/
  | dienstgeber
  /-- Aus Mitteln der Unfallversicherung. -/
  | unfallversicherung
  deriving DecidableEq, Repr

/-- § 25 Abs 1 und 2: Lehrlinge für das ganze Lehrverhältnis und Personen ab 60 der Betriebsgruppen zahlt die Unfallversicherung selbst.
    @key p25/abs1 @key p25/abs2 -/
def uvBeitragTraeger (nr : Nr) (geburt tag : Datum) : UvTraeger :=
  if nr == .z 38 || (betriebsKreis.contains nr && (geburt.plusJahre 60).le tag) then .unfallversicherung else .dienstgeber

/-- Woraus die UV-Beitragsgrundlage besteht (§ 26 Abs 1). -/
inductive UvGrundlagenart where
  /-- Gehalt und Zulagen (Z 1). -/
  | bezug
  /-- Dienstbezüge nach dem Bundestheaterpensionsgesetz (Z 2). -/
  | theaterbezuege
  /-- Monatsanteil der Entschädigung (Z 3). -/
  | entschaedigung
  /-- Entgelt nach § 49 ASVG (Z 4). -/
  | entgelt49
  /-- Ausbildungsbeitrag (Z 5). -/
  | ausbildungsbeitrag
  /-- Beitrag nach § 3a Abs 5 Lehrbeauftragtengesetz (Z 6). -/
  | lehrbeauftragtenbeitrag
  /-- § 26 Abs 1 nennt die Gruppe nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 26 Abs 1. Z 3 nennt von § 1 Abs 1 Z 10 nur lit a; für Gemeindevertreter und Ortsvorsteher (lit b, `gemeindevertretung`) gilt der Jahresbeitrag nach § 26a Abs 2. Für Lehrlinge und freie Dienstnehmer gilt § 26e.
    @key p26/abs1/satz1 @key p26/abs1/z1 @key p26/abs1/z2 @key p26/abs1/z3 @key p26/abs1/z4 @key p26/abs1/z5 @key p26/abs1/z6 -/
def uvGrundlagenart (nr : Nr) (gemeindevertretung : Bool) : UvGrundlagenart :=
  if ([.z 1, .z 2, .z 4, .z 5, .z14a] : List Nr).contains nr then .bezug
  else if nr == .z 3 then .theaterbezuege
  else if nr == .z 10 && gemeindevertretung then .nichtGeregelt
  else if ([.z 8, .z 9, .z 10, .z 11, .z 16] : List Nr).contains nr then .entschaedigung
  else if (betriebsKreis ++ ([.z 17, .z 21, .z 22, .z 39] : List Nr)).contains nr then .entgelt49
  else if nr == .z 19 then .ausbildungsbeitrag
  else if nr == .z 23 then .lehrbeauftragtenbeitrag
  else .nichtGeregelt

/-- § 26 Abs 1 Z 1 lit a bis e: Zählt der Bestandteil zur UV-Grundlage? Die Haushaltszulage und Nebentätigkeitsvergütungen zählen nicht.
    @key p26/abs1/z1/lita @key p26/abs1/z1/litb @key p26/abs1/z1/litc @key p26/abs1/z1/litd @key p26/abs1/z1/lite -/
def zaehltUv : Bestandteil → Bool
  | .gehalt | .ruhegenussfaehigeZulage | .anspruchsbegruendendeZulage | .teuerungszulage | .zuwendungEinrichtung => true
  | .haushaltsUndKinderzulage | .anspruchsbegruendendeNebengebuehr | .nebentaetigkeit | .sonstiges => false

/-- § 26 Abs 2 und 5: Zählen Sonderzahlungen? Für die Betriebsgruppen gelten § 19 Abs 6 und § 21.
    @key p26/abs2 @key p26/abs5 -/
def sonderzahlungenUv (nr : Nr) : Bool := betriebsKreis.contains nr

/-- § 26 Abs 4: Fortbildung während Karenz: letzte Grundlage vor der Karenzierung, mit der Änderung des Referenzbetrags (Zehntelprozent).
    @key p26/abs4 
    @nicht-modelliert p26/abs3: nach § 4 Einbezogene: Abs 1 Z 1 und Abs 2 gelten; keine Rechnung -/
def grundlageKarenzUv (letzte zehntelProzent : Nat) : Nat := grundlageKarenz letzte zehntelProzent

/-- § 26a Abs 1: Der von der Satzung festgesetzte Hundertsatz (Hunderttausendstel) darf höchstens 500 sein und nicht höher als notwendig.
    @key p26a/abs1/satz1 @key p26a/abs1/satz2 -/
def satzungssatzZulaessig (satz : Nat) (notwendig : Wertung) : Wertung := und (ofBool (decide (satz ≤ 500))) notwendig

/-- § 26a Abs 1: Beitrag nach dem Satzungssatz (kaufmännisch gerundet); `none` über dem Höchstsatz. -/
def uvBeitrag (satz grundlage : Nat) : Option Nat := if 500 < satz then none else some ((2 * satz * grundlage + 100000) / 200000)

/-- Die Gruppen mit festem Jahresbeitrag (§ 26a Abs 2): wer ihn trägt. -/
inductive JahresbeitragSchuldner where
  /-- Die Versicherungsanstalt (Versicherungsvertreter, Z 6). -/
  | bvaeb
  /-- Die Gemeinde (Z 10 lit b). -/
  | gemeinde
  /-- Die Dienststelle für Bewährungshilfe oder Vereinigung (Z 13). -/
  | bewaehrungshilfe
  /-- Der Bund (Z 15). -/
  | bund
  /-- Kein Jahresbeitrag nach Abs 2. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 26a Abs 2: `gemeindevertretung`: nach Z 10 lit b versichert (Gemeinderat, Ortsvorsteher).
    @key p26a/abs2/satz1 @key p26a/abs2/z1 @key p26a/abs2/z2 @key p26a/abs2/z3 @key p26a/abs2/z4 @key p26a/abs2/z5 @key p26a/abs2/s1 -/
def jahresbeitragSchuldner (nr : Nr) (gemeindevertretung : Bool) : JahresbeitragSchuldner :=
  if nr == .z 6 then .bvaeb else if nr == .z 10 && gemeindevertretung then .gemeinde else if nr == .z 13 then .bewaehrungshilfe
  else if nr == .z 15 then .bund else .keiner

/-- § 26a Abs 2 und 3: Jahresbeitrag in Cent nach dem Jahr. Der Betrag 2027 stammt aus BGBl. II Nr. 386/2026.
    @key p26a/abs3/satz1 @key p26a/abs3/satz2 @key p26a/abs3/satz3 @nicht-modelliert p26a/abs3/satz4: Anmerkung des RIS mit den Jahresbeträgen bis 2026, keine Regel -/
def jahresbeitrag : Nat → Option Nat
  | 2025 => some 2925
  | 2026 => some 2925
  | 2027 => some 3022
  | _ => none

/-- § 26b: Einzahlung wie nach § 23; die Jahresbeiträge bis 31. März jedes Jahres.
    @key p26b/t1 -/
def jahresbeitragFaellig (jahr : Nat) : Datum := ⟨jahr, 3, 31⟩

/-- § 26c: Während des Präsenz- oder Ausbildungsdienstes ruht die Beitragspflicht des Dienstgebers, nicht bei Teilversicherten.
    @key p26c/t1/satz1 @key p26c/t1/satz2 -/
def uvBeitragRuhtPraesenz (praesenzdienst teilversichertLitE : Bool) : Bool := praesenzdienst && !teilversichertLitE

/-- § 26d Abs 1: Die Beiträge der Betriebsgruppen bemessen sich nach der Summe der Entgelte samt Sonderzahlungen.
    @key p26d/abs1/satz1 @key p26d/abs1/satz2 -/
def umlagebasis (entgelte sonderzahlungen : Nat) : Nat := entgelte + sonderzahlungen

/-- § 26d Abs 2: Rücklage zwischen 5 % und 25 % der Aufwendungen.
    @key p26d/abs2 -/
def ruecklageImRahmen (ruecklage aufwendungen : Nat) : Bool := decide (5 * aufwendungen ≤ 100 * ruecklage) && decide (100 * ruecklage ≤ 25 * aufwendungen)

/-- § 26d Abs 3: Monatliche Vorschüsse, fällig mit dem Ersten, abzurechnen mit Jahresende.
    @key p26d/abs3/satz1 @key p26d/abs3/satz2 @key p26d/abs3/satz3 -/
def vorschussFaellig (jahr monat : Nat) : Datum := ⟨jahr, monat, 1⟩

/-- § 26e: Lehrlinge und freie Dienstnehmer folgen den Bestimmungen der entsprechenden Dienstnehmer.
    @key p26e/t1 -/
def uvWieDienstnehmer (nr : Nr) : Bool := nr == .z 38 || nr == .abs6

/-! ## Mittel und Fonds (§§ 27 bis 30) -/

/-- § 27 Abs 1: Mittel nur für gesetzlich vorgeschriebene oder zulässige Zwecke; dazu Aufklärung, Information und Mitgliedschaften.
    @key p27/abs1/satz1 @key p27/abs1/satz2
    @nicht-modelliert p27/abs1/satz3: jährliche Information über Sachleistungskosten
    @nicht-modelliert p27/abs1/satz4: Hinweis auf ELGA-Rechte
    @nicht-modelliert p27/abs2/satz1: Beteiligung an Vereinen, Fonds und Gesellschaften
    @nicht-modelliert p27/abs2/satz2: Beteiligung Dritter
    @nicht-modelliert p27a/t1: Informationspflicht
    @nicht-modelliert p27b/t1: Vergütung für Mitwirkung an Aufgaben der Arbeiterkammern -/
def verwendungZulaessig (vorgeschrieben zulaessig : Bool) : Bool := vorgeschrieben || zulaessig

/-- § 27c: Für Dienstgeber der Z 25 bis 37 (auch ihrer Lehrlinge) ist § 53b ASVG (Zuschüsse) anzuwenden.
    @key p27c/t1 -/
def zuschussAsvg (nr : Nr) (lehreUnterDiesen : Bool) : Bool :=
  (betriebsKreis ++ ([.z 29, .z 30, .z34c, .z 36] : List Nr)).contains nr || (nr == .z 38 && lehreUnterDiesen)

/-- § 28: Der Unterstützungsfonds kann angelegt werden; Mittel in besonders berücksichtigungswürdigen Fällen.
    @key p28/abs1 @key p28/abs2 -/
def unterstuetzbar (fondsAngelegt : Bool) (beruecksichtigungswuerdig : Wertung) : Wertung := und (ofBool fondsAngelegt) beruecksichtigungswuerdig

/-- § 29 Abs 1 Z 1 und 2: Höchstzuweisung in der Krankenversicherung (abwechselnde Wege): 25 % des Überschusses, höchstens 1 % der Beitragserträge, oder 3 ‰ der Beitragserträge.
    @key p29/abs1/satz1 @key p29/abs1/z1 @key p29/abs1/z2 @key p29/abs1/s1 -/
def hoechstzuweisungKv (wegZ1 : Bool) (ueberschuss ertraege : Nat) : Nat :=
  if wegZ1 then min (ueberschuss * 25 / 100) (ertraege / 100) else ertraege * 3 / 1000

/-- § 29 Abs 2: Überweisungen nach Z 1 nur so weit, dass der Fonds am Jahresende 5 ‰ der Erträge nicht übersteigt.
    @key p29/abs2 -/
def zuweisungZ1Begrenzt (fonds zuweisung ertraege : Nat) : Nat := min zuweisung (ertraege * 5 / 1000 - fonds)

/-- § 29 Abs 3: Unfallversicherung: Zuschlag bis 2 % der Beiträge; der Fonds höchstens 5 % der Erträge.
    @key p29/abs3/satz1 @key p29/abs3/satz2 -/
def uvZuschlagMaximum (beitraege : Nat) : Nat := beitraege * 2 / 100

/-- § 29 Abs 3 Satz 2. -/
def uvFondsImRahmen (fonds ertraege : Nat) : Bool := decide (100 * fonds ≤ 5 * ertraege)

/-- § 29 Abs 4: Pensionsversicherung: bis 1,5 ‰ der Beiträge, nur soweit der Fonds 3,0 ‰ nicht übersteigt.
    @key p29/abs4/satz1 @key p29/abs4/satz2 -/
def pvZuweisung (fonds ertraege : Nat) : Nat := min (ertraege * 15 / 10000) (ertraege * 3 / 1000 - fonds)

/-! ## § 30
    @nicht-modelliert p30/t1: die Abgabenbefreiung richtet sich nach §§ 109 und 110 ASVG -/

/-! ## Beispiele -/

/-- Befund: Der Dienstgeber zahlt; bei Lehrlingen und bei Eisenbahnern ab dem 60. Geburtstag zahlt die Unfallversicherung; Beamte ab 60 zahlt weiter der Dienstgeber. -/
theorem bkuvg_uv_traeger :
    uvBeitragTraeger (.z 25) ⟨1967, 3, 15⟩ ⟨2027, 3, 14⟩ = .dienstgeber ∧
    uvBeitragTraeger (.z 25) ⟨1967, 3, 15⟩ ⟨2027, 3, 15⟩ = .unfallversicherung ∧
    uvBeitragTraeger (.z 38) ⟨2009, 3, 15⟩ ⟨2027, 3, 15⟩ = .unfallversicherung ∧
    uvBeitragTraeger (.z 1) ⟨1960, 3, 15⟩ ⟨2027, 3, 15⟩ = .dienstgeber := by decide +kernel

/-- Befund: Der Jahresbeitrag 2027 ist 30,22 Euro, fällig am 31. März. -/
theorem bkuvg_jahresbeitrag_2027 :
    jahresbeitrag 2027 = some 3022 ∧ jahresbeitrag 2026 = some 2925 ∧ jahresbeitrag 2028 = none ∧
    jahresbeitragSchuldner (.z 6) false = .bvaeb ∧ jahresbeitragSchuldner (.z 10) true = .gemeinde ∧
    jahresbeitragSchuldner (.z 10) false = .keiner ∧ jahresbeitragSchuldner (.z 13) false = .bewaehrungshilfe ∧
    jahresbeitragSchuldner (.z 15) false = .bund ∧ jahresbeitragSchuldner (.z 1) false = .keiner ∧
    jahresbeitragFaellig 2027 = ⟨2027, 3, 31⟩ := by decide

/-- Befund: Der Satzungssatz darf höchstens 0,5 % sein. -/
theorem bkuvg_uv_satz_deckel :
    satzungssatzZulaessig 500 ja = ja ∧ satzungssatzZulaessig 501 ja = nein ∧ satzungssatzZulaessig 400 offen = offen ∧
    uvBeitrag 500 400000 = some 2000 ∧ uvBeitrag 501 400000 = none ∧ uvBeitrag 470 300000 = some 1410 := by decide

/-- Beispiele zur Grundlage der Unfallversicherung. -/
theorem bkuvg_uv_grundlagen :
    uvGrundlagenart (.z 1) false = .bezug ∧ uvGrundlagenart (.z 3) false = .theaterbezuege ∧ uvGrundlagenart (.z 8) false = .entschaedigung ∧
    uvGrundlagenart (.z 17) false = .entgelt49 ∧ uvGrundlagenart (.z 25) false = .entgelt49 ∧ uvGrundlagenart (.z 19) false = .ausbildungsbeitrag ∧
    uvGrundlagenart (.z 23) false = .lehrbeauftragtenbeitrag ∧ uvGrundlagenart (.z 6) false = .nichtGeregelt ∧ uvGrundlagenart (.z 7) false = .nichtGeregelt ∧
    uvGrundlagenart (.z 10) true = .nichtGeregelt ∧ uvGrundlagenart (.z 10) false = .entschaedigung ∧ uvGrundlagenart (.z 8) true = .entschaedigung ∧
    zaehltUv .gehalt = true ∧ zaehltUv .haushaltsUndKinderzulage = false ∧ zaehltUv .nebentaetigkeit = false ∧
    sonderzahlungenUv (.z 25) = true ∧ sonderzahlungenUv (.z 1) = false ∧ grundlageKarenzUv 300000 34 = 310200 ∧ uvBeitragRuhtPraesenz true false = true ∧ uvBeitragRuhtPraesenz true true = false ∧
    umlagebasis 100 20 = 120 ∧ ruecklageImRahmen 5 100 = true ∧ ruecklageImRahmen 4 100 = false ∧ ruecklageImRahmen 25 100 = true ∧
    ruecklageImRahmen 26 100 = false ∧ vorschussFaellig 2027 4 = ⟨2027, 4, 1⟩ ∧ uvWieDienstnehmer (.z 38) = true ∧
    uvWieDienstnehmer .abs6 = true ∧ uvWieDienstnehmer (.z 1) = false := by decide

/-- Befund: Die Zuweisungen an den Unterstützungsfonds sind auf jedem Weg gedeckelt. -/
theorem bkuvg_unterstuetzungsfonds :
    hoechstzuweisungKv true 1000000 10000000 = 100000 ∧ hoechstzuweisungKv true 200000 10000000 = 50000 ∧
    hoechstzuweisungKv false 0 10000000 = 30000 ∧ zuweisungZ1Begrenzt 30000 40000 10000000 = 20000 ∧
    zuweisungZ1Begrenzt 60000 40000 10000000 = 0 ∧ uvZuschlagMaximum 100000 = 2000 ∧ uvFondsImRahmen 5000 100000 = true ∧
    uvFondsImRahmen 5001 100000 = false ∧ pvZuweisung 0 10000000 = 15000 ∧ pvZuweisung 20000 10000000 = 10000 ∧
    pvZuweisung 30000 10000000 = 0 ∧ verwendungZulaessig false true = true ∧ verwendungZulaessig false false = false ∧
    unterstuetzbar true ja = ja ∧ unterstuetzbar false ja = nein ∧ unterstuetzbar true offen = offen ∧ zuschussAsvg (.z 25) false = true ∧
    zuschussAsvg (.z 38) true = true ∧ zuschussAsvg (.z 38) false = false ∧ zuschussAsvg (.z 1) true = false := by decide

/-- Tabelle je Ziffer: Grundlage der Unfallversicherung und Zuschüsse. -/
theorem bkuvg_tabelle_unfall :
    musterNr.map (uvGrundlagenart · false) =
      [AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.bezug, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.bezug,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.theaterbezuege, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.bezug,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.bezug, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entschaedigung,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entschaedigung, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entschaedigung,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entschaedigung, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entschaedigung,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.ausbildungsbeitrag, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.lehrbeauftragtenbeitrag, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.bezug,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.entgelt49,
      AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt, AustrianLawLean.BKUVG.Unfallbeitraege.UvGrundlagenart.nichtGeregelt] ∧
    betriebsKreis =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34ab,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 35, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37] ∧
    musterNr.filter (zuschussAsvg · false) =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 29, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 30,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 35,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 36, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34ab, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34c] ∧
    musterNr.filter (zuschussAsvg · true) =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 29, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 30,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 35,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 36, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 38, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34ab,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34c] := by decide

/-- Rundung, Jahresbeitrag 2025 und die Rücklagengrenzen 5 % und 25 %. -/
theorem bkuvg_uv_grenzen :
    uvBeitrag 500 1000000000000 = some 5000000000 ∧ uvBeitrag 500 100 = some 1 ∧ jahresbeitrag 2025 = some 2925 ∧
    ruecklageImRahmen 499 10000 = false ∧ ruecklageImRahmen 500 10000 = true ∧ ruecklageImRahmen 2500 10000 = true ∧
    ruecklageImRahmen 2501 10000 = false := by decide

end AustrianLawLean.BKUVG.Unfallbeitraege
