import AustrianLawLean.FLAG.Dienstgeberbeitrag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausnahmen der Beitragsgrundlage des Dienstgeberbeitrags (§ 41 Abs 3, 4 und 6 FLAG 1967)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, Gesetzesnummer 10008220: § 41 (`NOR40283073`, BGBl. I Nr. 139/2026). Die
Kalenderjahre 2025 und 2026 rechnet das Modell mit der Vorfassung `NOR40279689` (Freigrenze, Satz 3,7 %). Die Vorfassung
`NOR40259144` (Stand 1. Jänner 2024) enthält Abs 4 lit a bis j gleichlautend.

Zitate:
* **§ 41 Abs 3 Satz 1:** „Der Beitrag des Dienstgebers ist von der Summe der Arbeitslöhne zu berechnen, die jeweils in einem
  Kalendermonat an die im Abs. 1 genannten Dienstnehmer gewährt worden sind, gleichgültig, ob die Arbeitslöhne beim Empfänger
  der Einkommensteuer unterliegen oder nicht (Beitragsgrundlage).“
* **§ 41 Abs 4 lit a bis c:** „a) Ruhe- und Versorgungsbezüge, b) die im § 67 Abs. 3 und 6 des Einkommensteuergesetzes 1988
  genannten Bezüge, c) die in § 3 Abs. 1 Z 11 und Z 13 bis 21 des Einkommensteuergesetzes 1988 genannten Bezüge sowie 60% der
  in § 3 Abs. 1 Z 10 des Einkommensteuergesetzes 1988 genannten laufenden Bezüge“
* **§ 41 Abs 4 lit d bis j (Teil):** „die für eine ehemalige Tätigkeit im Sinne des § 22 Z 2“, „Arbeitslöhne, die an
  Dienstnehmer gewährt werden, die als begünstigte Personen gemäß den Vorschriften des Behinderteneinstellungsgesetzes
  beschäftigt werden“, „h) die in § 124b Z 408 lit. a des Einkommensteuergesetzes 1988 genannten Zulagen und Bonuszahlungen“,
  „j) die in § 124b Z 447 lit. a des Einkommensteuergesetzes 1988 genannten Zulagen und Bonuszahlungen (Mitarbeiterprämie)“
* **§ 41 Abs 4 letzter Satz, Vorfassung bis 31. Dezember 2026** (`NOR40279689`): „Übersteigt die Beitragsgrundlage in einem Kalendermonat nicht den Betrag von 1 460 €, so
  verringert sie sich um 1 095 €.“
* **§ 41 Abs 6:** „Der Dienstgeberbeitrag wird nach Maßgabe des Bundesgesetzes, mit dem die Neugründung von Betrieben gefördert
  wird, BGBl. I Nr. 106/1999, nicht erhoben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Lit i und j (BGBl. I Nr. 200/2023) gelten erstmals ab dem Kalenderjahr 2024 (§ 55 Abs 64). `beitragCent` gibt für Jahre vor
2025 `none`: In den Kalenderjahren 2023 und 2024 galt daneben § 41 Abs 5a (3,7 % statt 3,9 %, soweit in einer lohngestaltenden
Vorschrift festgelegt), und die früheren Fassungen der Ausnahmen (etwa lit c, § 55 Abs 18) sind nicht nachgebildet. Lit f gilt bis Dezember
2027 (§ 55 Abs 72 Z 2). Der Beitragssatz ist 3,7 % (2025, 2026), 3,615 % (2027), 2,615 % (2028, 2029) und 2,7 % ab 2030
(`Dienstgeberbeitrag.satzAbs5Pcm`).

## Rechtsprechung

Abfrage: `ris.py judikatur "FamLAG 1967 §41 Abs4" --gericht Vwgh`: 17 Treffer, 10 gelesen (nur Rechtssätze).

* **Lit e:** nur unselbständig Beschäftigte, nicht der wesentlich beteiligte Gesellschafter-Geschäftsführer (VwGH 18. 7. 2001,
  `ECLI:AT:VWGH:2001:2001130089.X01`; 29. 3. 2012, `ECLI:AT:VWGH:2012:2011150128.X01`). Satz `selbstaendig_nicht_befreit`.
