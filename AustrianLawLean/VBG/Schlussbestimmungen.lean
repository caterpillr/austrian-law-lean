import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.VBG.Geltung

/-!
# Vertragsbedienstete des Bundes: Sonderverträge und Teuerung, Übergangsrecht, Verweisungen, Vollziehung, Inkrafttreten (§§ 79a, 81a, 95 bis 99 VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 79a (`NOR40274560`), § 81a (`NOR40034714`), § 95 (`NOR40274572`), § 95a (`NOR40093709`), § 96b (`NOR40274573`), § 97 (`NOR12116851`), § 97a (`NOR40274574`),
§ 98 (`NOR12116863`), § 99 (`NOR12116846`).

Personenkreis: § 95 Abs 1 und 2 Vertragsbedienstete des Bundes mit Sondervertrag nach § 36, geschlossen vor dem 1. Juli 2026; § 99 Abs 2 der
Anwendungsbereich des § 1; § 97a betrifft Rechtsakte oberster Organe, keine einzelnen Bediensteten. Beamtinnen und Beamte, Landes- und Gemeindebedienstete sind nicht erfasst.

Zitate:
* **§ 95 Abs 1 VBG:** „Das monatliche Sonderentgelt jener Vertragsbediensteten, mit denen vor dem 1. Juli 2026 gemäß § 36 ein Sondervertrag abgeschlossen worden ist, wird ab 1. Juli 2026 um 3,3% erhöht, sofern 1. sich diese Erhöhung nicht bereits aus dem Sondervertrag ergibt oder 2. im Sondervertrag die Erhöhung des Sonderentgeltes nicht an andere Anlassfälle als Bezugserhöhungen oder Teuerungsabgeltungen im öffentlichen Dienst geknüpft ist.“
* **§ 95 Abs 2 VBG:** „Bei teilbeschäftigten Vertragsbediensteten, mit denen vor dem 1. Juli 2026 gemäß § 36 ein Sondervertrag abgeschlossen worden ist, ist zunächst jenes Sonderentgelt zu ermitteln, das ihnen im Falle der Vollbeschäftigung gebühren würde.“
* **§ 99 Abs 2 VBG:** „Vom Zeitpunkt des Inkrafttretens dieses Bundesgesetzes an dürfen in seinem Anwendungsbereich (§ 1) Dienstverträge nach anderen Bestimmungen nicht mehr abgeschlossen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: RIS Justiz, Rechtssätze zu §§ 95, 97, 98 und 99 VBG, je 0 Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

### § 95 Abs 1 VBG: „oder“ zwischen den beiden Bedingungen
**Art:** Wortlaut
**Wortlaut:** Erhöht wird, sofern die Erhöhung sich nicht schon aus dem Vertrag ergibt oder im Vertrag nicht an andere Anlassfälle als Bezugserhöhungen oder Teuerungsabgeltungen geknüpft ist. Dem Wortlaut nach genügt eine der beiden Bedingungen; dann bekäme auch, wessen Vertrag die Erhöhung schon selbst bewirkt, aber an keine anderen Anlässe geknüpft ist, sie ein zweites Mal.
**Rechtsprechung:** keine gefunden.
**Modell:** Erfüllt sind beide: Erhöhung; keine: keine Erhöhung; nur eine: offen.

## Annahmen

* Der erhöhte Betrag wird kaufmännisch auf ganze Cent gerundet (§ 18 Abs 3).
* § 95 Abs 1: Ob eine Erhöhung nach dem Sondervertrag eintritt, ist Eingabe.

## Nicht modelliert

