import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Kinderbildungs- und -betreuungsgesetz 2019: Besuchspflicht (§ 22)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001217, Fassung ab 1. 5. 2026 (LSB40030582; LGBl. Nr. 57/2019,
zuletzt geändert durch LGBl. Nr. 31/2026), abgerufen am 25. 12. 2026, CC BY 4.0. Gekürzte Stellen sind mit „[…]“
markiert.

§ 22 Abs 1, Dokumentnummer LSB40030582: „Kinder mit einem Hauptwohnsitz im Land Salzburg, die bis zum 31. August eines
Kalenderjahres das fünfte Lebensjahr vollendet haben, sind unbeschadet des Abs 5 zum Besuch einer geeigneten
institutionellen Einrichtung verpflichtet („Besuchspflicht“; Abs 2).“

§ 22 Abs 3, Dokumentnummer LSB40030582: „Die Besuchspflicht beginnt mit dem zweiten Montag im September des
Kalenderjahres, in dem das Kind das fünfte Lebensjahr vollendet hat und endet mit Beginn der unmittelbar darauffolgenden
Hauptferien […].“

§ 22 Abs 4, Dokumentnummer LSB40030582: „Die Besuchspflicht besteht im Ausmaß von 20 Stunden an mindestens vier Werktagen
pro Woche.“

§ 22 Abs 5, Dokumentnummer LSB40030582: „Von der Besuchspflicht gemäß Abs 1 sind Kinder, welche die Volksschule vorzeitig
besuchen, befreit.“

§ 22 Abs 6, Dokumentnummer LSB40030582: „Von der Besuchspflicht gemäß Abs 1 können auf begründeten Antrag des/der
Erziehungsberechtigten befreit werden: […]. Der Antrag ist bis Ende Februar vor Beginn der Besuchspflicht schriftlich bei
der Landesregierung einzubringen […].“

## Geltungsbeginn

* LSB40026082 (LGBl. Nr. 51/2022, in Geltung 15. 7. 2022 bis 31. 12. 2025) hat in Abs 1, 3, 4 und 5 denselben Wortlaut wie
  die Fassung ab 1. 5. 2026 (LSB40030582, geltend am 25. 12. 2026). Abs 6 ist nicht verglichen; das Modell führt die
  Befreiung nur als Tatsache.
* Die Fassung dazwischen (LSB40030208, 1. 1. bis 30. 4. 2026) hat in Abs 1, Abs 3 Satz 1, Abs 4, 5 und 6 denselben Wortlaut; nur
  Abs 3 Z 3 verweist auf eine andere Stelle des § 16. Für einen Stichtag vor dem 15. 7. 2022 und für ein Beginnjahr vor 2022
  gibt `pflichtZum` `nichtModelliert`.
* § 83 (LSB40032048, Fassung LGBl. Nr. 109/2026) ändert § 21 Abs 3 und 4 und § 26 Abs 5 (ab 1. 9. 2027). Beides betrifft nicht
  die Besuchspflicht (§ 21: Feststellung inklusiver Entwicklungsbegleitung; § 26: zusätzliches Betreuungspersonal).

## Rechtsprechung

Abgefragt am 25. 12. 2026. Rechtssätze (Norm „Kinderbildungs- und -betreuungsgesetz“): Justiz 0, Vwgh 0, Vfgh 0 Treffer,
Lvwg 2 Rechtssätze des LVwG Oberösterreich zum OÖ KBBG (ECLI:AT:LVWGOB:2019:LVwG.250145.2.Gf.RoK,
ECLI:AT:LVWGOB:2019:LVwG.250144.2.Gf.RoK). Entscheidungstexte: ‚Besuchspflicht Kinderbildungs- und -betreuungsgesetz
Salzburg‘ (Lvwg) 1 Treffer, zur Steiermark (LVwG 41.25-7341/2022); ‚Kinderbildungs- und -betreuungsgesetz Besuchspflicht‘
Vwgh 0, Vfgh 1 Treffer (G75/11, Steiermärkisches Vorgängergesetz). Unter diesen Abfragen ist keine Entscheidung zu
§ 22 Salzburg.

## Lesart

