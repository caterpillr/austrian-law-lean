import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Niederösterreich: Krankenhilfe, Härtefall-Leistungen und Bestattungskosten (§§ 18 bis 20 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 27. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`). Dokumentnummern:
§ 18 (`LNO40042699`), § 19 (`LNO40042700`), § 20 (`LNO40042701`), alle ab 1. Jänner 2020.

Zitate (wörtlich, Auszüge):
* **§ 18 Abs 3** (`LNO40042699`): „Das Land hat die Krankenversicherungsbeiträge für die Dauer des Bezuges von Leistungen der Sozialhilfe nach diesem Gesetz zu entrichten.“
* **§ 18 Abs 4** (`LNO40042699`): „weil sie keine Leistungen der Sozialhilfe nach diesem Gesetz bezieht“
* **§ 19 Abs 2** (`LNO40042700`): „Die Hilfe suchende Person hat im Einzelfall nachzuweisen, dass es sich um einen Sonderbedarf handelt“
* **§ 20 Abs 1** (`LNO40042701`): „soweit diese nicht aus dem Vermögen der verstorbenen Person bestritten werden können oder Dritte zur Tragung der Kosten verpflichtet sind.“
* **§ 20 Abs 2** (`LNO40042701`): „die Kosten einer Überführung innerhalb des Landes oder aus grenznahen Gebieten übernommen werden“

## Geltungsbeginn

Die §§ 18 bis 20 gelten in der modellierten Fassung seit dem 1. Jänner 2020 (§ 51 Abs 1); für frühere Tage geben die Funktionen
`none` (bis Ende 2019 galt das NÖ Mindestsicherungsgesetz, § 50). Seither sind sie unverändert.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "SHG AusführungsG NÖ 2020 §N" --gericht Vwgh` für §§ 18, 19 und 20 (je ein
Treffer, derselbe Rechtssatz VwGH 3. Februar 2022, Ra 2020/10/0152, `ECLI:AT:VWGH:2022:RA2020100152.L02`, zur Berücksichtigung des
Einkommens bei den Leistungen der §§ 12 bis 20). Er betrifft die Bemessung laufender Leistungen und wird hier nicht angewandt.

## Annahmen

* ‚Dritte zur Tragung der Kosten verpflichtet‘ (§ 20 Abs 1): Es zählt die Verpflichtung, nicht die tatsächliche Zahlung
  (**Lesart** nach dem Wortlaut „verpflichtet sind“).
* Ob ein Aufwand zu einer ‚einfachen‘ Bestattung erforderlich ist, ist eine Eingabe (die Kosten).

## Nicht modelliert

* Ob die Person anspruchsberechtigt ist (§§ 4 und 5, `NOeSHAG.Berechtigung`): vorausgesetzt.
* @nicht-modelliert 20001239/p18/abs1: Umfang der Leistungen durch Verweis auf die Ausgleichszulagenbezieher.
* @nicht-modelliert 20001239/p19/abs3: Gewährung im Rahmen des Privatrechts; keiner der Ausgänge ist ein Anspruch.
* @nicht-modelliert 20001239/p20/abs3: Übernahme im Rahmen des Privatrechts, ohne eigene Rechnung.
* Welche Sachleistungen und Vergünstigungen Ausgleichszulagenbezieher bekommen (§ 18 Abs 1) und die Höhe der Beiträge (Abs 2,
  Verweis auf das ASVG); § 9 ASVG selbst (wer einbezogen ist): Eingaben.
* Das Ermessen, ob eine Zusatzleistung oder eine Überführung gewährt wird.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 20 NÖ SAG | `bestattungAnteilLand_deckt`, `krankenschutz_bezug`

namespace AustrianLawLean.NOeSHAG.Zusatzleistungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 51 Abs 1: Die §§ 18 bis 20 gelten seit dem 1. Jänner 2020. -/
def gilt (t : Datum) : Bool := Datum.le ⟨2020, 1, 1⟩ t

/-! ## § 18: Krankheit, Schwangerschaft und Entbindung -/

/-- Wie der Schutz bei Krankheit sichergestellt wird. -/
inductive Schutz where
  /-- § 18 Abs 2 und 3: Das Land übernimmt die Krankenversicherungsbeiträge. -/
  | beitraege
  /-- § 18 Abs 4: Das Land übernimmt die Kosten des Bedarfs. -/
  | kosten
  /-- Diesen Fall nennen die Abs 2 bis 4 nicht. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- Die Lage der hilfsbedürftigen Person im Sinn des § 18. `einbeziehbar`: Sie ist nach § 9 ASVG in die Krankenversicherung
    einbezogen oder kann es werden. `bezieht`: Sie bezieht Leistungen der Sozialhilfe nach diesem Gesetz. -/
structure Lage where
  einbeziehbar : Bool
  bezieht : Bool
  deriving DecidableEq, Repr

/-- § 18 Abs 2 und 4: Bezieher, die einbezogen sind, über Beiträge. Ist die Einbeziehung nicht möglich, „weil“ die Person keine
    Sozialhilfe bezieht, trägt das Land die Kosten. Wer bezieht und dennoch nicht einbezogen werden kann, ist nicht genannt;
    ebenso, wer einbeziehbar ist, aber nichts bezieht. **Annahme:** Wer weder einbeziehbar ist noch bezieht, ist gerade
    deshalb nicht einbeziehbar, weil er keine Leistungen bezieht („weil sie keine Leistungen … bezieht“, Abs 4); andere Gründe
    (etwa eine anderweitige Versicherung) sind nicht erfasst. `none` vor 2020.
    @key 20001239/p18/abs2
    @key 20001239/p18/abs4 -/
def krankenschutz (stichtag : Datum) (l : Lage) : Option Schutz :=
  if gilt stichtag then
    some (match l.einbeziehbar, l.bezieht with
      | true, true => .beitraege
      | false, false => .kosten
      | _, _ => .nichtGenannt)
  else none

/-- § 18 Abs 3: Sind für den Tag `stichtag` Beiträge zu entrichten? Nur für die Dauer des Bezugs (erster und letzter Tag des Bezugs
    zählen mit) und nur für einbezogene Personen. `none` vor 2020.
    @key 20001239/p18/abs3 -/
def beitragGeschuldet (stichtag von bis : Datum) (einbeziehbar : Bool) : Option Bool :=
  if gilt stichtag then some (einbeziehbar && Datum.le von stichtag && Datum.le stichtag bis) else none

/-- § 18 Abs 5: Beiträge zu einer freiwilligen Selbstversicherung können auf privatrechtlicher Grundlage übernommen werden, als
    Kosten nach Abs 4. Außerhalb des Abs 4 nennt der Satz nichts. `ja` heißt: die Übernahme ist möglich, nicht geschuldet.
    @key 20001239/p18/abs5 -/
def selbstversicherungMoeglich (stichtag : Datum) (l : Lage) : Option Wertung :=
  (krankenschutz stichtag l).map fun s => if s = .kosten then .ja else .offen

/-- Beitragslage: Bezug vom 1. März bis 31. Mai 2026. -/
theorem krankenschutz_bezug :
    krankenschutz ⟨2026, 3, 1⟩ ⟨true, true⟩ = some .beitraege ∧
      krankenschutz ⟨2026, 3, 1⟩ ⟨false, false⟩ = some .kosten ∧
      krankenschutz ⟨2026, 3, 1⟩ ⟨false, true⟩ = some .nichtGenannt ∧
      krankenschutz ⟨2026, 3, 1⟩ ⟨true, false⟩ = some .nichtGenannt ∧
      krankenschutz ⟨2019, 12, 31⟩ ⟨true, true⟩ = none ∧
      krankenschutz ⟨2020, 1, 1⟩ ⟨true, true⟩ = some .beitraege := by decide +kernel

/-- Die Beitragspflicht an beiden Rändern des Bezugs. -/
theorem beitrag_raender :
    beitragGeschuldet ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ true = some false ∧
      beitragGeschuldet ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ true = some true ∧
      beitragGeschuldet ⟨2026, 5, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ true = some true ∧
      beitragGeschuldet ⟨2026, 6, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ true = some false ∧
      beitragGeschuldet ⟨2026, 4, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ false = some false ∧
      beitragGeschuldet ⟨2019, 6, 1⟩ ⟨2019, 3, 1⟩ ⟨2019, 12, 31⟩ true = none := by decide +kernel

theorem selbstversicherung_nur_abs4 :
    selbstversicherungMoeglich ⟨2026, 1, 1⟩ ⟨false, false⟩ = some .ja ∧
      selbstversicherungMoeglich ⟨2026, 1, 1⟩ ⟨true, true⟩ = some .offen ∧
      selbstversicherungMoeglich ⟨2019, 1, 1⟩ ⟨false, false⟩ = none := by decide +kernel

/-! ## § 19: Zusatzleistungen in Härtefällen -/

/-- Wofür die Zusatzleistung dienen soll. -/
inductive Zweck where
  /-- Allgemeiner Lebensunterhalt. -/
  | lebensunterhalt
  /-- Außerordentliche Kosten des Wohnbedarfs. -/
  | wohnbedarf
  /-- Anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ein Ansuchen um eine Zusatzleistung. `nachgewiesen`: Die Person hat den Sonderbedarf nachgewiesen (§ 19 Abs 2).
    `durchPar14`: Er ist durch eine Leistung nach § 14 abgedeckt. -/
structure Ansuchen where
  zweck : Zweck
  sachleistung : Bool
  nachgewiesen : Bool
  durchPar14 : Bool
  haertefall : Wertung := .offen
  unbedingtErforderlich : Wertung := .offen
  deriving DecidableEq, Repr

/-- Was § 19 zulässt. Keiner der Ausgänge ist ein Anspruch: Die Leistungen „können“ gewährt werden (Abs 1), im Rahmen des
    Privatrechts (Abs 3). -/
inductive Moeglich where
  /-- Die Behörde kann die Zusatzleistung gewähren. -/
  | moeglich
  /-- Nach § 19 nicht möglich. -/
  | ausgeschlossen
  /-- Hängt an einer offenen Frage. -/
  | offen
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 2: Ohne Nachweis, bei Deckung durch § 14 oder bei anderem Zweck ausgeschlossen. Geldleistungen für den
    allgemeinen Lebensunterhalt sind ausgeschlossen, weil der Satz dafür „Sachleistungen“ nennt; ob die außerordentlichen
    Wohnkosten auch in Geld abgedeckt werden dürfen, sagt der Satzbau nicht eindeutig (**Lesart offen**). Härtefall und
    unbedingte Erforderlichkeit sind Wertungen. `none` vor 2020.
    @key 20001239/p19/abs1
    @key 20001239/p19/abs2 -/
def zusatzleistung (stichtag : Datum) (a : Ansuchen) : Option Moeglich :=
  if !gilt stichtag then none
  else if !a.nachgewiesen || a.durchPar14 || a.zweck = .anderes || (a.zweck = .lebensunterhalt && !a.sachleistung) then
    some .ausgeschlossen
  else
    let w := Wertung.und a.haertefall a.unbedingtErforderlich
    some (match w with
      | .nein => .ausgeschlossen
      | .ja => if a.zweck = .wohnbedarf && !a.sachleistung then .offen else .moeglich
      | .offen => .offen)

/-- Ohne Nachweis hilft auch ein feststehender Härtefall nicht (Feststehend schlägt offen). -/
theorem ohne_nachweis_ausgeschlossen (tag : Datum) (a : Ansuchen) (h : gilt tag = true) (hn : a.nachgewiesen = false) :
    zusatzleistung tag a = some .ausgeschlossen := by
  simp [zusatzleistung, h, hn]

theorem durch_par14_ausgeschlossen (tag : Datum) (a : Ansuchen) (h : gilt tag = true) (hd : a.durchPar14 = true) :
    zusatzleistung tag a = some .ausgeschlossen := by
  simp [zusatzleistung, h, hd]

def musterHeizgeraet : Ansuchen := ⟨.wohnbedarf, true, true, false, .ja, .ja⟩

theorem zusatzleistung_beispiele_noesag :
    zusatzleistung ⟨2026, 1, 1⟩ musterHeizgeraet = some .moeglich ∧
      zusatzleistung ⟨2026, 1, 1⟩ { musterHeizgeraet with sachleistung := false } = some .offen ∧
      zusatzleistung ⟨2026, 1, 1⟩ { musterHeizgeraet with zweck := .lebensunterhalt, sachleistung := false }
        = some .ausgeschlossen ∧
      zusatzleistung ⟨2026, 1, 1⟩ { musterHeizgeraet with zweck := .lebensunterhalt } = some .moeglich ∧
      zusatzleistung ⟨2026, 1, 1⟩ { musterHeizgeraet with zweck := .anderes } = some .ausgeschlossen ∧
      zusatzleistung ⟨2026, 1, 1⟩ { musterHeizgeraet with nachgewiesen := false } = some .ausgeschlossen ∧
      zusatzleistung ⟨2026, 1, 1⟩ { musterHeizgeraet with haertefall := .nein } = some .ausgeschlossen ∧
      zusatzleistung ⟨2026, 1, 1⟩ { musterHeizgeraet with unbedingtErforderlich := .offen } = some .offen ∧
      zusatzleistung ⟨2019, 1, 1⟩ musterHeizgeraet = none := by decide +kernel

/-! ## § 20: Bestattungskosten -/

/-- § 20 Abs 1: Der Anteil des Landes an den erforderlichen Kosten einer einfachen Bestattung (Cent): was weder aus dem
    Vermögen der verstorbenen Person bestritten werden kann noch Dritte zu tragen verpflichtet sind. `dritte` ist der Betrag,
    den Dritte **zusätzlich** zum Vermögen zu tragen haben (was Erben aus dem Nachlass zahlen, steht nur in `vermoegen`). `none` vor 2020
    (maßgeblich ist der Todestag).
    @key 20001239/p20/abs1 -/
def bestattungAnteilLand (todestag : Datum) (kosten vermoegen dritte : Nat) : Option Nat :=
  if gilt todestag then some (kosten - vermoegen - dritte) else none

/-- Anteil des Landes, Vermögen und Verpflichtung Dritter decken die Kosten zusammen. -/
theorem bestattungAnteilLand_deckt (tag : Datum) (k v d a : Nat) (h : bestattungAnteilLand tag k v d = some a) :
    k ≤ a + v + d ∧ a ≤ k := by
  unfold bestattungAnteilLand at h
  split at h
  · injection h with h; subst h; omega
  · contradiction

/-- Deckt das Vermögen oder die Verpflichtung Dritter die Kosten, trägt das Land nichts. -/
theorem bestattung_gedeckt (tag : Datum) (k v d : Nat) (hg : gilt tag = true) (h : k ≤ v + d) :
    bestattungAnteilLand tag k v d = some 0 := by
  simp [bestattungAnteilLand, hg]; omega

theorem bestattung_beispiele :
    bestattungAnteilLand ⟨2026, 1, 1⟩ 300000 100000 50000 = some 150000 ∧
      bestattungAnteilLand ⟨2026, 1, 1⟩ 300000 400000 0 = some 0 ∧
      bestattungAnteilLand ⟨2026, 1, 1⟩ 300000 0 0 = some 300000 ∧
      bestattungAnteilLand ⟨2019, 12, 31⟩ 300000 0 0 = none := by decide +kernel

/-- Woher überführt wird. -/
inductive Herkunft where
  | innerhalbDesLandes
  | grenznah
  | anderswo
  deriving DecidableEq, Repr

/-- § 20 Abs 2: Die Kosten einer Überführung können übernommen werden, innerhalb des Landes oder aus grenznahen Gebieten,
    soweit dies aus wichtigen, insbesondere familiären Gründen erforderlich ist. `gedeckt`: Die Kosten der Überführung können aus dem
    Vermögen der verstorbenen Person bestritten werden oder Dritte sind zur Tragung verpflichtet (§ 20 Abs 1; die Überführung ist Teil
    der Bestattungskosten). Dann trägt das Land nichts, gleich woher überführt wird; `gedeckt` ist nur ganz oder gar nicht, eine
    teilweise Deckung bildet das Modell nicht ab. `moeglich` ist kein Anspruch; für eine ungedeckte Überführung von anderswo nennt der
    Satz nichts (`offen`). `none` vor 2020.
    @key 20001239/p20/abs2 -/
def ueberfuehrung (todestag : Datum) (h : Herkunft) (wichtigeGruende : Wertung) (gedeckt : Bool) : Option Moeglich :=
  if !gilt todestag then none
  else if gedeckt then some .ausgeschlossen
  else some (match h, wichtigeGruende with
    | .anderswo, _ => .offen
    | _, .ja => .moeglich
    | _, .nein => .ausgeschlossen
    | _, .offen => .offen)

theorem ueberfuehrung_beispiele :
    ueberfuehrung ⟨2026, 1, 1⟩ .innerhalbDesLandes .ja false = some .moeglich ∧
      ueberfuehrung ⟨2026, 1, 1⟩ .grenznah .ja false = some .moeglich ∧
      ueberfuehrung ⟨2026, 1, 1⟩ .innerhalbDesLandes .nein false = some .ausgeschlossen ∧
      ueberfuehrung ⟨2026, 1, 1⟩ .anderswo .ja false = some .offen ∧
      ueberfuehrung ⟨2026, 1, 1⟩ .grenznah .offen false = some .offen ∧
      ueberfuehrung ⟨2019, 1, 1⟩ .grenznah .ja false = none ∧
      ueberfuehrung ⟨2026, 1, 1⟩ .innerhalbDesLandes .ja true = some .ausgeschlossen ∧
      ueberfuehrung ⟨2026, 1, 1⟩ .anderswo .ja true = some .ausgeschlossen := by decide +kernel

end AustrianLawLean.NOeSHAG.Zusatzleistungen