* **Lit b:** Bezüge nach § 67 Abs 6 EStG 1988 fallen bei oder nach Beendigung des Dienstverhältnisses an; auf die begünstigte
  Besteuerung kommt es nicht an (VwGH 1. 9. 2015, `ECLI:AT:VWGH:2015:2012150122.X02`; 25. 7. 2018,
  `ECLI:AT:VWGH:2018:RO2017130006.J01`).
* **Lit a:** Eine Karenzentschädigung für ein Wettbewerbsverbot ist kein Ruhe- oder Versorgungsbezug (VwGH 22. 11. 2018,
  `ECLI:AT:VWGH:2018:RO2017150042.J03`).
* **Lit c:** Was den steuerfreien Betrag übersteigt, ist gewöhnlicher Arbeitslohn (VwGH 19. 12. 2013,
  `ECLI:AT:VWGH:2013:2011150158.X03`).

## Befunde

* **Bis 2026 gilt die Freigrenze für die Summe des Betriebs, nicht je Person (`zwei_dienstnehmer_kein_freibetrag`):** Abs 3 nimmt die
  Summe aller Arbeitslöhne eines Monats, und die Freigrenze von 1 460 € misst diese Beitragsgrundlage. Zwei Gehälter von je
  1 000 € ergeben 2 000 € und damit keinen Abzug.
* **Bis 2026 konnte ein ausgenommener Bezug den Beitrag stärker senken als sein Anteil (`ausnahme_unter_die_freigrenze`):** Bringt eine
  Ausnahme die Grundlage unter die Freigrenze, fällt zusätzlich der Abzug von 1 095 € an.

## Nicht modelliert

* Ob ein Bezug unter die genannten Vorschriften des EStG 1988 oder des § 124b fällt (einschließlich deren Höchstbeträge und
  Zeiträume): Der Bestandteil ist Eingabe.
* § 41 Abs 6: Die Voraussetzungen des NeuFöG sind eine Wertung. § 41 Abs 7 (Bundesbahnen: die Steuerbefreiung ist nicht
  anzuwenden) ohne eigene Rechnung. Entsendung ins Ausland (Abs 1) und Fälligkeit (§ 43).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41 Abs 3, 4 und 6 FLAG 1967 | `zwei_dienstnehmer_kein_freibetrag`, `ausnahme_unter_die_freigrenze`, `beguenstigt_zaehlt_nicht`

namespace AustrianLawLean.FLAG.BeitragsAusnahmen

open AustrianLawLean.Grundlagen.Wertung

/-- Die Arten von Bezügen nach § 41 Abs 4. -/
inductive Art where
  /-- Arbeitslohn ohne Ausnahme. -/
  | lohn
  /-- Lit a: Ruhe- und Versorgungsbezüge. Nicht: eine Karenzentschädigung für ein Wettbewerbsverbot (VwGH Ro 2017/15/0042). -/
  | ruheVersorgung
  /-- Lit b: Bezüge nach § 67 Abs 3 und 6 EStG 1988; nach Abs 6 nur sonstige Bezüge bei oder nach Beendigung des
      Dienstverhältnisses, begünstigt besteuert oder nicht (VwGH Ro 2017/13/0006). -/
  | paragraf67
  /-- Lit c erster Teil: Bezüge nach § 3 Abs 1 Z 11 und Z 13 bis 21 EStG 1988. Was einen dort genannten Höchstbetrag
      übersteigt, ist als `lohn` einzugeben (VwGH 2011/15/0158). -/
  | befreitZ11undZ13bis21
  /-- Lit c zweiter Teil: laufende Bezüge nach § 3 Abs 1 Z 10 EStG 1988 (zu 60 % ausgenommen). -/
  | auslandstaetigkeitZ10
  /-- Lit d: Vergütungen für eine ehemalige Tätigkeit nach § 22 Z 2 EStG 1988. -/
  | ehemaligeTaetigkeit
  /-- Lit g: COVID-19-Zulagen (§ 124b Z 350 lit a). -/
  | covidPraemie
  /-- Lit h: Teuerungsprämie (§ 124b Z 408 lit a). -/
  | teuerungspraemie
  /-- Lit i: geldwerter Vorteil der Start-up-Mitarbeiterbeteiligung (§ 67a Abs 4 Z 2). -/
  | startUpVorteil
  /-- Lit j: Mitarbeiterprämie (§ 124b Z 447 lit a). -/
  | mitarbeiterpraemie
  deriving DecidableEq, Repr

