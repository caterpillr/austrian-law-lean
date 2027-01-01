import AustrianLawLean.AMPFG.Arbeitslosenversicherung
import AustrianLawLean.Grundlagen.Lesarten

/-!
# IESG-Zuschlag zum Arbeitslosenversicherungsbeitrag (§ 12 IESG)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, CC BY 4.0. IESG § 12 bis 31. Dezember 2026 (`NOR40248364`) und ab
1. Jänner 2027 (`NOR40282824`, BGBl. I Nr. 140/2026; die kundgemachte Zwischenfassung `NOR40280192` galt nie); IESG-Zuschlagsverordnung BGBl. II Nr. 580/2021 (Zuschlag ab 1. Jänner 2022) und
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
* **§ 12 Abs 2 IESG ab 1. Jänner 2027 (`NOR40282824`):** „Die Arbeitgeber von Personen im Sinne des § 1 Abs. 6 haben für diese
  Personen keinen Zuschlag gemäß Abs. 1 Z 4 zu entrichten. Für Lehrlinge ist für die gesamte Lehrzeit kein Zuschlag zu
  entrichten. Für Personen, die gemäß § 1 Abs. 2 lit. e AlVG von der Arbeitslosenversicherungspflicht ausgenommen sind, ist
  weiterhin der Zuschlag gemäß Abs. 1 Z 4 zu entrichten.“ (Der Satz zu den Personen ab dem vollendeten 63. Lebensjahr fehlt.)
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
(ECLI:AT:VWGH:1999:1998110011.X05), wörtlich: »Die Entrichtung des Zuschlages gemäß § 12 Abs 1 Z 4 IESG durch den Arbeitgeber gehört
nicht zu den in § 1 und § 1a IESG genannten Anspruchsvoraussetzungen.« Derselbe Fall (`…X04`): »Der Arbeitnehmer hat im Verfahren
zur Einhebung des - vom Arbeitgeber zu tragenden - Zuschlages gemäß § 12 Abs 1 Z 4 IESG keine Parteistellung«. Die Entscheidung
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
  für sie an (`ab63_2027`). Seit 2027 sagt Satz 3 auch: Wer nach § 1 Abs 2 lit e AlVG nicht arbeitslosenversichert ist (Personen, denen
  eine Leistung nach § 22 Abs 1 AlVG zuerkannt wurde oder die deren Anspruchsvoraussetzungen erfüllen), zählt weiterhin zum Zuschlag.
  Das Modell prüft die Arbeitslosenversicherungspflicht nicht und gibt für diese Personen ohnehin den Zuschlag aus.
* **Der Zuschlag steigt nie, wenn die Beitragsgrundlage sinkt (`zuschlag_monoton`).** Nach dem Wortlaut ist er „vom Arbeitgeber zu
  tragen“, kein Teil des Beitrags der Dienstnehmer. Aus der Entrichtung folgt kein Anspruch auf Insolvenz-Entgelt und aus dem
  Unterbleiben kein Ausschluss (VwGH 98/11/0011).
* **Bezugsgröße (`bezug_unterschied`):** Rechnet man den Satz vom Anteil des Dienstgebers am Arbeitslosenversicherungsbeitrag
  (2,95 vH der Beitragsgrundlage) statt von der Beitragsgrundlage, wäre der Zuschlag bei 3 000 Euro nur 0,08 Euro statt 3,00 Euro. Das Modell
  nimmt die Beitragsgrundlage (Lesart).

* **Allgemeine Sätze zur Rechnung (`zuschlag_abrundung`, `zuschlag_null_gdw`, `erster_cent`):** Der Zuschlag ist ein Satz in Tausendstel Prozent
  der Beitragsgrundlage, auf Cent abgerundet (Annahme 2). Ein Zuschlag unter einem Cent fällt ganz weg: 2026 bis zu einer
  Beitragsgrundlage von 9,99 Euro, ab 2027 bis 5,40 Euro (rein rechnerische Grenzen: ein Dienstverhältnis mit so geringem Entgelt
  ist geringfügig, § 1 Abs 2 lit d AlVG; das Modell prüft die Geringfügigkeitsgrenze hier nicht).
