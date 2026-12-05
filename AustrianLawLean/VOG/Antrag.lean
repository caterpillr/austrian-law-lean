import AustrianLawLean.VOG.Leistungen

/-!
# Antragsfrist und Beginn der Leistungen (§ 10 Abs 1 und 1a VOG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Verbrechensopfergesetz § 10
(`NOR40218028`).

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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VOG §10" --gericht Vwgh` (5. 12. 2026): 3 Treffer, alle gelesen.
* **VwGH Ra 2024/11/0181 (ECLI:AT:VWGH:2025:RA2024110181.L01):** „Bei der Pauschalentschädigung für
  Schmerzengeld iSd § 2 Z 10 VOG 1972 handelt es sich, wie bei den anderen Hilfeleistungen nach dem VOG
  1972, um einen verschuldensunabhängigen Schadenersatzanspruch aus der Übernahme eines fremden Risikos
  und somit um ein ‚civil right‘ iSd Art. 6 Abs. 1 MRK.“ (Stammrechtssatz Ra 2020/11/0034, hier ohne
  Bezugnahme auf die Pauschalentschädigung).
* Ra 2021/11/0187 und Ra 2017/11/0292 betreffen das Ruhen der Pflegezulage nach § 10 Abs 4; sie sind nicht
  modelliert. Keine Rechtsprechung des VwGH zur Dreijahresfrist des Abs 1 und zu Abs 1a gefunden.

## Befunde

* **Verspätung kostet Rückwirkung (`verspaetung_kostet_rueckwirkung`):** Wer bei Verdienstentgang binnen
  drei Jahren beantragt, bekommt ihn ab dem Monat, in dem die Voraussetzungen erfüllt sind; wer später
  beantragt, erst ab dem Monat nach dem Antrag. Ein fristgerechter Antrag beginnt nie später als ein
  verspäteter (wenn die Voraussetzungen schon vor dem Antrag vorlagen).
* **Heilfürsorge und Verdienstentgang geregelt, Pauschale und Bestattungskosten nicht geregelt
  (`verspaeteter_antrag_pauschale_nicht_geregelt`):** Satz 2 nennt § 2 Z 1, 2, 3 bis 7 und 9. Für Z 2a
  (Krisenintervention), Z 8 (Bestattungskosten) und Z 10 (Pauschalentschädigung) sagt er nichts; das
  Modell gibt dort bei verspätetem Antrag `nichtGeregelt` aus und nicht „kein Anspruch“. **Lesart** (ohne
  Rechtsprechung): Weil Abs 1a eigens eine längere Frist für minderjährige Opfer einführt, ist die
  Dreijahresfrist für die Pauschale eine echte Frist. Das Modell sagt das nicht aus.
* **Minderjährige (`minderjaehrige_pauschale_nach_strafverfahren`):** Wer bei der Tat minderjährig war,
  kann die Pauschale noch binnen drei Jahren nach dem rechtskräftigen Ende des Strafverfahrens
  beantragen, aber nur, wenn Urteil oder Gutachten die schwere Körperverletzung ausdrücklich bestätigt.

**Annahmen:** (1) Zeitpunkte sind ganze Monate seit einem Bezugspunkt; „binnen drei Jahren“ heißt im
Modell höchstens 36 Monate nach dem Monat der Verletzung. Die tagesgenaue Berechnung (Beginn des
Fristlaufs, § 32 AVG) ist nicht modelliert. (2) Der Monat, in dem die Voraussetzungen erfüllt sind, ist
ein Parameter. (3) Bei der Pauschale als einmaliger Leistung bedeutet „ab Monat“ nur, dass sie zusteht.

## Nicht modelliert

* Anträge nach § 4 Abs 5 (Krisenintervention, keine Frist), Entscheidung von Amts wegen über die
  einkommensabhängige Zusatzleistung (Satz 3), Ende und Ruhen der Hilfe (Abs 2 und 4), Anzeige- und
  Ersatzpflicht (Abs 3 mit Heeresversorgungsgesetz).
* Zuständigkeit und Verfahren (§ 9: Bundesamt für Soziales und Behindertenwesen; die Fassung ab
  1. September 2026 ändert nur Abs 4a), Wiedereinsetzung, Weiterleitung eines Antrags bei unzuständiger
  Stelle (§ 9 Abs 1), Fristhemmung.
* Die Frist bei Tod (§ 1 Abs 4): im Modell gilt für „Ereignis“ der Monat der Verletzung oder des Todes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VOG.Antrag

open Leistungen

/-- Ergebnis für den Beginn einer Leistung. -/
inductive Beginn where
  /-- Die Leistung wird ab diesem Monat erbracht. -/
  | abMonat (monat : Nat)
  /-- Das Gesetz sagt nichts über den Beginn (oder die Leistung) bei diesem Antrag. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Satz 1: Antrag „binnen drei Jahren“, im Modell höchstens 36 Monate nach dem Monat der
    Körperverletzung (§ 1 Abs 1) oder des Todes (§ 1 Abs 4). -/
def binnenDreiJahren (monatEreignis monatAntrag : Nat) : Bool :=
  decide (monatAntrag ≤ monatEreignis + 36)

/-- § 10 Abs 1 Satz 2: Die Leistungen, die bei verspätetem Antrag zu erbringen sind: § 2 Z 1, 2, 3 bis 7
    und 9. -/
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
  /-- § 10 Abs 1a: bei der Tat minderjährig. -/
  minderjaehrigBeiTat : Bool := false
  /-- § 10 Abs 1a: Monat der rechtskräftigen Beendigung oder Einstellung des Strafverfahrens. -/
  monatEndeStrafverfahren : Option Nat := none
  /-- § 10 Abs 1a Satz 2: schwere Körperverletzung im Strafurteil oder Gutachten ausdrücklich
      bestätigt. -/
  schwereBestaetigt : Bool := false
  deriving DecidableEq, Repr