/-- Prozent eines Bezugs, die zur Beitragsgrundlage gehören.

    @key 10008220/p41/abs4/lita
    @key 10008220/p41/abs4/litb
    @key 10008220/p41/abs4/litc
    @key 10008220/p41/abs4/litd
    @key 10008220/p41/abs4/litg
    @key 10008220/p41/abs4/lith
    @key 10008220/p41/abs4/liti
    @key 10008220/p41/abs4/litj -/
def prozent : Art → Nat
  | .lohn => 100
  | .auslandstaetigkeitZ10 => 40
  | .ruheVersorgung | .paragraf67 | .befreitZ11undZ13bis21 | .ehemaligeTaetigkeit | .covidPraemie | .teuerungspraemie
  | .startUpVorteil | .mitarbeiterpraemie => 0

/-- Ein Dienstnehmer in einem Kalendermonat mit seinen Bezügen in Cent. -/
structure Dienstnehmer where
  bezuege : List (Art × Nat)
  /-- Lit e: als begünstigte Person nach dem Behinderteneinstellungsgesetz beschäftigt. -/
  beguenstigt : Bool
  /-- Lit f: Arbeitslohn ab dem Monat nach der Vollendung des 60. Lebensjahres. -/
  ueber60 : Bool
  /-- Unselbständig beschäftigt. Lit e erfasst nach dem VwGH nur solche Personen, nicht den wesentlich beteiligten
      Gesellschafter-Geschäftsführer. -/
  unselbstaendig : Bool

/-- § 41 Abs 3 und 4 lit a bis j (ohne Freigrenze): der in Cent mal hundert angegebene Anteil eines Dienstnehmers an der
    Beitragsgrundlage. Lit e nimmt den ganzen Arbeitslohn unselbständig Beschäftigter aus; lit f nur bis Ende 2027.

    @key 10008220/p41/abs4/lite
    @key 10008220/p41/abs4/litf -/
def anteilHundertstel (jahr : Nat) (d : Dienstnehmer) : Nat :=
  if (d.beguenstigt && d.unselbstaendig) || (d.ueber60 && decide (jahr < 2028)) then 0
  else (d.bezuege.map fun (a, c) => prozent a * c).sum

/-- Die Beitragsgrundlage eines Monats vor der Freigrenze, in Cent: die Summe über alle Dienstnehmer, auf volle Cent
    abgerundet.

    @key 10008220/p41/abs3/satz1 -/
def grundlageRoh (jahr : Nat) (ds : List Dienstnehmer) : Nat :=
  (ds.map (anteilHundertstel jahr)).sum / 100

/-- § 41 Abs 4 letzter Satz, Abs 5 und 6: Der Dienstgeberbeitrag eines Monats in Cent. `neugruendung` ist die Wertung, ob nach
    dem NeuFöG nicht erhoben wird. `none`, wenn sie offen ist und es darauf ankommt, oder für Jahre vor 2025 (§ 41 Abs 5a).

    @key 10008220/p41/abs6 -/
def beitragCent (jahr : Nat) (ds : List Dienstnehmer) (neugruendung : Wertung) : Option Nat :=
  if jahr < 2025 then none
  else match neugruendung with
    | .ja => some 0
    | .nein => some (Dienstgeberbeitrag.grundlage jahr (grundlageRoh jahr ds) * Dienstgeberbeitrag.satzAbs5Pcm jahr / 100000)
    | .offen =>
      if Dienstgeberbeitrag.grundlage jahr (grundlageRoh jahr ds) * Dienstgeberbeitrag.satzAbs5Pcm jahr / 100000 = 0 then some 0
      else none

/-! ## Sätze -/

/-- Grenzen des Monatsbeitrags: Rundung auf Cent (abgerundet), offene Neugründung nur bei Beitrag null ohne Bedeutung, erstes
    gerechnetes Jahr 2025. -/
example : beitragCent 2027 [⟨[(.lohn, 100000000)], false, false, false⟩] .nein = some 3615000
    ∧ beitragCent 2027 [⟨[(.lohn, 27)], false, false, false⟩] .offen = some 0
    ∧ beitragCent 2027 [⟨[(.lohn, 28)], false, false, false⟩] .offen = none
    ∧ beitragCent 2025 [] .nein = some 0 ∧ beitragCent 2024 [] .nein = none := by decide

/-- Die Grundlage setzt sich aus den Anteilen der Dienstnehmer zusammen: Wer eine Gruppe in zwei teilt, erhält vor dem Runden
    dieselbe Summe. -/