* **Abs 1 bestimmt, wer verpflichtet ist; Abs 3 nur den Beginn.** Abs 1 knüpft an die Vollendung „bis zum 31. August
  eines Kalenderjahres“ an. Wer das nicht erfüllt, ist in diesem Jahr nicht verpflichtet (`pflicht`). Ein am 15. 12. 2020
  geborenes Kind ist danach ab September 2026 besuchspflichtig. **Gegenlesart:** Abs 3 nennt „des Kalenderjahres, in dem das
  Kind das fünfte Lebensjahr vollendet hat“, für dieses Kind 2025 (`beginnNachAbs3`, Satz `sbg_gegenlesart_dezember`); dann
  begänne die Pflicht, bevor Abs 1 erfüllt ist. Ebenso bei Geburt am 1. Januar (Abs 3 nach der Ablaufregel: Vorjahr).
* **Vollendung des Lebensjahres, offen am 1. September.** Nach der Ablaufregel (`Datum.vollendetBisAblauf`, VwGH 95/08/0240,
  dort zu einem anderen Gesetz) hat ein am 1. September geborenes Kind das 5. Lebensjahr mit Ablauf des 31. August vollendet;
  nach der Gegenlesart erst mit dem Geburtstag (VwGH 2601/77, 84/03/0354, ebenfalls zu anderen Gesetzen, siehe
  `Grundlagen/Lebensalter.lean`). Zu § 22 ist unter den Abfragen oben keine Entscheidung, das Modell gibt `offen`
  (wie `OoeKBBG/Kindergartenpflicht.lean`).
* **Umfang als Untergrenze.** „im Ausmaß von 20 Stunden an mindestens vier Werktagen pro Woche“. Das Modell liest vier Werktage
  und 20 Stunden als Untergrenzen: Mehr Stunden oder Tage verletzen die Besuchspflicht nicht. Was ein Werktag ist, ist im Gesetz
  nicht bestimmt; das Modell nimmt die Anzahl der Tage als Eingabe, mehr als sieben sind unmöglich (`offen`).
* **Antragsfrist „Ende Februar“.** Der Antrag geht an die Landesregierung. Das Modell liest das Verwaltungsverfahren nach dem
  AVG: Der letzte Tag des Februars rückt nach § 33 Abs 2 AVG, wenn er frei ist (`antragsfrist`, `Regel.avg33`). 2027 ist der
  28. Februar ein Sonntag, das Ende daher Montag, der 1. März.

## Befunde

* **Am 1. September entscheidet das Gesetz den Beginn nicht.** Ein am 1. 9. 2020 geborenes Kind hat je nach Zählweise 2025 oder
  2026 als Beginn (`offen 2025 2026`); am 31. 8. geboren 2025, am 2. 9. geboren 2026.
* **Vorzeitiger Schulbesuch und Befreiung sind getrennte Tatbestände.** Abs 5 befreit ohne Antrag, Abs 6 nur auf Antrag und
  Bewilligung. Das Modell führt beide als Tatsachen.

## Nicht modelliert

* § 22 Abs 2 (geeignete Einrichtungen mit Förderung der Bildungssprache), Abs 2a (häusliche Erziehung auf Antrag,
  Bescheid der Landesregierung, Rücknahme), Abs 2b (Tageseltern, Anzeige, Untersagung).
* § 22 Abs 3 Satz 2 bis 4 (schulfreie Tage, unbenutzbares Gebäude, Ausschluss nach § 16a Abs 3): nicht gezählt.
* Das Ende der Pflicht (§ 22 Abs 3 Satz 1: Beginn der folgenden Hauptferien).
* § 22 Abs 1 Satz 2 (Information der Eltern durch die Gemeinden im Dezember), § 22 Abs 4 Satz 2 bis 4 (Nachmittag,
  wichtige Gründe für das Fernbleiben).
* § 22 Abs 6 Satz 2 (spätere Antragstellung in begründeten Fällen).
* Gruppengröße, Personal, Betrieb und Strafrahmen stehen in eigenen Modulen (`SbgKBBG.Gruppen`, `SbgKBBG.Personal`,
  `SbgKBBG.Betrieb`).