@nicht-modelliert 10008115/p79a/abs1: Weitergeltung des § 2 der Personalstellenverordnung, bis die Bundesministerin oder der Bundesminister eine Verordnung nach § 2e Abs 1a erlässt; welche Dienststelle Personalstelle ist, folgt aus Verordnungen und wird hier nicht beantwortet
@nicht-modelliert 10008115/p79a/abs2/satz1: Weitergeltung der Verordnungen nach § 2e Abs 1 (Fassung 2002); Folge für Personalstellen, die hier nicht ermittelt werden
@nicht-modelliert 10008115/p79a/abs2/satz2: Änderungen dieser Verordnungen brauchen das Einvernehmen mit der Bundeskanzlerin oder dem Bundeskanzler; Verfahren zwischen Ressorts
@nicht-modelliert 10008115/p79a/abs3: Weitergeltung der Verordnungen nach § 2e Abs 1 (Fassung 2010)
@nicht-modelliert 10008115/p81a: Übergang für Vorschüsse, um die vor oder ab 1. Jänner 2003 angesucht wird; Anträge davor sind über 24 Jahre alt, für heutige Anträge gilt § 25 (`VBG.Dienstverhinderung`)
@nicht-modelliert 10008115/p95a: Einmalzahlung von 175 Euro im Mai 2008 (samt Aliquotierung und Kranken- oder Wochengeld); ein abgeschlossener Auszahlungsmonat, ob noch offene Ansprüche verjährt sind (§ 18a), ist nicht beurteilt
@nicht-modelliert 10008115/p96b/t1/satz1: Weiterverrechnung der Ausgleichstaxe nach dem Behinderteneinstellungsgesetz innerhalb des Bundeshaushalts; ohne Rechtsfolge für Bedienstete
@nicht-modelliert 10008115/p96b/t1/satz2: Satz 1 gilt abweichend von § 1 für alle vertraglich Bediensteten des Bundes; folgt der Weiterverrechnung
@nicht-modelliert 10008115/p95/abs3: Ermächtigung der Bundesregierung, durch Verordnung Teuerungszulagen in Hundertsätzen festzusetzen (eine solche Verordnung wurde nicht gesucht)
@nicht-modelliert 10008115/p95/abs4: Teuerungszulagen teilen das rechtliche Schicksal des Bezugsteils, zu dem sie gewährt werden; ohne Rechnung
@nicht-modelliert 10008115/p97: Auslegungsregel: Verweise auf andere Bundesgesetze gelten in der jeweils geltenden Fassung, sofern nicht ausdrücklich anderes angeordnet ist; die Module rechnen mit der heutigen Fassung
@nicht-modelliert 10008115/p98: Vollziehungsklausel
@nicht-modelliert 10008115/p99/abs1: Inkrafttreten 1948, abgeschlossen
@nicht-modelliert 10008115/p99/abs3: Verordnungen ab Kundmachung erlassbar, Wirksamkeit frühestens mit der Ermächtigung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95, 97, 97a, 98, 99 VBG (Erhöhung der Sonderentgelte, Verträge nach anderen Bestimmungen, Mitwirkungsbefugnisse) | `vbg_sonderentgelt_erhoehung_nur_altvertraege`

namespace AustrianLawLean.VBG.Schlussbestimmungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GehG.Bezuege (rundeKaufm)
open AustrianLawLean.VBG.Geltung (Anwendung)

/-- § 95 Abs 1: Wird das Sonderentgelt eines Sondervertrags ab 1. Juli 2026 erhöht? Nur für Sonderverträge nach § 36, geschlossen vor diesem Tag; sonst
    regelt der Absatz nichts (`offen`). `nichtSchonAusVertrag`: die Erhöhung ergibt sich nicht bereits aus dem Vertrag (Z 1); `keineAnderenAnlaesse`: im
    Vertrag nicht an andere Anlassfälle als Bezugserhöhungen oder Teuerungsabgeltungen geknüpft (Z 2).
    @key 10008115/p95/abs1/satz1 @key 10008115/p95/abs1/z1 @key 10008115/p95/abs1/z2 -/
def erhoehung95 (sondervertragNach36 : Bool) (abgeschlossen : Datum) (nichtSchonAusVertrag keineAnderenAnlaesse : Bool) : Wertung :=
  if !(sondervertragNach36 && Datum.lt abgeschlossen ⟨2026, 7, 1⟩) then .offen
  else if nichtSchonAusVertrag && keineAnderenAnlaesse then .ja
  else if nichtSchonAusVertrag || keineAnderenAnlaesse then .offen
  else .nein

/-- § 95 Abs 1: Neues Sonderentgelt bei Vollbeschäftigung in Cent, um 3,3 % erhöht.
    @key 10008115/p95/abs1/satz1 -/
def sonderentgeltNeu (alt : Nat) : Nat := rundeKaufm (alt * 1033) 1000