theorem anteile_append (jahr : Nat) (a b : List Dienstnehmer) :
    ((a ++ b).map (anteilHundertstel jahr)).sum =
      (a.map (anteilHundertstel jahr)).sum + (b.map (anteilHundertstel jahr)).sum := by
  simp

/-- Begünstigte Behinderte zählen nicht, wie viel sie auch verdienen. -/
theorem beguenstigt_zaehlt_nicht (jahr : Nat) (b : List (Art × Nat)) (u : Bool) :
    anteilHundertstel jahr ⟨b, true, u, true⟩ = 0 := by
  simp [anteilHundertstel]

/-- Rechtsprechung (VwGH, `ECLI:AT:VWGH:2012:2011150128.X01`): Wer nicht unselbständig beschäftigt ist, ist nicht nach lit e
    ausgenommen, auch wenn er zum begünstigten Personenkreis gehört. -/
theorem selbstaendig_nicht_befreit (jahr c : Nat) : anteilHundertstel jahr ⟨[(.lohn, c)], true, false, false⟩ = 100 * c := by
  simp [anteilHundertstel, prozent]

example : anteilHundertstel 2026 ⟨[(.lohn, 400000)], true, false, false⟩ = 40000000 := selbstaendig_nicht_befreit _ _

/-- Zwei Dienstnehmer mit je 1 000 € Lohn: die Grundlage ist 2 000 € und wird nicht um 1 095 € verringert; mit nur einem
    wäre sie 0 (Abzug unter der Freigrenze). Beitrag 2026: 74 € gegen 0. -/
theorem zwei_dienstnehmer_kein_freibetrag :
    let d : Dienstnehmer := ⟨[(.lohn, 100000)], false, false, true⟩
    beitragCent 2026 [d] .nein = some 0 ∧ beitragCent 2026 [d, d] .nein = some 7400 := by
  decide

/-- 1 500 € Lohn, davon 100 € Auslandsbezüge statt Lohn: Die Grundlage sinkt von 1 500 € auf 1 440 € (60 % von 100 € sind
    ausgenommen) und fällt unter die Freigrenze; statt 55,50 € sind 12,76 € zu zahlen. -/
theorem ausnahme_unter_die_freigrenze :
    beitragCent 2026 [⟨[(.lohn, 150000)], false, false, true⟩] .nein = some 5550 ∧
    beitragCent 2026 [⟨[(.lohn, 140000), (.auslandstaetigkeitZ10, 10000)], false, false, true⟩] .nein = some 1276 := by
  decide

/-! ## Beispiele -/

example : beitragCent 2024 [] .nein = none ∧ beitragCent 2026 [] .nein = some 0 := by decide
example : beitragCent 2026 [⟨[(.lohn, 400000)], false, false, true⟩] .ja = some 0 ∧
    beitragCent 2026 [⟨[(.lohn, 400000)], false, false, true⟩] .offen = none := by decide
/-- Lit f bis 2027: im Jahr 2027 kein Beitrag, im Jahr 2028 der volle Beitrag zum Satz von 2,615 %. -/
example : beitragCent 2027 [⟨[(.lohn, 400000)], false, true, true⟩] .nein = some 0 ∧
    beitragCent 2028 [⟨[(.lohn, 400000)], false, true, true⟩] .nein = some 10460 := by decide
/-- Ab 2027 ohne Freigrenze: Ein ausgenommener Bezug senkt den Beitrag nur um seinen Anteil (1 500 € und 1 440 € Grundlage zu 3,615 %). -/
example : beitragCent 2027 [⟨[(.lohn, 150000)], false, false, true⟩] .nein = some 5422 ∧
    beitragCent 2027 [⟨[(.lohn, 140000), (.auslandstaetigkeitZ10, 10000)], false, false, true⟩] .nein = some 5205 := by decide
example : prozent .ruheVersorgung = 0 ∧ prozent .paragraf67 = 0 ∧ prozent .befreitZ11undZ13bis21 = 0 ∧
    prozent .auslandstaetigkeitZ10 = 40 ∧ prozent .ehemaligeTaetigkeit = 0 ∧ prozent .covidPraemie = 0 ∧
    prozent .teuerungspraemie = 0 ∧ prozent .startUpVorteil = 0 ∧ prozent .mitarbeiterpraemie = 0 := by decide

end AustrianLawLean.FLAG.BeitragsAusnahmen