* **Obergrenze und Wechsel (`zuschlag2026_hoechstens`, `zuschlag2027_hoechstens`, `wechsel_2027`):** Der Zuschlag eines Monats beträgt 2026 nie mehr als 6,93 Euro
  (für das laufende Entgelt; Sonderzahlungen sind nicht modelliert; `zuschlag2026_hoechstens_erreicht`: die Schranke wird erreicht).
  Beim Wechsel 2027 sinkt er bei gleicher Beitragsgrundlage nie und steigt höchstens auf das Doppelte plus einen Cent (der Cent folgt aus der
  Abrundung, Annahme 2); das gilt für den Satz allein: Über der Höchstbeitragsgrundlage 2026 steigt auch die Beitragsgrundlage, weil die
  Höchstbeitragsgrundlage 2027 höher ist (Parameter; seit BGBl. II Nr. 386/2026 247 Euro je Tag); dort ist die Schranke nicht bewiesen, ob sie hält, hängt an der
  Höchstbeitragsgrundlage 2027. Das Doppelte plus einen Cent erreicht der Zuschlag nur bei sehr kleinen Beitragsgrundlagen; ab 60 Euro steigt er
  höchstens auf das Doppelte (`wechsel_2027_ab_60`). Mehr laufendes Entgelt führt zu keinem niedrigeren Zuschlag (`zuschlag2026_laufend_monoton`,
  `zuschlag_laufend_monoton`).
* **Gegenlesart (`vomAnteil_klein`):** Für jeden Betrag und Satz ergibt die Lesart »Satz vom Dienstgeberanteil« höchstens ein Zehntel der
  Lesart »Satz von der Beitragsgrundlage«; welche gemeint ist, bleibt offen (Annahme 3).
* **Wer 2027 neu zahlt (`neu_pflichtig`, ausgewiesen):** Von den Ausnahmen des § 12 Abs 2 her fallen 2027 genau die Personen neu unter den Zuschlag,
  die den Monat nach dem vollendeten 63. Lebensjahr erreicht haben und die weder zu § 1 Abs 6 IESG gehören noch Lehrlinge sind; ob für sie sonst
  ein Zuschlag anfällt (Arbeitslosenversicherungspflicht), prüft das Modell nicht (siehe „Nicht modelliert“).

* **Sicht über beide Lesarten der Bezugsgröße (Paket I, `zuschlagLesarten`, `zuschlagLesarten_einig_gdw`):** Beide Lesarten sind genau dort einig, wo der
  Zuschlag nach der Beitragsgrundlage 0 Cent beträgt; sonst ist der vom Dienstgeberanteil höchstens ein Zehntel und damit verschieden. Zahlen
  (Gitter in Lean, nachgerechnet): Beitragsgrundlagen von 0 bis 20,00 Euro (je ein Cent) mit den Sätzen 0,1, 0,185 und 0,45 vH: 6 003 Eingaben,
  davon 1 764 einig (1 000, 541 und 223 je Satz: die Beitragsgrundlagen unter 10,00, 5,41 und 2,23 Euro) und 4 239 abhängig. Eine Ja-Nein-Sicht gibt es nicht (die Frage ist ein
  Betrag).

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
* Ob für eine Person überhaupt ein Arbeitslosenversicherungsbeitrag anfällt, zu dessen Dienstgeberanteil der Zuschlag nach § 12 Abs 1 Z 4
  hinzutritt (Arbeitslosenversicherungspflicht, § 2 Abs 1 AMPFG). Die Sätze nehmen das an; `neu_pflichtig` vergleicht nur die Ausnahmen des
  § 12 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 IESG bis 2026 und ab 2027, IESG-Zuschlagsverordnungen BGBl. II Nr. 580/2021 und 338/2026 (0,1 vH, ab 2027 0,185 vH, Wegfall der Ausnahme ab 63), VwGH 98/11/0011 | `satz_2026`, `satz_2027`, `saetze_unter_gesetz`, `beispiel_3000`, `hoechst`, `lehrling_frei`, `ab63_2027`, `zuschlag_monoton`, `bezug_unterschied`, `zuschlag_abrundung`, `zuschlag_null_gdw`, `erster_cent`, `zuschlag2026_hoechstens`, `zuschlag2027_hoechstens`, `zuschlag_laufend_monoton`, `zuschlag2026_laufend_monoton`, `wechsel_2027`, `wechsel_2027_ab_60`, `vomAnteil_klein`, `neu_pflichtig`, `zuschlagLesarten`, `zuschlagLesarten_einig_gdw`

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
    Höchstbeitragsgrundlage `hbgTag` des Jahres (Parameter; seit BGBl. II Nr. 386/2026 für 2027 247 Euro). -/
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