* Kosten, Folgen eines Verstoßes (§ 23 ff, § 46 ff) und die Übergangsbestimmungen (außer § 82, der nur Höchstzahlen im Sommer 2026 betrifft, nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 SbgKBBG 2019 (Salzburg): Besuchspflicht ab dem zweiten Montag im September, Beginnjahr nach Abs 1, bei Geburt am 1. 9. offen, Umfang, Antragsfrist (Ende Februar, nach AVG verschoben) | `pflicht_alle`, `sbg_grenze_1_september`, `sbg_antragsfrist_wochenende`

namespace AustrianLawLean.SbgKBBG.Besuchspflicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tatsachen, aus denen § 22 Abs 1, 5 und 6 die Besuchspflicht ableitet. Jedes Feld ist Pflicht; es gibt bewusst
keine Voreinstellung. -/
structure Kind where
  /-- Hauptwohnsitz im Land Salzburg (§ 22 Abs 1). -/
  hauptwohnsitzSalzburg : Bool
  /-- Geburtstag des Kindes. -/
  geburt : Datum
  /-- Das Kind besucht die Volksschule vorzeitig (§ 22 Abs 5; befreit ohne Antrag). -/
  vorzeitigVolksschule : Bool
  /-- Die Landesregierung hat die Befreiung auf begründeten Antrag bewilligt (§ 22 Abs 6). -/
  befreitNachAntrag : Bool

/-- Ergebnis der Frage, in welchem Kalenderjahr die Besuchspflicht beginnt. `offen` nennt beide Jahre, zwischen denen die
Zählweisen zur Vollendung des Lebensjahres auseinandergehen (Kopf, Lesart). -/
inductive Pflicht where
  /-- Keine Besuchspflicht: Hauptwohnsitz fehlt, Vorzeitiger Schulbesuch oder bewilligte Befreiung (feststehend). -/
  | nichtPflichtig
  /-- Die Besuchspflicht beginnt im Kalenderjahr `j`. -/
  | beginntIn (j : Nat)
  /-- Die Besuchspflicht beginnt im Jahr `j1` oder im Jahr `j2` (offen: Geburt am 1. September). -/
  | offen (j1 j2 : Nat)
  /-- Für den Stichtag gilt eine Fassung, die dieses Modell nicht erfasst (vor `fassungAb`). -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Das Kalenderjahr, in dem das 5. Lebensjahr nach § 22 Abs 1 („bis zum 31. August“) vollendet ist. Vollendet wird mit Ablauf
des Vortags des Geburtstags (`Datum.vollendetBisAblauf`): Ist das 5. Lebensjahr bis Ablauf des 31. August des Geburtsjahres
plus fünf vollendet, dann dieses Jahr, sonst das folgende. -/
def beginnNachAbs1 (geburt : Datum) : Nat :=
  let letzter := Datum.vortag (Datum.geburtstag geburt 5)
  if Datum.le letzter ⟨letzter.jahr, 8, 31⟩ then letzter.jahr else letzter.jahr + 1

/-- Wie `beginnNachAbs1`, aber nach der Gegenlesart zur Vollendung: erst mit dem fünften Geburtstag (Kopf, Lesart). -/
def beginnNachAbs1Geburtstag (geburt : Datum) : Nat :=
  let g5 := Datum.geburtstag geburt 5
  if Datum.le g5 ⟨g5.jahr, 8, 31⟩ then g5.jahr else g5.jahr + 1

/-- Gegenlesart zu Abs 3 (Kopf): das Kalenderjahr, in dem das Kind das fünfte Lebensjahr vollendet, ohne die Schwelle des
Abs 1 (Ablaufregel; bei Geburt am 1. Januar das Vorjahr). Nicht Grundlage von `pflicht`. -/
def beginnNachAbs3 (geburt : Datum) : Nat :=
  (Datum.vortag (Datum.geburtstag geburt 5)).jahr

/-- Die Besuchspflicht nach § 22 Abs 1, 3, 5 und 6 (Lesart im Kopf: Abs 1 bestimmt, wer verpflichtet ist): ein Beginnjahr, wenn
beide Zählweisen zur Vollendung übereinstimmen, sonst `offen`. Befreite Kinder und Kinder ohne Hauptwohnsitz in Salzburg sind
nicht besuchspflichtig. -/
def pflicht (k : Kind) : Pflicht :=
  if !k.hauptwohnsitzSalzburg || k.vorzeitigVolksschule || k.befreitNachAntrag then .nichtPflichtig
  else if beginnNachAbs1 k.geburt = beginnNachAbs1Geburtstag k.geburt then .beginntIn (beginnNachAbs1 k.geburt)
  else .offen (beginnNachAbs1 k.geburt) (beginnNachAbs1Geburtstag k.geburt)

/-- Beginn der ältesten verglichenen Fassung von § 22 (LSB40026082, in Geltung seit 15. 7. 2022). -/
def fassungAb : Datum := ⟨2022, 7, 15⟩

/-- Die Pflicht am Stichtag `stichtag` (der Tag, an dem die Frage beantwortet wird). `nichtModelliert` vor `fassungAb` und für
ein Beginnjahr vor 2022, sonst `pflicht`. -/
def pflichtZum (stichtag : Datum) (k : Kind) : Pflicht :=
  if Datum.lt stichtag fassungAb || beginnNachAbs1 k.geburt < 2022 then .nichtModelliert
  else pflicht k

/-- § 22 Abs 4 Satz 1: Umfang der Besuchspflicht, `tage` Werktage mit insgesamt `stunden` Stunden in der Woche. Vier oder mehr
Tage und mindestens 20 Stunden erfüllen den Umfang; weniger nicht (Untergrenzen, Kopf). Mehr als sieben Tage sind unmöglich
(`offen`). -/
def umfang (tage stunden : Nat) : Wertung :=
  if 7 < tage then .offen else if 4 ≤ tage ∧ 20 ≤ stunden then .ja else .nein

/-- § 22 Abs 6 Satz 1 („bis Ende Februar vor Beginn der Besuchspflicht“): der letzte Kalendertag des Februars des Jahres
`jahr`, in dem die Besuchspflicht beginnt, nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben (**Lesart**, Kopf). -/
def antragsfrist (jahr : Nat) : Datum :=
  Grundlagen.Fristende.fristendeAvg33 ⟨jahr, 2, Datum.tageImMonat jahr 2⟩

/-! ## Muster -/

/-- Muster: am 1. September 2020 geboren, Hauptwohnsitz in Salzburg, keine Befreiung. Ein Muster, keine Feststellung über
ein reales Kind. -/
def musterKind : Kind :=
  ⟨true, ⟨2020, 9, 1⟩, false, false⟩

/-- Muster: am 2. September 2020 geboren, sonst wie `musterKind`. -/
def musterKindZweiterSeptember : Kind :=
  ⟨true, ⟨2020, 9, 2⟩, false, false⟩

/-! ## Für alle Geburtstage -/

/-- Hilfssatz: Vortag des fünften Geburtstags eines gültigen Geburtsdatums. -/
private theorem sbg_vortag_fuenfter (g : Datum) (hg : g.gueltig = true) :
    Datum.vortag (Datum.geburtstag g 5) =
      if g.tag = 1 then
        (if 1 < g.monat then ⟨g.jahr + 5, g.monat - 1, Datum.tageImMonat (g.jahr + 5) (g.monat - 1)⟩
         else ⟨g.jahr + 4, 12, 31⟩)
      else ⟨g.jahr + 5, g.monat, min g.tag (Datum.tageImMonat (g.jahr + 5) g.monat) - 1⟩ := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have h28 : 28 ≤ Datum.tageImMonat (g.jahr + 5) g.monat := by
    have h1 : 1 ≤ g.monat := hg.1.1.1
    have h2 : g.monat ≤ 12 := hg.1.1.2
    have : g.monat = 1 ∨ g.monat = 2 ∨ g.monat = 3 ∨ g.monat = 4 ∨ g.monat = 5 ∨ g.monat = 6 ∨ g.monat = 7 ∨
        g.monat = 8 ∨ g.monat = 9 ∨ g.monat = 10 ∨ g.monat = 11 ∨ g.monat = 12 := by omega
    rcases this with h | h | h | h | h | h | h | h | h | h | h | h <;> rw [h] <;> simp only [Datum.tageImMonat] <;>
      (try split) <;> omega
  have ht : 1 ≤ g.tag := hg.1.2
  unfold Datum.vortag Datum.geburtstag
  by_cases h1 : g.tag = 1
  · have hm : min g.tag (Datum.tageImMonat (g.jahr + 5) g.monat) = 1 := by omega
    have hm' : min 1 (Datum.tageImMonat (g.jahr + 5) g.monat) = 1 := by omega
    simp [h1, hm']
  · have hm : 1 < min g.tag (Datum.tageImMonat (g.jahr + 5) g.monat) := by omega
    simp [h1, hm]

/-- Für jedes gültige Geburtsdatum vom 2. 1. bis zum 1. 9. ergeben Abs 1 (Ablaufregel) und die Gegenlesart zu Abs 3 dasselbe
Beginnjahr, das fünfte nach dem Geburtsjahr. -/
theorem beginn_gleich (g : Datum) (hg : g.gueltig = true)
    (h : (2 ≤ g.monat ∧ g.monat ≤ 8) ∨ (g.monat = 1 ∧ 2 ≤ g.tag) ∨ (g.monat = 9 ∧ g.tag = 1)) :
    beginnNachAbs1 g = g.jahr + 5 ∧ beginnNachAbs3 g = g.jahr + 5 := by
  have hm : 1 ≤ g.monat ∧ g.monat ≤ 12 := by
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; omega
  unfold beginnNachAbs1 beginnNachAbs3
  rw [sbg_vortag_fuenfter g hg]
  by_cases h1 : g.tag = 1
  · by_cases h2 : 1 < g.monat
    · simp only [ite_eq_left h1, ite_eq_left h2, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
      have h31 : Datum.tageImMonat (g.jahr + 5) (g.monat - 1) ≤ 31 := by
        unfold Datum.tageImMonat; split <;> (try split) <;> omega
      (try refine ⟨?_, ?_⟩) <;> (repeat' split) <;> (try simp only [not_or, not_and] at *) <;> omega
    · simp only [ite_eq_left h1, ite_eq_right h2, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
      (try refine ⟨?_, ?_⟩) <;> (repeat' split) <;> (try simp only [not_or, not_and] at *) <;> omega
  · simp only [ite_eq_right h1, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
    have h31 : Datum.tageImMonat (g.jahr + 5) g.monat ≤ 31 := by
      unfold Datum.tageImMonat; split <;> (try split) <;> omega
    have ht : 1 ≤ g.tag := by
      simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; omega
    (try refine ⟨?_, ?_⟩) <;> (repeat' split) <;> (try simp only [not_or, not_and] at *) <;> omega

/-- Für jedes gültige Geburtsdatum vom 2. 9. bis 31. 12. liegen Abs 1 und die Gegenlesart zu Abs 3 um ein Jahr auseinander. -/
theorem beginn_gegenlesart (g : Datum) (hg : g.gueltig = true) (h : 10 ≤ g.monat ∨ (g.monat = 9 ∧ 2 ≤ g.tag)) :
    beginnNachAbs3 g = g.jahr + 5 ∧ beginnNachAbs1 g = g.jahr + 6 := by
  have hm : 1 ≤ g.monat ∧ g.monat ≤ 12 := by
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; omega
  unfold beginnNachAbs1 beginnNachAbs3
  rw [sbg_vortag_fuenfter g hg]
  by_cases h1 : g.tag = 1
  · by_cases h2 : 1 < g.monat
    · simp only [ite_eq_left h1, ite_eq_left h2, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
      have h31 : Datum.tageImMonat (g.jahr + 5) (g.monat - 1) ≤ 31 := by
        unfold Datum.tageImMonat; split <;> (try split) <;> omega
      (try refine ⟨?_, ?_⟩) <;> (repeat' split) <;> (try simp only [not_or, not_and] at *) <;> omega
    · simp only [ite_eq_left h1, ite_eq_right h2, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
      (try refine ⟨?_, ?_⟩) <;> (repeat' split) <;> (try simp only [not_or, not_and] at *) <;> omega
  · simp only [ite_eq_right h1, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
    have h31 : Datum.tageImMonat (g.jahr + 5) g.monat ≤ 31 := by
      unfold Datum.tageImMonat; split <;> (try split) <;> omega
    have ht : 1 ≤ g.tag := by
      simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; omega
    (try refine ⟨?_, ?_⟩) <;> (repeat' split) <;> (try simp only [not_or, not_and] at *) <;> omega

/-! ## Für jedes Geburtsdatum -/

/-- Ablaufregel für jedes gültige Geburtsdatum: Wer bis zum 1. September geboren ist, erfüllt Abs 1 im fünften Jahr nach dem
Geburtsjahr, sonst im sechsten. -/
theorem beginnNachAbs1_alle (g : Datum) (hg : g.gueltig = true) :
    beginnNachAbs1 g = if g.monat ≤ 8 ∨ (g.monat = 9 ∧ g.tag = 1) then g.jahr + 5 else g.jahr + 6 := by
  have hm : 1 ≤ g.monat ∧ g.monat ≤ 12 := by
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; omega
  unfold beginnNachAbs1
  rw [sbg_vortag_fuenfter g hg]
  by_cases h1 : g.tag = 1
  · by_cases h2 : 1 < g.monat
    · simp only [ite_eq_left h1, ite_eq_left h2, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
      have h31 : Datum.tageImMonat (g.jahr + 5) (g.monat - 1) ≤ 31 := by
        unfold Datum.tageImMonat; split <;> (repeat' split) <;> omega
      (repeat' split) <;> omega
    · simp only [ite_eq_left h1, ite_eq_right h2, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
      (repeat' split) <;> omega
  · simp only [ite_eq_right h1, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
    have h31 : Datum.tageImMonat (g.jahr + 5) g.monat ≤ 31 := by
      unfold Datum.tageImMonat; split <;> (repeat' split) <;> omega
    have ht : 1 ≤ g.tag := by
      simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; omega
    (repeat' split) <;> omega

/-- Gegenlesart zur Vollendung für jedes Geburtsdatum: Wer bis zum 31. August geboren ist, im fünften Jahr, sonst im
sechsten. -/
theorem beginnNachAbs1Geburtstag_alle (g : Datum) :
    beginnNachAbs1Geburtstag g = if g.monat ≤ 8 then g.jahr + 5 else g.jahr + 6 := by
  have h31 : Datum.tageImMonat (g.jahr + 5) g.monat ≤ 31 := by
    unfold Datum.tageImMonat; split <;> (repeat' split) <;> omega
  have hm : min g.tag (Datum.tageImMonat (g.jahr + 5) g.monat) ≤ 31 := by omega
  unfold beginnNachAbs1Geburtstag Datum.geburtstag
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
  (repeat' split) <;> omega

/-- **Für jedes gültige Geburtsdatum eines nicht befreiten Kindes mit Hauptwohnsitz in Salzburg:** nur bei Geburt am
1. September ist das Beginnjahr offen. -/
theorem pflicht_alle (g : Datum) (hg : g.gueltig = true) :
    pflicht ⟨true, g, false, false⟩ =
      if g.monat = 9 ∧ g.tag = 1 then .offen (g.jahr + 5) (g.jahr + 6)
      else .beginntIn (if g.monat ≤ 8 then g.jahr + 5 else g.jahr + 6) := by
  have h1 := beginnNachAbs1_alle g hg
  have h2 := beginnNachAbs1Geburtstag_alle g
  simp only [pflicht, h1, h2, Bool.not_true, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  by_cases h9 : g.monat = 9 ∧ g.tag = 1
  · have e1 : g.monat ≤ 8 ∨ (g.monat = 9 ∧ g.tag = 1) := Or.inr h9
    have e2 : ¬ g.monat ≤ 8 := by omega
    simp only [ite_eq_left e1, ite_eq_right e2, ite_eq_left h9]
    rw [ite_eq_right (by omega)]
  · rw [ite_eq_right h9]
    by_cases h8 : g.monat ≤ 8
    · simp [h8]
    · have e : ¬ (g.monat ≤ 8 ∨ (g.monat = 9 ∧ g.tag = 1)) := by omega
      simp only [ite_eq_right e, ite_eq_right h8, ↓reduceIte]

/-! ## Grenzen und Beispiele (Stichproben, keine allgemeinen Beweise) -/

/-- Die Grenze am 1. September: Geburt 31. 8. 2020 Beginn 2025, 2. 9. 2020 Beginn 2026, am 1. 9. 2020 offen. -/
theorem sbg_grenze_1_september :
    pflicht musterKind = .offen 2025 2026 ∧ pflicht musterKindZweiterSeptember = .beginntIn 2026 ∧
    pflicht ⟨true, ⟨2020, 8, 31⟩, false, false⟩ = .beginntIn 2025 := by
  decide

/-- Gegenlesart zu Abs 3 an zwei Beispielen: Für ein am 15. 12. 2020 geborenes Kind nennt sie 2025, für eines vom 1. 1. 2020
2024; die Lesart des Modells nennt 2026 und 2025. -/
theorem sbg_gegenlesart_dezember :
    beginnNachAbs3 ⟨2020, 12, 15⟩ = 2025 ∧ pflicht ⟨true, ⟨2020, 12, 15⟩, false, false⟩ = .beginntIn 2026 ∧
    beginnNachAbs3 ⟨2020, 1, 1⟩ = 2024 ∧ pflicht ⟨true, ⟨2020, 1, 1⟩, false, false⟩ = .beginntIn 2025 := by
  decide

/-- Grenzen von `pflichtZum`: vor dem 15. 7. 2022 und für ein Beginnjahr vor 2022 keine Aussage. -/
theorem sbg_stichtag_vor_fassung :
    pflichtZum ⟨2022, 7, 14⟩ musterKind = .nichtModelliert ∧ pflichtZum ⟨2022, 7, 15⟩ musterKind = .offen 2025 2026 ∧
    pflichtZum ⟨2026, 4, 30⟩ musterKind = .offen 2025 2026 ∧ pflichtZum ⟨2026, 5, 1⟩ musterKindZweiterSeptember = .beginntIn 2026 ∧
    pflichtZum ⟨2026, 12, 25⟩ ⟨true, ⟨2015, 3, 1⟩, false, false⟩ = .nichtModelliert := by
  decide

/-- Ein Kind aus dem Muster mit bewilligter Befreiung (Abs 6) oder vorzeitigem Schulbesuch (Abs 5) ist nicht besuchspflichtig. -/
theorem befreit_nicht_besuchspflichtig :
    pflicht { musterKind with befreitNachAntrag := true } = .nichtPflichtig ∧
    pflicht { musterKind with vorzeitigVolksschule := true } = .nichtPflichtig := by
  decide

/-- Ohne Hauptwohnsitz in Salzburg keine Besuchspflicht nach diesem Gesetz. -/
theorem ohne_hauptwohnsitz :
    pflicht { musterKind with hauptwohnsitzSalzburg := false } = .nichtPflichtig := by
  decide

/-- Antragsfrist mit Verschiebung: 2027 ist der 28. Februar ein Sonntag (Ende 1. März), 2026 ein Samstag (Ende 2. März), 2028
hat den 29. Februar (Dienstag). -/
theorem sbg_antragsfrist_wochenende :
    antragsfrist 2027 = ⟨2027, 3, 1⟩ ∧ antragsfrist 2026 = ⟨2026, 3, 2⟩ ∧ antragsfrist 2028 = ⟨2028, 2, 29⟩ := by
  decide +kernel

/-- Umfang: vier Tage mit 20 Stunden erfüllen ihn, mehr auch; drei Tage oder 19 Stunden nicht; acht Tage sind unmöglich. -/
theorem sbg_umfang_grenzen :
    umfang 4 20 = .ja ∧ umfang 5 30 = .ja ∧ umfang 3 20 = .nein ∧ umfang 4 19 = .nein ∧ umfang 8 20 = .offen := by
  decide

/-! ## Sätze -/

/-- Eine Befreiung nach Abs 5 oder Abs 6 nimmt das Kind aus der Besuchspflicht, unabhängig von Alter und Wohnsitz
(ausgewiesen: folgt unmittelbar aus der Definition von `pflicht`). -/
theorem befreit_nichtPflichtig (k : Kind) (h : k.vorzeitigVolksschule = true ∨ k.befreitNachAntrag = true) :
    pflicht k = .nichtPflichtig := by
  unfold pflicht
  rcases h with h | h <;> simp [h]

/-! ## Ränder -/

/-- Fassungsgrenze nach dem Beginnjahr: 2022 wird gerechnet, 2021 nicht (auch nicht, wenn die Gegenlesart 2022 nennt); sieben
Tage sind noch möglich, acht nicht. -/
theorem sbg_raender :
    pflichtZum ⟨2026, 1, 1⟩ { musterKind with geburt := ⟨2017, 3, 1⟩ } = .beginntIn 2022 ∧
    pflichtZum ⟨2026, 1, 1⟩ { musterKind with geburt := ⟨2016, 3, 1⟩ } = .nichtModelliert ∧
    pflichtZum ⟨2026, 1, 1⟩ { musterKind with geburt := ⟨2016, 9, 1⟩ } = .nichtModelliert ∧
    umfang 7 20 = .ja ∧ umfang 8 20 = .offen := by
  decide

end AustrianLawLean.SbgKBBG.Besuchspflicht