/-- § 10 Abs 1a: Die Pauschale (Z 10) eines bei der Tat Minderjährigen mit Antrag binnen drei Jahren nach
    dem Ende des Strafverfahrens und ausdrücklicher Bestätigung der schweren Körperverletzung. -/
def abs1aErfuellt (a : Antrag) : Bool :=
  a.leistung == .pauschalentschaedigung && a.minderjaehrigBeiTat && a.schwereBestaetigt &&
    match a.monatEndeStrafverfahren with
    | some e => decide (a.monatAntrag ≤ e + 36)
    | none => false

/-- Beginn der Leistung nach § 10 Abs 1 und 1a. -/
def beginn (a : Antrag) : Beginn :=
  if binnenDreiJahren a.monatEreignis a.monatAntrag then .abMonat a.monatVoraussetzungen
  else if abs1aErfuellt a then .abMonat a.monatVoraussetzungen
  else if beiVerspaetungZuErbringen a.leistung then .abMonat (a.monatAntrag + 1)
  else .nichtGeregelt

/-- Beispiele: Verdienstentgang, Verletzung im Monat 0, Voraussetzungen im Monat 2: rechtzeitiger Antrag
    im Monat 30 beginnt im Monat 2; Antrag im Monat 40 im Monat 41; die Pauschale bei Antrag im Monat 40
    ist nicht geregelt, mit Abs 1a (minderjährig, Strafverfahren im Monat 30 beendet, bestätigt) beginnt
    sie. -/
theorem beispiele_beginn :
    beginn { leistung := .verdienstentgang, monatEreignis := 0, monatAntrag := 30,
             monatVoraussetzungen := 2 } = .abMonat 2 ∧
    beginn { leistung := .verdienstentgang, monatEreignis := 0, monatAntrag := 36,
             monatVoraussetzungen := 2 } = .abMonat 2 ∧
    beginn { leistung := .verdienstentgang, monatEreignis := 0, monatAntrag := 40,
             monatVoraussetzungen := 2 } = .abMonat 41 ∧
    beginn { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 40,
             monatVoraussetzungen := 2 } = .nichtGeregelt ∧
    beginn { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 40,
             monatVoraussetzungen := 2, minderjaehrigBeiTat := true,
             monatEndeStrafverfahren := some 30, schwereBestaetigt := true } = .abMonat 2 ∧
    beginn { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 40,
             monatVoraussetzungen := 2, minderjaehrigBeiTat := true,
             monatEndeStrafverfahren := some 30, schwereBestaetigt := false } = .nichtGeregelt ∧
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 60,
             monatVoraussetzungen := 0 } = .abMonat 61 := by
  decide

/-- Befund (§ 10 Abs 1): Ein fristgerechter Antrag beginnt nie später als ein verspäteter, wenn die
    Voraussetzungen schon vor dem Antrag vorlagen; verspätet beginnt die Leistung erst im Monat nach
    dem Antrag. -/
theorem verspaetung_kostet_rueckwirkung (l : Leistung) (hl : beiVerspaetungZuErbringen l = true)
    (e vor frueh spaet : Nat) (hv : vor ≤ frueh) (hf : frueh ≤ e + 36) (hs : e + 36 < spaet) :
    ∃ b b', beginn { leistung := l, monatEreignis := e, monatAntrag := frueh, monatVoraussetzungen := vor }
        = .abMonat b ∧
      beginn { leistung := l, monatEreignis := e, monatAntrag := spaet, monatVoraussetzungen := vor }
        = .abMonat b' ∧ b ≤ b' ∧ b' = spaet + 1 := by
  refine ⟨vor, spaet + 1, ?_, ?_, ?_, rfl⟩
  · simp [beginn, binnenDreiJahren, hf]
  · have h1 : ¬ (spaet ≤ e + 36) := by omega
    simp [beginn, binnenDreiJahren, h1, abs1aErfuellt, hl]
  · omega

/-- Befund (§ 10 Abs 1 Satz 2): Bei verspätetem Antrag ist die Pauschalentschädigung (Z 10) im Modell
    `nichtGeregelt`, sofern nicht Abs 1a erfüllt ist; ebenso Krisenintervention und Bestattungskosten. -/
theorem verspaeteter_antrag_pauschale_nicht_geregelt (a : Antrag)
    (h : binnenDreiJahren a.monatEreignis a.monatAntrag = false) (hp : a.leistung = .pauschalentschaedigung)
    (h1a : abs1aErfuellt a = false) : beginn a = .nichtGeregelt := by
  simp [beginn, h, h1a, hp, beiVerspaetungZuErbringen]

/-- Befund (§ 10 Abs 1a): Mit der Voraussetzung des Abs 1a kommt die Pauschale auch nach mehr als drei
    Jahren seit der Tat, sofern der Antrag binnen drei Jahren nach Ende des Strafverfahrens kommt. -/
theorem minderjaehrige_pauschale_nach_strafverfahren (a : Antrag)
    (hl : a.leistung = .pauschalentschaedigung) (hm : a.minderjaehrigBeiTat = true)
    (hb : a.schwereBestaetigt = true) (e : Nat) (he : a.monatEndeStrafverfahren = some e)
    (hfrist : a.monatAntrag ≤ e + 36) : beginn a = .abMonat a.monatVoraussetzungen := by
  have h1a : abs1aErfuellt a = true := by simp [abs1aErfuellt, hl, hm, hb, he, hfrist]
  simp [beginn, h1a]

end AustrianLawLean.VOG.Antrag
