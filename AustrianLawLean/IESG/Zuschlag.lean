import AustrianLawLean.AMPFG.Arbeitslosenversicherung

/-!
# IESG-Zuschlag zum Arbeitslosenversicherungsbeitrag (§ 12 IESG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. IESG § 12 bis 31. Dezember 2026 (`NOR40248364`) und ab
1. Jänner 2027 (`NOR40280192`); IESG-Zuschlagsverordnung BGBl. II Nr. 580/2021 (Zuschlag ab 1. Jänner 2022) und
BGBl. II Nr. 338/2026 (Zuschlag ab 1. Jänner 2027, ausgegeben am 2. Dezember 2026). Beide Rechtslagen sind modelliert (Muster
`Aenderungen`). Die beiden Verordnungen sind Bundesgesetzblätter ohne Dokumentnummer im Bundesrecht (RIS `BgblAuth`, wie
`BEinstG.Beschaeftigungspflicht`); ihre Zitate sind von Hand mit dem Bundesgesetzblatt verglichen und werden von
`tools/zitate.py` nicht geprüft.

Zitate:
* **§ 12 Abs 1 Z 4 IESG (beide Fassungen):** „einem vom Arbeitgeber zu tragenden Zuschlag zu dem vom Dienstgeber zu
  leistenden Anteil des Arbeitslosenversicherungsbeitrages gemäß § 2 des Arbeitsmarktpolitik-Finanzierungsgesetzes (AMPFG),
  BGBl. Nr. 315/1994,“
* **§ 12 Abs 2 IESG bis 31. Dezember 2026 (`NOR40248364`):** „Die Arbeitgeber von Personen im Sinne des § 1 Abs. 6 haben für
  diese Personen keinen Zuschlag gemäß Abs. 1 Z 4 zu entrichten. Für Lehrlinge ist für die gesamte Lehrzeit kein Zuschlag zu
  entrichten. Für Personen, die das 63. Lebensjahr vollendet haben, ist ab Beginn des folgenden Kalendermonates kein Zuschlag
  zu entrichten.“
* **§ 12 Abs 2 IESG ab 1. Jänner 2027 (`NOR40280192`):** „Die Arbeitgeber von Personen im Sinne des § 1 Abs. 6 haben für diese
  Personen keinen Zuschlag gemäß Abs. 1 Z 4 zu entrichten. Für Lehrlinge ist für die gesamte Lehrzeit kein Zuschlag zu
  entrichten.“ (Der Satz zu den Personen ab dem vollendeten 63. Lebensjahr fehlt.)
* **§ 12 Abs 3 Satz 1 IESG (beide Fassungen):** „Der Zuschlag gemäß Abs. 1 Z 4 beträgt ab dem Beitragsjahr 2015 0,45 vH.“ Satz 2
  Z 1 und 2 verpflichten den zuständigen Bundesminister, den Zuschlag zu erhöhen oder zu senken, damit die Gebarung des
  Insolvenz-Entgelt-Fonds ausgeglichen ist.
* **§ 1 der IESG-Zuschlagsverordnung, BGBl. II Nr. 580/2021:** „Der Zuschlag gemäß § 12 Abs. 1 Z 4 IESG wird ab dem 1. Jänner 2022
  mit 0,1 vH festgesetzt.“