/-- Beispiel (Review PR #900, Mutationstest): Der gesetzliche Satz nach § 12 Abs 3 Satz 1 sind 0,45 vH (450 Tausendstel Prozent); bei 3 000 Euro
    wären das 13,50 Euro im Monat, mehr als nach beiden Verordnungssätzen (3,00 und 5,55 Euro). -/
example : satzGesetz = 450 ∧ zuschlag 300000 satzGesetz = 1350 := by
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

/-- Beispiel (Review PR #900, Mutationstest): Gegenlesart ohne Abrundungsfehler: Bei 10 000 Euro Beitragsgrundlage beträgt der Dienstgeberanteil
    295,00 Euro; ein Satz von 1 vH (1 000 Tausendstel Prozent) davon ergibt genau 2,95 Euro (295 Cent), nicht einen Cent weniger. -/
example : AMPFG.Arbeitslosenversicherung.beitrag 1000000 AMPFG.Arbeitslosenversicherung.anteilDg = 29500 ∧
    zuschlagVomAnteil 1000000 1000 = 295 := by
  decide

/-- Beispiel (Nicht-Leerheit): Ein Dienstgeber mit einem Angestellten (4 000 Euro im Monat, 2026): Dienstgeberanteil am
    Arbeitslosenversicherungsbeitrag 118,00 Euro, Zuschlag 4,00 Euro, zusammen 122,00 Euro. -/
example :
    AMPFG.Arbeitslosenversicherung.beitrag 400000 AMPFG.Arbeitslosenversicherung.anteilDg = 11800 ∧
    zuschlag2026 false false false 400000 = 400 := by
  decide

/-- Befund (Rundung, für jeden Betrag und Satz; ausgewiesen: folgt aus der Definition `zuschlag` mit Abrunden): Der abgerundete Zuschlag
    liegt nie über dem genauen Wert und weniger als einen Cent darunter (Annahme 2: Abrunden, der Normtext regelt die Rundung nicht). Zusammen mit `zuschlag_null_gdw`
    zeigt das: Ein Zuschlag unter einem Cent fällt ganz weg. -/
theorem zuschlag_abrundung (bgl satz : Nat) :
    100000 * zuschlag bgl satz ≤ bgl * satz ∧ bgl * satz < 100000 * (zuschlag bgl satz + 1) := by
  simp only [zuschlag]; omega

/-- Befund (Lesart der Rundung; ausgewiesen: folgt aus der Definition `zuschlag`): Der Zuschlag ist genau dann 0 Cent, wenn
    Beitragsgrundlage mal Satz unter 100 000 liegt. -/
theorem zuschlag_null_gdw (bgl satz : Nat) :
    zuschlag bgl satz = 0 ↔ bgl * satz < 100000 := by
  simp only [zuschlag]; omega

/-- Befund (Lesart der Rundung), beide Seiten der Grenze: Beim Satz 2026 (0,1 vH) beginnt der Zuschlag bei einer
    Beitragsgrundlage von 10,00 Euro mit 1 Cent (999 Cent: 0), beim Satz 2027 (0,185 vH) bei 5,41 Euro (540 Cent: 0). -/
theorem erster_cent :
    (zuschlag 999 satz2026 = 0 ∧ zuschlag 1000 satz2026 = 1) ∧
    (zuschlag 540 satz2027 = 0 ∧ zuschlag 541 satz2027 = 1) := by
  decide

/-- Befund (für jedes laufende Entgelt): Der Zuschlag eines Monats beträgt 2026 höchstens 6,93 Euro, weil die
    Beitragsgrundlage bei der Höchstbeitragsgrundlage (30 mal 231,00 Euro) endet. Die Schranke wird erreicht
    (`hoechst`, `zuschlag2026_hoechstens_erreicht`). -/
theorem zuschlag2026_hoechstens (a l p : Bool) (laufend : Nat) : zuschlag2026 a l p laufend ≤ 693 := by
  unfold zuschlag2026
  split
  · omega
  · simp only [AMPFG.Arbeitslosenversicherung.bgl, ASVG.Beitragsgrundlage.beitragsgrundlageMonat,
      ASVG.Beitragsgrundlage.beitragsgrundlage, ASVG.Beitragsgrundlage.hbgTag2026, zuschlag, satz2026]
    omega

/-- Beispiel zu `zuschlag2026_hoechstens`: Die Schranke von 6,93 Euro wird ab 6 930 Euro laufendem Entgelt erreicht (am
    letzten Cent darunter sind es 6,92 Euro), auch bei 20 000 Euro bleibt es dabei. -/
theorem zuschlag2026_hoechstens_erreicht :
    zuschlag2026 false false false 692999 = 692 ∧ zuschlag2026 false false false 693000 = 693 ∧
    zuschlag2026 false false false 2000000 = 693 := by
  decide

/-- Befund (für jede Höchstbeitragsgrundlage `hbgTag`): Auch ab 2027 liegt der Zuschlag eines Monats höchstens bei
    30 mal `hbgTag` mal 0,185 vH (abgerundet); `hbgTag` ist Parameter (kundgemacht für 2027 seit BGBl. II Nr. 386/2026:
    247 Euro). -/
theorem zuschlag2027_hoechstens (hbgTag : Nat) (a l : Bool) (laufend : Nat) :
    zuschlag2027 hbgTag a l laufend ≤ zuschlag (hbgTag * 30) satz2027 := by
  unfold zuschlag2027
  split
  · exact Nat.zero_le _
  · simp only [AMPFG.Arbeitslosenversicherung.bgl, ASVG.Beitragsgrundlage.beitragsgrundlageMonat,
      ASVG.Beitragsgrundlage.beitragsgrundlage]
    exact zuschlag_monoton _ _ _ (Nat.min_le_right _ _)

/-- Befund (für jedes laufende Entgelt): Mehr laufendes Entgelt führt ab 2027 zu keinem niedrigeren Zuschlag
    (Folgerung aus `ASVG.Beitragsgrundlage.beitragsgrundlage_monoton` und `zuschlag_monoton`); für 2026 siehe
    `zuschlag2026_laufend_monoton`. -/
theorem zuschlag_laufend_monoton (hbgTag : Nat) (a l : Bool) (x y : Nat) (h : x ≤ y) :
    zuschlag2027 hbgTag a l x ≤ zuschlag2027 hbgTag a l y := by
  unfold zuschlag2027
  split
  · exact Nat.le_refl _
  · exact zuschlag_monoton _ _ _
      (ASVG.Beitragsgrundlage.beitragsgrundlage_monoton hbgTag 30 { laufend := x } { laufend := y } h).1

/-- Befund (für jedes laufende Entgelt): Mehr laufendes Entgelt führt 2026 zu keinem niedrigeren Zuschlag. -/
theorem zuschlag2026_laufend_monoton (a l p : Bool) (x y : Nat) (h : x ≤ y) :
    zuschlag2026 a l p x ≤ zuschlag2026 a l p y := by
  unfold zuschlag2026
  split
  · exact Nat.le_refl _
  · exact zuschlag_monoton _ _ _
      (ASVG.Beitragsgrundlage.beitragsgrundlage_monoton ASVG.Beitragsgrundlage.hbgTag2026 30 { laufend := x } { laufend := y } h).1

/-- Befund (Wechsel 2026 auf 2027, für jede Beitragsgrundlage, die in beiden Jahren gleich ist; über der Höchstbeitragsgrundlage 2026
    steigt die Beitragsgrundlage 2027 mit, dann ist das nicht der Fall dieses Satzes): Der Zuschlag sinkt nicht und mehr als verdoppeln kann er
    sich höchstens um einen Cent (Satz 0,185 gegen 0,1 vH, Verhältnis 1,85; die Rundung auf Cent ist Annahme 2). -/
theorem wechsel_2027 (bgl : Nat) :
    zuschlag bgl satz2026 ≤ zuschlag bgl satz2027 ∧ zuschlag bgl satz2027 ≤ 2 * zuschlag bgl satz2026 + 1 := by
  simp only [zuschlag, satz2026, satz2027]; omega

/-- Beispiel zu `wechsel_2027`: Bei 3 000 Euro steigt der Zuschlag von 3,00 auf 5,55 Euro (weniger als das Doppelte); bei
    6,00 Euro Beitragsgrundlage von 0 auf 1 Cent, die Schranke „Doppeltes plus 1 Cent“ wird also erreicht. -/
theorem wechsel_2027_beispiel :
    (zuschlag 300000 satz2026 = 300 ∧ zuschlag 300000 satz2027 = 555) ∧
    (zuschlag 600 satz2026 = 0 ∧ zuschlag 600 satz2027 = 1) := by
  decide

/-- Befund (Wechsel 2026 auf 2027, für jede Beitragsgrundlage ab 60 Euro, gleich in beiden Jahren): Dann steigt der Zuschlag höchstens
    auf das Doppelte; der Cent mehr aus `wechsel_2027` kommt nur bei kleineren Beitragsgrundlagen vor (Abrunden, Annahme 2). -/
theorem wechsel_2027_ab_60 (bgl : Nat) (h : 6000 ≤ bgl) : zuschlag bgl satz2027 ≤ 2 * zuschlag bgl satz2026 := by
  simp only [zuschlag, satz2026, satz2027]; omega

/-- Beispiel zu `wechsel_2027_ab_60`: Bei genau 60 Euro Beitragsgrundlage 6 Cent (2026) und 11 Cent (2027), bei 59,99 Euro 5 und 11 Cent. -/
example : zuschlag 6000 satz2026 = 6 ∧ zuschlag 6000 satz2027 = 11 ∧ zuschlag 5999 satz2026 = 5 ∧ zuschlag 5999 satz2027 = 11 := by
  decide

/-- Befund (Lesart der Bezugsgröße, für jeden Betrag und Satz): Rechnet man den Satz vom Dienstgeberanteil am
    Arbeitslosenversicherungsbeitrag (2,95 vH der Beitragsgrundlage, `AMPFG.Arbeitslosenversicherung.anteilDg`) statt von der Beitragsgrundlage,
    ist der Betrag nie mehr als ein Zehntel; der große Abstand im Beispiel `bezug_unterschied` ist also kein Einzelfall (die Schranke ist grob). -/
theorem vomAnteil_klein (bgl satz : Nat) : 10 * zuschlagVomAnteil bgl satz ≤ zuschlag bgl satz := by
  simp only [zuschlagVomAnteil, zuschlag, AMPFG.Arbeitslosenversicherung.beitrag,
    AMPFG.Arbeitslosenversicherung.anteilDg, AMPFG.Arbeitslosenversicherung.satzHaelfte,
    AMPFG.Arbeitslosenversicherung.satz]
  have e : (590 : Nat) / 2 = 295 := by decide
  rw [e]
  have h1 : bgl * 295 / 10000 * 10 ≤ bgl := by omega
  have h2 : bgl * 295 / 10000 * satz * 10 ≤ bgl * satz := by
    calc bgl * 295 / 10000 * satz * 10 = (bgl * 295 / 10000 * 10) * satz := by rw [Nat.mul_right_comm]
      _ ≤ bgl * satz := Nat.mul_le_mul_right satz h1
  omega

/-- Befund (§ 12 Abs 2 Satz 3 mit der Fassung ab 1. Jänner 2027, für alle Eingaben; ausgewiesen: Wahrheitstafel der Definitionen
    `frei2026` und `frei2027`): Von den Ausnahmen des § 12 Abs 2 her fällt mit dem Wegfall der Ausnahme für Personen ab dem Monat nach dem
    vollendeten 63. Lebensjahr (`ab63`) genau unter den Zuschlag, wer außer dieser Eigenschaft weder zu den Personen nach § 1 Abs 6 IESG noch
    zu den Lehrlingen gehört. Ob für die Person sonst ein Zuschlag anfällt (Arbeitslosenversicherungspflicht), prüft der Satz nicht. -/
theorem neu_pflichtig (abs6 lehrling ab63 : Bool) :
    (frei2026 abs6 lehrling ab63 = true ∧ frei2027 abs6 lehrling = false) ↔
      (abs6 = false ∧ lehrling = false ∧ ab63 = true) := by
  cases abs6 <;> cases lehrling <;> cases ab63 <;> simp [frei2026, frei2027]

/-- Beispiel zu `neu_pflichtig` (Nicht-Leerheit): Eine Person ab 63 ist 2026 frei und 2027 nicht; ein Lehrling ab 63
    bleibt in beiden Jahren frei. -/
example : (frei2026 false false true = true ∧ frei2027 false false = false) ∧
    (frei2026 false true true = true ∧ frei2027 false true = true) := by
  decide

/-! ## Sicht über beide Lesarten der Bezugsgröße (Paket I) -/

/-- Der Zuschlag in Cent nach beiden Lesarten der Bezugsgröße (Annahme 3): erste `zuschlag` (Satz von der Beitragsgrundlage, die Lesart des
    Modells), zweite `zuschlagVomAnteil` (Satz vom Dienstgeberanteil). Keine wählt der Aufruf still; `abhaengig` zeigt, dass die Wahl den
    Betrag ändert. -/
def zuschlagLesarten (bgl satz : Nat) : Grundlagen.Lesarten.Lesartergebnis Nat :=
  Grundlagen.Lesarten.vergleich (zuschlag bgl satz) (zuschlagVomAnteil bgl satz)

/-- **Satz (einig genau dort, wo der Zuschlag ohnehin wegfällt):** Beide Lesarten sind genau dann einig, wenn der Zuschlag nach der
    Beitragsgrundlage 0 Cent beträgt (dann auch der vom Dienstgeberanteil: `vomAnteil_klein`); sonst ist er nach der Lesart vom
    Dienstgeberanteil höchstens ein Zehntel und damit verschieden. Für jeden Betrag und Satz. -/
theorem zuschlagLesarten_einig_gdw (bgl satz : Nat) :
    (zuschlagLesarten bgl satz).istEinig = true ↔ zuschlag bgl satz = 0 := by
  unfold zuschlagLesarten
  rw [Grundlagen.Lesarten.vergleich_einig_gdw]
  have h := vomAnteil_klein bgl satz
  constructor
  · intro e; omega
  · intro e; omega

/-- Beispiele zu `zuschlagLesarten`, beide Ausgänge: Bei 3 000 Euro und 0,1 vH ist der Zuschlag 3,00 Euro oder 0,08 Euro; bei 9,99 Euro
    (2026) fällt er nach beiden Lesarten weg, ebenso bei 0 Euro. -/
theorem zuschlagLesarten_beispiele :
    zuschlagLesarten 300000 satz2026 = .abhaengig 300 8 ∧ zuschlagLesarten 999 satz2026 = .einig 0 ∧
    zuschlagLesarten 0 satz2027 = .einig 0 := by
  decide

end AustrianLawLean.IESG.Zuschlag
