import AustrianLawLean.VOG.Leistungen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Antragsfrist und Beginn der Leistungen (§ 10 Abs 1 und 1a VOG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Verbrechensopfergesetz
(Gesetzesnummer `10008273`) § 10 (`NOR40218028`).

Zitate:
* **§ 10 Abs 1 Satz 1 und 2 VOG:** „Leistungen nach § 2 dürfen nur von dem Monat an erbracht werden, in
  dem die Voraussetzungen hiefür erfüllt sind, sofern der Antrag binnen drei Jahren nach der
  Körperverletzung oder Gesundheitsschädigung (§ 1 Abs. 1) bzw. nach dem Tod des Opfers (§ 1 Abs. 4)
  gestellt wird. Wird ein Antrag erst nach Ablauf dieser Frist gestellt, so sind die Leistungen nach § 2
  Z 1, 2, 3 bis 7 und 9 mit Beginn des auf den Antrag folgenden Monates zu erbringen.“
* **§ 10 Abs 1 Satz 4 VOG:** „Anträge auf Leistungen gemäß § 4 Abs. 5 unterliegen keiner Frist.“
* **§ 10 Abs 1a VOG:** „Zur Zeit der Tatbegehung minderjährige Opfer können die Leistung nach § 2 Z 10
  auch innerhalb von drei Jahren nach rechtskräftiger Beendigung oder Einstellung des Strafverfahrens
  beantragen. Ein Leistungsanspruch besteht in diesem Fall bei Erfüllung der sonstigen Voraussetzungen,
  wenn im Strafurteil oder einem im Gerichtsverfahren eingeholten medizinischen Gutachten das Vorliegen
  einer schweren Körperverletzung (§ 84 Abs. 1 StGB) ausdrücklich bestätigt wird.“
* **§ 16 Abs 22 Satz 2 VOG** (§ 16, `NOR40278485`): „Die §§ 1 Abs. 9 und 10 Abs. 1 erster Satz in der Fassung des
  Gewaltschutzgesetzes 2019 BGBl. I Nr. 105/2019 sind auf Handlungen im Sinne des § 1 Abs. 1 anzuwenden,
  die ab dem Inkrafttreten dieses Bundesgesetzes begangen wurden.“ (Inkrafttreten nach Satz 1:
  1. Jänner 2020.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VOG §10" --gericht Vwgh` (5. 12. 2026): 3 Treffer, alle gelesen.
* **VwGH Ra 2024/11/0181 (ECLI:AT:VWGH:2025:RA2024110181.L01):** »Bei der Pauschalentschädigung für
  Schmerzengeld iSd § 2 Z 10 VOG 1972 handelt es sich, wie bei den anderen Hilfeleistungen nach dem VOG
  1972, um einen verschuldensunabhängigen Schadenersatzanspruch aus der Übernahme eines fremden Risikos
  und somit um ein ‚civil right‘ iSd Art. 6 Abs. 1 MRK.« (Stammrechtssatz Ra 2020/11/0034, hier ohne
  Bezugnahme auf die Pauschalentschädigung).
* Ra 2021/11/0187 und Ra 2017/11/0292 betreffen das Ruhen der Pflegezulage nach § 10 Abs 4; sie sind nicht
  modelliert. Keine Rechtsprechung des VwGH zur Dreijahresfrist des Abs 1 und zu Abs 1a gefunden.

## Befunde

* **Verspätung kostet Rückwirkung (`verspaetung_kostet_rueckwirkung`):** Wer bei Verdienstentgang binnen
  drei Jahren beantragt, bekommt ihn ab dem Monat, in dem die Voraussetzungen erfüllt sind; wer sicher zu spät
  beantragt (ab dem 38. Monat), erst ab dem späteren der beiden Monate (Monat nach dem Antrag, Monat der Voraussetzungen).
  Ein fristgerechter Antrag beginnt nie später als ein verspäteter.
* **36. und 37. Monat (`fristwahrung`, `letzter_monat_offen`):** Die drei Jahre enden an einem Tag im 36. Monat,
  das Modell kennt nur Monate. Ein Antrag im 36. Monat kann rechtzeitig oder verspätet sein; ein Antrag im 37. Monat
  nur dann rechtzeitig, wenn das Ende an einem freien Tag liegt und über das Monatsende rückt (**Lesart:** ob es
  rückt, § 33 Abs 2 AVG oder Europäisches Fristenübereinkommen, ist hier nicht entschieden). Gehen rechtzeitig und
  verspätet verschieden aus, ist das Ergebnis `fristOffen`; gehen sie gleich aus (etwa Voraussetzungen erst nach
  dem Antragsmonat), steht es fest.
  Annahme: `monatAntrag` ist der Monat, der für die Frist zählt (ob der Postenlauf nach § 33 Abs 3 AVG
  eingerechnet wird, ist nicht geprüft). Ist Abs 1a so offen und die Handlung vor 2020, ist das Ergebnis
  `fristOffen` und nicht `vorfassung`, weil ein rechtzeitiger Antrag nach Abs 1a die Leistung ergäbe.
* **Nie vor den Voraussetzungen:** Kein Ergebnis mit Monat liegt vor dem Monat der Voraussetzungen
  (Allaussage in `AustrianLawLean.VOG.AntragAllaussagen`). Für verspätete Anträge ist das eine **Lesart:**
  Satz 2 („mit Beginn des auf den Antrag folgenden Monates zu erbringen“) verschiebt den Beginn, ersetzt
  aber nicht die Voraussetzungen; Satz 1 erlaubt Leistungen „nur von dem Monat an“, in dem sie erfüllt sind.
* **Psychotherapiekosten ohne Frist (Abs 1 Satz 4):** Anträge auf Leistungen gemäß § 4 Abs 5 (Kosten
  psychotherapeutischer Krankenbehandlung, ein Teil der Heilfürsorge) unterliegen keiner Frist; das Modell
  lässt sie mit dem Monat der Voraussetzungen beginnen. Die Krisenintervention steht in § 4a und hat die
  Ausnahme nicht.
* **Heilfürsorge und Verdienstentgang geregelt, Pauschale und Bestattungskosten nicht geregelt
  (`verspaeteter_antrag_pauschale_nicht_geregelt`):** Satz 2 nennt § 2 Z 1, 2, 3 bis 7 und 9. Für Z 2a
  (Krisenintervention), Z 8 (Bestattungskosten) und Z 10 (Pauschalentschädigung) sagt er nichts; das
  Modell gibt dort bei verspätetem Antrag `nichtGeregelt` aus und nicht „kein Anspruch“. **Lesart** (ohne
  Rechtsprechung): Weil Abs 1a eigens eine längere Frist für minderjährige Opfer einführt, ist die
  Dreijahresfrist für die Pauschale eine echte Frist. Das Modell sagt das nicht aus.
* **Minderjährige (`minderjaehrige_pauschale_nach_strafverfahren`):** Wer bei der Tat minderjährig war,
  kann die Pauschale noch binnen drei Jahren nach dem rechtskräftigen Ende des Strafverfahrens
  beantragen, aber nur, wenn Urteil oder Gutachten die schwere Körperverletzung ausdrücklich bestätigt.
* **Übergangsrecht (§ 16 Abs 22 Satz 2):** Die Dreijahresfrist des Satz 1 in der geltenden Fassung gilt
  für Handlungen ab dem 1. Jänner 2020. Für frühere Handlungen liegt die frühere Fassung nicht vor; das
  Modell gibt dort `vorfassung` aus (nicht entschieden), außer wenn Abs 1 Satz 4 oder Abs 1a greift.
  **Lesart:** Diese beiden werden in der geltenden Fassung angewandt, weil § 16 Abs 22 Satz 2 nur Satz 1
  auf die Tatzeit beschränkt.

**Annahmen:** (1) Zeitpunkte sind ganze Monate seit einem Bezugspunkt; „binnen drei Jahren“ ist bis zum
35. Monat nach dem Monat der Verletzung sicher gewahrt, ab dem 38. sicher versäumt, dazwischen offen
(`fristwahrung`). Die tagesgenaue Berechnung (Beginn des
Fristlaufs, § 32 AVG) ist nicht modelliert. (2) Der Monat, in dem die Voraussetzungen erfüllt sind, ist
ein Parameter. (3) Bei der Pauschale als einmaliger Leistung bedeutet „ab Monat“ nur, dass sie zusteht.
(4) `kostenNach4Abs5` wirkt nur bei der Leistung Heilfürsorge (§ 4 Abs 5 gehört zu § 4, Heilfürsorge).

## Nicht modelliert

* Entscheidung von Amts wegen über die einkommensabhängige Zusatzleistung (Satz 3), Ende und Ruhen der
  Hilfe (Abs 2 und 4), Anzeige- und Ersatzpflicht (Abs 3 mit Heeresversorgungsgesetz).
* Frühere Fassungen des § 10 Abs 1 (Handlungen vor dem 1. Jänner 2020; auch § 16 Abs 13).
* Zuständigkeit und Verfahren (§ 9: Bundesamt für Soziales und Behindertenwesen; die Fassung ab
  1. September 2026 ändert nur Abs 4a), Wiedereinsetzung, Weiterleitung eines Antrags bei unzuständiger
  Stelle (§ 9 Abs 1), Fristhemmung.
* Die Frist bei Tod (§ 1 Abs 4): im Modell gilt für „Ereignis“ der Monat der Verletzung oder des Todes.

* @nicht-modelliert p10/abs1/satz3: Entscheidung von Amts wegen über die Zusatzleistung, keine Rechenregel zum Antragsbeginn
* @nicht-modelliert p10/abs2: Ende der Hilfeleistung, keine Regel zum Antragsbeginn
* @nicht-modelliert p10/abs3: Verweis auf die §§ 57 und 58 des Heeresversorgungsgesetzes (Anzeige- und Ersatzpflicht), Text nicht gelesen
* @nicht-modelliert p10/abs4/satz1: Ruhen der Pflegezulage während der Heilbehandlung, keine Regel zum Antragsbeginn
* @nicht-modelliert p10/abs4/satz2: Verweis auf § 12 Abs 1 des Heeresversorgungsgesetzes, Text nicht gelesen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 1 und 1a VOG, VwGH Ra 2024/11/0181 | `verspaetung_kostet_rueckwirkung`, `verspaeteter_antrag_pauschale_nicht_geregelt`, `minderjaehrige_pauschale_nach_strafverfahren`

namespace AustrianLawLean.VOG.Antrag

open Leistungen
open Grundlagen.Wertung (Wertung)

/-- Ergebnis für den Beginn einer Leistung. -/
inductive Beginn where
  /-- Die Leistung wird ab diesem Monat erbracht. -/
  | abMonat (monat : Nat)
  /-- Das Gesetz sagt nichts über den Beginn (oder die Leistung) bei diesem Antrag. -/
  | nichtGeregelt
  /-- Handlung vor dem 1. Jänner 2020 (§ 16 Abs 22 Satz 2): Die Frist richtet sich nach der früheren Fassung,
      die hier nicht vorliegt; das Modell entscheidet nicht. -/
  | vorfassung
  /-- Antrag im 36. oder 37. Monat nach dem Ereignis (Abs 1 Satz 1) oder nach dem Ende des Strafverfahrens (Abs 1a):
      Ob die drei Jahre gewahrt sind, hängt an den Tagen (`fristwahrung`), und davon hängt das Ergebnis ab; bei
      offenem Abs 1a auch für Handlungen vor 2020 (statt `vorfassung`). -/
  | fristOffen
  deriving DecidableEq, Repr

/-- Drei Jahre ab einem Ereignis im Monat `monatEreignis`, soweit Monate das entscheiden (§ 10 Abs 1 Satz 1:
    „binnen drei Jahren“; Abs 1a: „innerhalb von drei Jahren“): bis zum 35. Monat danach `ja`, im 36. und 37. Monat
    `offen` (Tag im 36. Monat; Verschiebung eines freien Endtags über das Monatsende ist eine Lesart), danach `nein`.
    @key p10/abs1/satz1 -/
def fristwahrung (monatEreignis monatAntrag : Nat) : Wertung :=
  if monatAntrag < monatEreignis + 36 then .ja
  else if monatAntrag ≤ monatEreignis + 37 then .offen
  else .nein

/-- § 10 Abs 1 Satz 2: Die Leistungen, die bei verspätetem Antrag zu erbringen sind: § 2 Z 1, 2, 3 bis 7
    und 9.
    @key p10/abs1/satz2 -/
def beiVerspaetungZuErbringen : Leistung → Bool
  | .verdienstentgang => true
  | .heilfuersorge => true
  | .orthopaedischeVersorgung => true
  | .medizinischeRehabilitation => true
  | .beruflicheAusbildung => true
  | .zuschussDarlehen => true
  | .sozialeRehabilitation => true
  | .pflegezulage => true
  | .zusatzleistung => true
  | .krisenintervention => false
  | .bestattungskosten => false
  | .pauschalentschaedigung => false

/-- Der Antrag. Monate zählen ab einem gemeinsamen Bezugspunkt. -/
structure Antrag where
  leistung : Leistung
  /-- Monat der Körperverletzung (oder des Todes). -/
  monatEreignis : Nat
  /-- Monat der Antragstellung. -/
  monatAntrag : Nat
  /-- Monat, in dem die Voraussetzungen der Leistung erfüllt sind. -/
  monatVoraussetzungen : Nat
  /-- § 10 Abs 1 Satz 4: Es geht um Leistungen nach § 4 Abs 5 (Kosten psychotherapeutischer
      Krankenbehandlung). Wirkt nur bei der Leistung Heilfürsorge. -/
  kostenNach4Abs5 : Bool
  /-- § 16 Abs 22 Satz 2: Tag der Handlung im Sinne des § 1 Abs 1. -/
  tattag : Grundlagen.Datum
  /-- § 10 Abs 1a: bei der Tat minderjährig. -/
  minderjaehrigBeiTat : Bool := false
  /-- § 10 Abs 1a: Monat der rechtskräftigen Beendigung oder Einstellung des Strafverfahrens. -/
  monatEndeStrafverfahren : Option Nat := none
  /-- § 10 Abs 1a Satz 2: schwere Körperverletzung im Strafurteil oder Gutachten ausdrücklich
      bestätigt. -/
  schwereBestaetigt : Bool := false
  deriving DecidableEq, Repr

/-- § 16 Abs 22 Satz 2: Die Handlung wurde ab dem Inkrafttreten des Gewaltschutzgesetzes 2019
    (1. Jänner 2020) begangen. -/
def handlungAb2020 (tattag : Grundlagen.Datum) : Bool := Grundlagen.Datum.le ⟨2020, 1, 1⟩ tattag

/-- § 10 Abs 1 Satz 4: Der Antrag betrifft Leistungen nach § 4 Abs 5 und unterliegt keiner Frist.
    @key p10/abs1/satz4 -/
def fristfrei (a : Antrag) : Bool := a.leistung == .heilfuersorge && a.kostenNach4Abs5

/-- § 10 Abs 1a: Die Pauschale (Z 10) eines bei der Tat Minderjährigen mit Antrag binnen drei Jahren nach
    dem Ende des Strafverfahrens und ausdrücklicher Bestätigung der schweren Körperverletzung.
    @key p10/abs1a/satz1
    @key p10/abs1a/satz2 -/
def abs1aErfuellt (a : Antrag) : Wertung :=
  if a.leistung == .pauschalentschaedigung && a.minderjaehrigBeiTat && a.schwereBestaetigt then
    match a.monatEndeStrafverfahren with
    | some e => fristwahrung e a.monatAntrag
    | none => .nein
  else .nein

/-- § 10 Abs 1 Satz 2: Beginn nach versäumter Frist. -/
def beginnVerspaetet (a : Antrag) : Beginn :=
  if beiVerspaetungZuErbringen a.leistung then .abMonat (max (a.monatAntrag + 1) a.monatVoraussetzungen)
  else .nichtGeregelt

/-- Beginn nach Abs 1 Satz 1 und 2 mit § 16 Abs 22 Satz 2, ohne Abs 1 Satz 4 und Abs 1a. Ist die Frist offen und
    gehen beide Wege verschieden aus, `fristOffen`. -/
def beginnAbs1 (a : Antrag) : Beginn :=
  if !handlungAb2020 a.tattag then .vorfassung
  else
    match fristwahrung a.monatEreignis a.monatAntrag with
    | .ja => .abMonat a.monatVoraussetzungen
    | .nein => beginnVerspaetet a
    | .offen =>
      if beginnVerspaetet a = .abMonat a.monatVoraussetzungen then .abMonat a.monatVoraussetzungen else .fristOffen

/-- Beginn der Leistung nach § 10 Abs 1 und 1a mit § 16 Abs 22 Satz 2. Bei verspätetem Antrag der spätere
    von Folgemonat des Antrags und Monat der Voraussetzungen (Lesart, siehe Modulkopf). -/
def beginn (a : Antrag) : Beginn :=
  if fristfrei a then .abMonat a.monatVoraussetzungen
  else
    match abs1aErfuellt a with
    | .ja => .abMonat a.monatVoraussetzungen
    | .nein => beginnAbs1 a
    | .offen =>
      if beginnAbs1 a = .abMonat a.monatVoraussetzungen then .abMonat a.monatVoraussetzungen else .fristOffen

/-- Ein Antrag zu einer Handlung im Jahr 2026 ohne Psychotherapiekosten (Ausgangspunkt der Beispiele). -/
def muster : Antrag :=
  { leistung := .verdienstentgang, monatEreignis := 0, monatAntrag := 30, monatVoraussetzungen := 2,
    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 1⟩ }

/-- **Der 36. und der 37. Monat** (Verletzung im Monat 0, Voraussetzungen im Monat 2): Monat 35 steht fest, 36 und
    37 sind offen, 38 ist verspätet. Liegen die Voraussetzungen erst im Monat 60, kommt es auf die Frist nicht an.
    Bei der Pauschale nach Abs 1a (Strafverfahren im Monat 30 beendet) ebenso: 65 steht fest, 66 offen, 68
    nicht mehr nach Abs 1a (beide offenen Monate: `AntragAllaussagen.abs1a_grenze`). -/
theorem letzter_monat_offen :
    beginn { muster with monatAntrag := 35 } = .abMonat 2 ∧
    beginn { muster with monatAntrag := 36 } = .fristOffen ∧
    beginn { muster with monatAntrag := 37 } = .fristOffen ∧
    beginn { muster with monatAntrag := 38 } = .abMonat 39 ∧
    beginn { muster with monatAntrag := 36, monatVoraussetzungen := 60 } = .abMonat 60 ∧
    abs1aErfuellt { muster with leistung := .pauschalentschaedigung, monatAntrag := 65, minderjaehrigBeiTat := true,
                                monatEndeStrafverfahren := some 30, schwereBestaetigt := true } = .ja ∧
    beginn { muster with leistung := .pauschalentschaedigung, monatAntrag := 66, minderjaehrigBeiTat := true,
                         monatEndeStrafverfahren := some 30, schwereBestaetigt := true } = .fristOffen ∧
    beginn { muster with leistung := .pauschalentschaedigung, monatAntrag := 68, minderjaehrigBeiTat := true,
                         monatEndeStrafverfahren := some 30, schwereBestaetigt := true } = .nichtGeregelt := by
  decide

/-- Beispiele: Verdienstentgang, Verletzung im Monat 0, Voraussetzungen im Monat 2: rechtzeitiger Antrag
    im Monat 30 beginnt im Monat 2; Antrag im Monat 40 im Monat 41; die Pauschale bei Antrag im Monat 40
    ist nicht geregelt, mit Abs 1a (minderjährig, Strafverfahren im Monat 30 beendet, bestätigt) beginnt
    sie; liegen die Voraussetzungen erst im Monat 60, beginnt auch der verspätete Antrag erst dann. -/
theorem beispiele_beginn :
    beginn muster = .abMonat 2 ∧
    beginn { muster with monatAntrag := 40 } = .abMonat 41 ∧
    beginn { muster with monatAntrag := 40, monatVoraussetzungen := 60 } = .abMonat 60 ∧
    beginn { muster with leistung := .pauschalentschaedigung, monatAntrag := 40 } = .nichtGeregelt ∧
    beginn { muster with leistung := .pauschalentschaedigung, monatAntrag := 40, minderjaehrigBeiTat := true,
                         monatEndeStrafverfahren := some 30, schwereBestaetigt := true } = .abMonat 2 ∧
    beginn { muster with leistung := .pauschalentschaedigung, monatAntrag := 40, minderjaehrigBeiTat := true,
                         monatEndeStrafverfahren := some 30, schwereBestaetigt := false } = .nichtGeregelt ∧
    beginn { muster with leistung := .heilfuersorge, monatAntrag := 60, monatVoraussetzungen := 0 } = .abMonat 61 := by
  decide

/-- Satz 2 für alle Leistungen des § 2: § 2 Z 1, 2, 3 bis 7 und 9 werden bei verspätetem Antrag erbracht, Z 2a, 8 und 10 nicht. -/
theorem satz2_liste :
    Leistung.alle.filter beiVerspaetungZuErbringen =
      [.verdienstentgang, .heilfuersorge, .orthopaedischeVersorgung, .medizinischeRehabilitation, .beruflicheAusbildung,
       .zuschussDarlehen, .sozialeRehabilitation, .pflegezulage, .zusatzleistung] := by
  decide

/-- Abs 1a braucht ein beendetes Strafverfahren. -/
theorem abs1a_ohne_ende_nicht :
    abs1aErfuellt { muster with leistung := .pauschalentschaedigung, minderjaehrigBeiTat := true, schwereBestaetigt := true } = .nein := by
  decide

/-- Beispiele zu Abs 1 Satz 4: Psychotherapiekosten (§ 4 Abs 5) haben keine Frist; dieselbe Angabe bei
    anderer Leistung wirkt nicht. -/
theorem beispiele_fristfrei :
    beginn { muster with leistung := .heilfuersorge, kostenNach4Abs5 := true, monatAntrag := 60 } = .abMonat 2 ∧
    beginn { muster with leistung := .heilfuersorge, monatAntrag := 60 } = .abMonat 61 ∧
    beginn { muster with kostenNach4Abs5 := true, monatAntrag := 60 } = .abMonat 61 := by
  decide

/-- Grenztag des § 16 Abs 22 Satz 2 beidseitig: Handlung am 31. Dezember 2019 (frühere Fassung) und am
    1. Jänner 2020; Psychotherapiekosten auch für die ältere Handlung ohne Frist. -/
theorem beispiele_uebergang :
    beginn { muster with tattag := ⟨2019, 12, 31⟩ } = .vorfassung ∧
    beginn { muster with tattag := ⟨2020, 1, 1⟩ } = .abMonat 2 ∧
    beginn { muster with tattag := ⟨2019, 12, 31⟩, leistung := .heilfuersorge, kostenNach4Abs5 := true } = .abMonat 2 := by
  decide

/-- Befund (§ 10 Abs 1): Bei Handlungen ab 2020 und Anträgen der Satz-2-Liste ohne Fristfreiheit beginnt ein
    fristgerechter Antrag nie später als ein verspäteter; verspätet beginnt die Leistung erst im Monat nach
    dem Antrag und nicht vor den Voraussetzungen. -/
theorem verspaetung_kostet_rueckwirkung (l : Leistung) (hl : beiVerspaetungZuErbringen l = true)
    (e vor frueh spaet : Nat) (hf : frueh < e + 36) (hs : e + 37 < spaet)
    (t : Grundlagen.Datum) (ht : handlungAb2020 t = true) :
    ∃ b b', beginn { leistung := l, monatEreignis := e, monatAntrag := frueh, monatVoraussetzungen := vor,
                     kostenNach4Abs5 := false, tattag := t } = .abMonat b ∧
      beginn { leistung := l, monatEreignis := e, monatAntrag := spaet, monatVoraussetzungen := vor,
               kostenNach4Abs5 := false, tattag := t } = .abMonat b' ∧
      b ≤ b' ∧ b' = max (spaet + 1) vor := by
  refine ⟨vor, max (spaet + 1) vor, ?_, ?_, by omega, rfl⟩
  · simp [beginn, beginnAbs1, fristfrei, ht, fristwahrung, hf, abs1aErfuellt]
  · have h1 : ¬ (spaet < e + 36) := by omega
    have h2 : ¬ (spaet ≤ e + 37) := by omega
    simp [beginn, beginnAbs1, beginnVerspaetet, fristfrei, ht, fristwahrung, h1, h2, abs1aErfuellt, hl]

/-- Befund (§ 10 Abs 1 Satz 2): Bei verspätetem Antrag zu einer Handlung ab 2020 ist die
    Pauschalentschädigung (Z 10) im Modell `nichtGeregelt`, sofern Abs 1a sicher nicht erfüllt ist. -/
theorem verspaeteter_antrag_pauschale_nicht_geregelt (a : Antrag)
    (h : fristwahrung a.monatEreignis a.monatAntrag = .nein) (hp : a.leistung = .pauschalentschaedigung)
    (ht : handlungAb2020 a.tattag = true) (h1a : abs1aErfuellt a = .nein) : beginn a = .nichtGeregelt := by
  have hf : fristfrei a = false := by simp [fristfrei, hp]
  simp [beginn, beginnAbs1, beginnVerspaetet, hf, h, h1a, ht, hp, beiVerspaetungZuErbringen]

/-- Befund (§ 10 Abs 1a): Mit der Voraussetzung des Abs 1a kommt die Pauschale auch nach mehr als drei
    Jahren seit der Tat, sofern der Antrag sicher binnen drei Jahren nach Ende des Strafverfahrens kommt. -/
theorem minderjaehrige_pauschale_nach_strafverfahren (a : Antrag)
    (hl : a.leistung = .pauschalentschaedigung) (hm : a.minderjaehrigBeiTat = true)
    (hb : a.schwereBestaetigt = true) (e : Nat) (he : a.monatEndeStrafverfahren = some e)
    (hfrist : a.monatAntrag < e + 36) : beginn a = .abMonat a.monatVoraussetzungen := by
  have h1a : abs1aErfuellt a = .ja := by simp [abs1aErfuellt, fristwahrung, hl, hm, hb, he, hfrist]
  simp [beginn, fristfrei, hl, h1a]

end AustrianLawLean.VOG.Antrag