* **§ 1 und § 3 der IESG-Zuschlagsverordnung, BGBl. II Nr. 338/2026:** „Der Zuschlag gemäß § 12 Abs. 1 Z 4 IESG wird ab dem
  1. Jänner 2027 mit 0,185 vH festgesetzt.“ Und: „Die Verordnung BGBl. II Nr. 580/2021 tritt mit Ablauf des 31. Dezember 2026
  außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "IESG §12" --gericht Vwgh --text` (7 Treffer): VwGH 9. 2. 1999, 98/11/0011
(ECLI:AT:VWGH:1999:1998110011.X05), wörtlich: „Die Entrichtung des Zuschlages gemäß § 12 Abs 1 Z 4 IESG durch den Arbeitgeber gehört
nicht zu den in § 1 und § 1a IESG genannten Anspruchsvoraussetzungen.“ Derselbe Fall (`…X04`): „Der Arbeitnehmer hat im Verfahren
zur Einhebung des - vom Arbeitgeber zu tragenden - Zuschlages gemäß § 12 Abs 1 Z 4 IESG keine Parteistellung“. Die Entscheidung
betrifft die Zeit vor der IESG-Zuschlagsverordnung; sie sagt nichts zur Höhe des Zuschlags oder zur Bezugsgröße.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Zur Bezugsgröße des Zuschlags siehe Annahme 3.

## Befunde

* **Der Zuschlag beträgt 2026 0,1 vH, ab 2027 0,185 vH (`satz_2026`, `satz_2027`):** Er steigt auf das 1,85fache. Bei einer
  Beitragsgrundlage von 3 000 Euro sind das 3,00 Euro (2026) und 5,55 Euro (2027) im Monat, auf der Höchstbeitragsgrundlage von
  6 930 Euro 6,93 Euro und 12,82 Euro (`beispiel_3000`, `hoechst`). Der gesetzliche Satz von 0,45 vH (Abs 3 Satz 1) ist durch die
  Verordnung nach Abs 3 Satz 2 Z 1 bis 2 ersetzt; das Modell verwendet den Verordnungssatz (`saetze_unter_gesetz`).
* **Ausgenommen sind Lehrlinge und Personen nach § 1 Abs 6 (`lehrling_frei`):** Bis 31. Dezember 2026 auch Personen, die das
  63. Lebensjahr vollendet haben, ab dem folgenden Kalendermonat; ab 1. Jänner 2027 fehlt diese Ausnahme, der Zuschlag fällt dann auch
  für sie an (`ab63_2027`).
* **Der Zuschlag steigt nie, wenn die Beitragsgrundlage sinkt (`zuschlag_monoton`).** Nach dem Wortlaut ist er „vom Arbeitgeber zu
  tragen“, kein Teil des Beitrags der Dienstnehmer. Aus der Entrichtung folgt kein Anspruch auf Insolvenz-Entgelt und aus dem
  Unterbleiben kein Ausschluss (VwGH 98/11/0011).
* **Bezugsgröße (`bezug_unterschied`):** Rechnet man den Satz vom Anteil des Dienstgebers am Arbeitslosenversicherungsbeitrag
  (2,95 vH der Beitragsgrundlage) statt von der Beitragsgrundlage, wäre der Zuschlag bei 3 000 Euro nur 0,08 Euro statt 3,00 Euro. Das Modell
  nimmt die Beitragsgrundlage (Lesart).

**Annahmen:** (1) Beträge in Cent, Sätze in Tausendstel Prozent (0,185 vH sind 185). (2) Der Zuschlag wird auf Cent abgerundet (der
Normtext regelt die Rundung nicht, Annahme). (3) **Lesart:** „Zuschlag zu dem vom Dienstgeber zu leistenden Anteil des
Arbeitslosenversicherungsbeitrages“ wird als Prozentsatz der Beitragsgrundlage des Arbeitslosenversicherungsbeitrages gelesen (nach
§ 12 Abs 5 gilt für die Einhebung § 5 AMPFG); die Gegenlesart (Prozentsatz vom Dienstgeberanteil, `zuschlagVomAnteil`) ist
modelliert und gibt einen viel kleineren Betrag; keine Rechtsprechung dazu gelesen. (4) Die Beitragsgrundlage ist die des
Arbeitslosenversicherungsbeitrages (`AMPFG.Arbeitslosenversicherung.bgl`). (5) Personen nach § 1 Abs 6 IESG (Ausnahmen vom
Kreis der Anspruchsberechtigten) sind Eingabe; das Modell liest § 1 Abs 6 nicht.

## Nicht modelliert

* § 1 Abs 6 IESG (wer zu den Personen ohne Anspruch gehört), die Anspruchsvoraussetzungen und das Insolvenz-Entgelt selbst,
  Abs 1 Z 1 bis 3 und 5 (andere Mittel des Fonds), Abs 4 (Bemessung der Erhöhung), Abs 5 (Einhebung und Abfuhr), Abs 6 und 7.
* Die Prüfung des Bundesministers, ob der Satz zu ändern ist (Abs 3 Satz 2, Abs 6): Ob die Anhebung ab 2027 diesen
  Anforderungen entspricht, ist keine Rechtsfrage des Modells.
* Der Zuschlag auf Sonderzahlungen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IESG.Zuschlag

open AustrianLawLean.AMPFG

/-- Der Satz des Zuschlags 2026 in Tausendstel Prozent: 0,1 vH (BGBl. II Nr. 580/2021 § 1). -/
def satz2026 : Nat := 100

/-- Der Satz des Zuschlags ab 1. Jänner 2027 in Tausendstel Prozent: 0,185 vH (BGBl. II Nr. 338/2026 § 1). -/
def satz2027 : Nat := 185

/-- Der gesetzliche Satz nach § 12 Abs 3 Satz 1 in Tausendstel Prozent: 0,45 vH (ab dem Beitragsjahr 2015, vom Minister
    nach Satz 2 anzupassen; die Verordnungen weichen ab). -/
def satzGesetz : Nat := 450

/-- Zuschlag in Cent aus der Beitragsgrundlage (Cent) und einem Satz in Tausendstel Prozent, abgerundet (Annahme). -/
def zuschlag (bgl satz : Nat) : Nat := bgl * satz / 100000

/-- Der Zuschlag, gerechnet vom Dienstgeberanteil am Arbeitslosenversicherungsbeitrag (2,95 vH) statt von der
    Beitragsgrundlage (Gegenlesart): Anteil in Cent mal Satz. -/
def zuschlagVomAnteil (bgl satz : Nat) : Nat :=
  AMPFG.Arbeitslosenversicherung.beitrag bgl AMPFG.Arbeitslosenversicherung.anteilDg * satz / 100000

/-- Ausgenommen vom Zuschlag bis 31. Dezember 2026 (§ 12 Abs 2): Personen nach § 1 Abs 6 IESG (`abs6`), Lehrlinge und
    Personen, die das 63. Lebensjahr vollendet haben, ab dem folgenden Kalendermonat (`ab63`). -/
def frei2026 (abs6 lehrling ab63 : Bool) : Bool := abs6 || lehrling || ab63

/-- Ausgenommen vom Zuschlag ab 1. Jänner 2027 (§ 12 Abs 2): nur Personen nach § 1 Abs 6 IESG und Lehrlinge. -/
def frei2027 (abs6 lehrling : Bool) : Bool := abs6 || lehrling

/-- Der Zuschlag eines Monats 2026 in Cent (Satz 0,1 vH) aus dem laufenden Entgelt. -/
def zuschlag2026 (abs6 lehrling ab63 : Bool) (laufend : Nat) : Nat :=
  if frei2026 abs6 lehrling ab63 then 0
  else zuschlag (AMPFG.Arbeitslosenversicherung.bgl ASVG.Beitragsgrundlage.hbgTag2026 laufend) satz2026

/-- Der Zuschlag eines Monats ab 1. Jänner 2027 in Cent (Satz 0,185 vH) aus dem laufenden Entgelt und der täglichen
    Höchstbeitragsgrundlage `hbgTag` des Jahres (nicht kundgemacht, Parameter). -/
def zuschlag2027 (hbgTag : Nat) (abs6 lehrling : Bool) (laufend : Nat) : Nat :=
  if frei2027 abs6 lehrling then 0
  else zuschlag (AMPFG.Arbeitslosenversicherung.bgl hbgTag laufend) satz2027

/-- Befund: Der Zuschlag beträgt 2026 0,1 vH. -/
theorem satz_2026 : satz2026 = 100 ∧ zuschlag 10000000 satz2026 = 10000 := by
  decide

/-- Befund: Der Zuschlag beträgt ab 2027 0,185 vH, das 1,85fache des Satzes 2026. -/
theorem satz_2027 : satz2027 = 185 ∧ 100 * satz2027 = 185 * satz2026 ∧ zuschlag 10000000 satz2027 = 18500 := by
  decide

/-- Befund: Beide Verordnungssätze liegen unter dem gesetzlichen Satz von 0,45 vH. -/
theorem saetze_unter_gesetz : satz2026 < satzGesetz ∧ satz2027 < satzGesetz := by
  decide

/-- Befund: Bei 3 000 Euro im Monat beträgt der Zuschlag 3,00 Euro (2026) und 5,55 Euro (2027). -/
theorem beispiel_3000 :
    zuschlag2026 false false false 300000 = 300 ∧
    zuschlag2027 ASVG.Beitragsgrundlage.hbgTag2026 false false 300000 = 555 := by
  decide

/-- Befund: Auf der Höchstbeitragsgrundlage (6 930 Euro im Monat, 2026) beträgt der Zuschlag 6,93 Euro, mit demselben
    Tageswert 2027 12,82 Euro (Rechenbeispiel, die Höchstbeitragsgrundlage 2027 ist höher). -/
theorem hoechst :
    zuschlag2026 false false false 1000000 = 693 ∧
    zuschlag2027 ASVG.Beitragsgrundlage.hbgTag2026 false false 1000000 = 1282 := by
  decide

/-- Befund: Lehrlinge und Personen nach § 1 Abs 6 sind vom Zuschlag frei; bis 2026 auch Personen nach dem vollendeten
    63. Lebensjahr. -/
theorem lehrling_frei (laufend : Nat) :
    zuschlag2026 false true false laufend = 0 ∧ zuschlag2026 true false false laufend = 0 ∧
    zuschlag2026 false false true laufend = 0 ∧
    zuschlag2027 ASVG.Beitragsgrundlage.hbgTag2026 false true laufend = 0 ∧
    zuschlag2027 ASVG.Beitragsgrundlage.hbgTag2026 true false laufend = 0 := by
  simp [zuschlag2026, zuschlag2027, frei2026, frei2027]

/-- Befund: Ab 1. Jänner 2027 fällt der Zuschlag auch für Personen ab dem vollendeten 63. Lebensjahr an: bei 3 000 Euro
    2026 0 Euro, 2027 5,55 Euro. -/
theorem ab63_2027 :
    zuschlag2026 false false true 300000 = 0 ∧
    zuschlag2027 ASVG.Beitragsgrundlage.hbgTag2026 false false 300000 = 555 := by
  decide

/-- Befund: Der Zuschlag steigt nie, wenn die Beitragsgrundlage sinkt. -/
theorem zuschlag_monoton (a b satz : Nat) (h : a ≤ b) : zuschlag a satz ≤ zuschlag b satz :=
  Nat.div_le_div_right (Nat.mul_le_mul_right satz h)

/-- Befund (Lesart): Von der Beitragsgrundlage gerechnet beträgt der Zuschlag bei 3 000 Euro 3,00 Euro (2026), vom
    Dienstgeberanteil gerechnet nur 0,08 Euro. -/
theorem bezug_unterschied :
    zuschlag 300000 satz2026 = 300 ∧ zuschlagVomAnteil 300000 satz2026 = 8 := by
  decide

/-- Beispiel (Nicht-Leerheit): Ein Dienstgeber mit einem Angestellten (4 000 Euro im Monat, 2026): Dienstgeberanteil am
    Arbeitslosenversicherungsbeitrag 118,00 Euro, Zuschlag 4,00 Euro, zusammen 122,00 Euro. -/
example :
    AMPFG.Arbeitslosenversicherung.beitrag 400000 AMPFG.Arbeitslosenversicherung.anteilDg = 11800 ∧
    zuschlag2026 false false false 400000 = 400 := by
  decide

end AustrianLawLean.IESG.Zuschlag