/-- § 95 Abs 2: Teilbeschäftigte: Sonderentgelt bei Vollbeschäftigung (`vollAlt`) erhöhen und davon den Teil nach dem Beschäftigungsausmaß (`teil` von
    `voll`) nehmen. `none`: unmögliches Ausmaß.
    @key 10008115/p95/abs2/satz1 @key 10008115/p95/abs2/satz2 @key 10008115/p95/abs2/satz3 @key 10008115/p95/abs2/satz4 -/
def sonderentgeltNeuTeilzeit (vollAlt teil voll : Nat) : Option Nat :=
  if voll = 0 || voll < teil then none else some (rundeKaufm (vollAlt * 1033 * teil) (1000 * voll))

/-- Befund: Nach § 95 Abs 1 erhöht wird nur bei einem Sondervertrag nach § 36, der vor dem 1. Juli 2026 geschlossen wurde. -/
theorem vbg_sonderentgelt_erhoehung_nur_altvertraege (s : Bool) (d : Datum) (a b : Bool) (h : erhoehung95 s d a b = .ja) :
    s = true ∧ Datum.lt d ⟨2026, 7, 1⟩ = true ∧ a = true ∧ b = true := by
  unfold erhoehung95 at h
  cases s <;> cases a <;> cases b <;> cases hd : Datum.lt d ⟨2026, 7, 1⟩ <;> simp [hd] at h ⊢

example : erhoehung95 true ⟨2026, 6, 30⟩ true true = .ja ∧ erhoehung95 true ⟨2026, 7, 1⟩ true true = .offen ∧
    erhoehung95 false ⟨2026, 1, 1⟩ true true = .offen ∧ erhoehung95 true ⟨2026, 1, 1⟩ false false = .nein ∧
    erhoehung95 true ⟨2026, 1, 1⟩ true false = .offen ∧ erhoehung95 true ⟨2026, 1, 1⟩ false true = .offen ∧
    sonderentgeltNeu 500000 = 516500 ∧ sonderentgeltNeu 100 = 103 ∧ sonderentgeltNeu 150 = 155 ∧
    sonderentgeltNeuTeilzeit 500000 20 40 = some 258250 ∧ sonderentgeltNeuTeilzeit 500000 40 40 = some 516500 ∧ sonderentgeltNeuTeilzeit 500000 10 40 = some 129125 ∧
    sonderentgeltNeuTeilzeit 500000 41 40 = none ∧ sonderentgeltNeuTeilzeit 500000 0 0 = none := by decide

/-- § 99 Abs 2: Dürfen im Anwendungsbereich des VBG Dienstverträge nach anderen Bestimmungen geschlossen werden? Nein, wo das VBG anwendbar ist;
    sonst regelt der Absatz nichts (`none`).
    @key 10008115/p99/abs2 -/
def anderesRechtZulaessig (a : Anwendung) : Option Bool :=
  if a = .anwendbar then some false else none

example : anderesRechtZulaessig .anwendbar = some false ∧ anderesRechtZulaessig .demSinneNach = none ∧
    anderesRechtZulaessig .verwaltungspraktikum = none ∧ anderesRechtZulaessig .nichtGeregelt = none := by decide

/-- Die Organe des § 97a. -/
inductive Organ where
  | bundespraesidentin
  | praesidentNationalrat
  | praesidentVfgh
  | praesidentVwgh
  | praesidentRechnungshof
  | vorsitzVolksanwaltschaft
  | andere
  deriving DecidableEq, Repr

/-- § 97a: Beziehen sich Mitwirkungsbefugnisse der Bundesregierung oder des Bundeskanzlers, die das VBG bei Rechtsakten anderer Stellen vorsieht, auf
    Rechtsakte dieser Stelle? Bei den genannten Organen nein; bei anderen hängt es von der einzelnen Bestimmung ab (`offen`).
    @key 10008115/p97a/t1 -/
def mitwirkungBezogen : Organ → Wertung
  | .andere => .offen
  | _ => .nein

example : mitwirkungBezogen .bundespraesidentin = .nein ∧ mitwirkungBezogen .praesidentNationalrat = .nein ∧ mitwirkungBezogen .praesidentVfgh = .nein ∧
    mitwirkungBezogen .praesidentVwgh = .nein ∧ mitwirkungBezogen .praesidentRechnungshof = .nein ∧ mitwirkungBezogen .vorsitzVolksanwaltschaft = .nein ∧
    mitwirkungBezogen .andere = .offen := by decide

end AustrianLawLean.VBG.Schlussbestimmungen
