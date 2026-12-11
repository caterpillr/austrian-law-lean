import AustrianLawLean.VoGrG.Amtssprache
import AustrianLawLean.VoGrG.Topographie

/-!
# Fall 7.22: Minderheitensprache vor Amt (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keine Entscheidung dazu. Er zeigt nur, wie `VoGrG.Amtssprache` (drei Grundlagen für den Gebrauch einer Minderheitensprache vor Gericht oder Behörde: Art 66 Satz 4 des Staatsvertrags von St. Germain,
Art 7 Z 3 Satz 1 des Staatsvertrags von Wien, § 13 des Volksgruppengesetzes) an einem Sachverhalt arbeitet, samt den Folgen für Dolmetscher, Zustellung und rechtliches Gehör (§§ 15 bis 17 VoGrG, VfGH B610/12). Alle Wertungen unten sind **Annahmen des Falls**, keine Aussagen über die Rechtslage.
**Die Listen der Anlage 2 sind nicht nachgebildet**; dass ein Gericht darin steht, ist eine Annahme. Als Beispiel für eine Behörde der Anlage 2 (Kroatisch, Burgenland, Bezirksgerichte) nennt der Wortlaut der Anlage 2 Z I B 1 unter anderem das Bezirksgericht Oberwart; die Stelle ist wörtlich gelesen, der Fall bezieht sich nur auf diese Einordnung, nicht auf einen Vorgang dort.

## Sachverhalt

Person A ist österreichische Staatsangehörige, lebt im Burgenland und spricht Kroatisch; Deutsch spricht A nicht (Annahme) und möchte in einem Verfahren vor dem Bezirksgericht in der Sprache der kroatischen Volksgruppe sprechen. Das Bezirksgericht liegt in einem Gerichtsbezirk mit kroatischer oder gemischter Bevölkerung
und steht in der Anlage 2 des Volksgruppengesetzes (Annahme). Der Richter spricht nicht Kroatisch (Annahme der Variante E).

Varianten: (A) wie beschrieben; (B) die Behörde steht nicht in der Anlage 2 (Bundesbehörde mit Sitz im Burgenland), aber der Verkehr wird durch die Sprache erleichtert; (C) Person C spricht Slowakisch, ist deutschsprechend und steht in keinem Bezirk der Anlagen; (D) das Gericht stellt eine Entscheidung nur auf Deutsch zu, obwohl A die Sprache im Verfahren verwendet hat;
(E) der Richter ist der Sprache nicht mächtig; (F) offene Voraussetzungen (Bezirk, Anlage 2).

Darf A vor Gericht Kroatisch sprechen, und was folgt, wenn das Gericht nicht danach handelt?

## Was der Fall zeigt

* **Haupt: alle drei Grundlagen tragen (`haupt_alle_ja`):** A ist Staatsangehörige und nicht deutschsprechend (Art 66 Satz 4: angemessene Erleichterungen), der Gerichtsbezirk hat kroatische oder gemischte Bevölkerung (Art 7 Z 3 Satz 1 StV Wien) und das Gericht steht in der Anlage 2 (§ 13 Abs 1 und 2). Das Ergebnis `ja` heißt **nur**: Im Modell mit diesen Annahmen trägt mindestens eine Grundlage.
  Die Grundlagen haben verschiedenen Inhalt: Art 66 Satz 4 gibt nur „angemessene Erleichterungen“, Art 7 Z 3 und § 13 geben die zusätzliche Amtssprache (G55/87).
* **Eine andere Behörde (`variante_b_abs3`):** Steht die Behörde nicht in der Anlage 2, kann sie die Sprache nach § 13 Abs 3 verwenden, „wenn dies den Verkehr mit Personen erleichtert“ (`verwendungZulaessig`); das ist ein „können“, keine Pflicht. Fehlt die Erleichterung, trägt Abs 3 nicht (`keineGrundlageInAbs3`), auch wenn die beiden anderen Grundlagen bestehen.
* **Eine nicht genannte Sprache (`variante_c_slowakisch`):** § 13 nennt nur Kroatisch, Slowenisch und Ungarisch; für Slowakisch gibt es nach dem Modell keine der drei Grundlagen, **auch wenn § 1 Abs 1 neu die slowakische Volksgruppe als autochthon nennt** (`VoGrG.Volksgruppen`). Das heißt nicht „Slowakisch ist verboten“, sondern „keine der drei Grundlagen“ (`nein` nur in diesem Sinn).
  Wäre die Person nicht deutschsprechend, bliebe Art 66 Satz 4 (`variante_c_nicht_deutschsprechend`).
* **Nur deutsch zugestellt (`variante_d_nicht_erlassen`):** Hat die Partei das Recht und die Sprache im Verfahren verwendet, gilt ein nur in deutscher Sprache zugestellter Bescheid nach VfGH B610/12 (Rechtssatz) als nicht erlassen (§ 16: „in dieser Sprache und in deutscher Sprache auszufertigen“). Der Verstoß gilt nach § 17 Abs 1 als Verletzung des rechtlichen Gehörs.
* **Dolmetscher (`variante_e_dolmetscher`):** Ist der Richter der Sprache nicht mächtig, ist ein Dolmetscher beizuziehen (§ 15 Abs 3); ein zweisprachiger Richter ist nicht geschuldet (B1085/07).
* **Offene Voraussetzungen (`variante_f_offen`):** Sind Bezirk und Anlage offen, ist das Ergebnis `offen`; die Person ist aber als nicht deutschsprechende Staatsangehörige durch Art 66 Satz 4 gedeckt, wenn die Staatsangehörigkeit feststeht. Das Modell macht daraus nicht „zulässig“ oder „unzulässig“.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Wortlaut und Rechtsprechung stehen in `StVStGermain/Gleichheit.lean` (Art 66 Satz 4, `NOR12000959`), `StVWien/Minderheitenrechte.lean` (Art 7 Z 3 Satz 1, `NOR12005177`) und `VoGrG/Amtssprache.lean` (§§ 13 bis 17, `NOR40129756`, `NOR12008777`, `NOR40129757`,
`NOR12008779`, `NOR40129758`; Anlage 2 `NOR40130398`). Judikatur (dort zitiert): VfGH G55/87 ua, B610/12 ua, E517/2018 ua, B1085/07.

## Nicht modelliert

* Die Listen der Anlage 2, die Änderung ab 1. 1. 2027 (Z II lit B und C neu, Kroatisch nicht betroffen), § 14 (Übersetzung von Anbringen), § 15 Abs 4 (Verhandlung nur in der Volksgruppensprache) und Abs 5 (Protokoll), § 17 Abs 2 und 3 (Nichtigkeit im Straf- und Verwaltungsverfahren).
* Das Prozessrecht (Zeugen, Verteidiger, Kosten der Dolmetscher), die Frage, ob die Person „jedermann“ im Sinn von G55/87 ist, wenn sie keine Staatsangehörige wäre, und ob die Wertungen tatsächlich vorliegen: Annahmen des Falls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.MinderheitensprachVorAmt

open AustrianLawLean.VoGrG.Amtssprache

/-- **Haupt:** Staatsangehörige, nicht deutschsprechend, Kroatisch, Burgenland, Bezirk mit kroatischer oder gemischter Bevölkerung, Gericht in der Anlage 2: alle drei Grundlagen `ja`. -/
theorem haupt_alle_ja :
    gerichtssprache true .nein .kroatisch .burgenland .ja .ja .nein = { stGermain := .ja, stvWien := .ja, voGrG := .ja } ∧
    (gerichtssprache true .nein .kroatisch .burgenland .ja .ja .nein).mindestensEineGrundlage = .ja := by
  decide

/-- **Variante B:** Die Behörde steht nicht in der Anlage 2: Erleichtert die Sprache den Verkehr, ist die Verwendung nach Abs 3 zulässig; sonst trägt Abs 3 nicht, die beiden anderen Grundlagen bleiben. -/
theorem variante_b_abs3 :
    pruefeParagraph13 .kroatisch .nein .ja = .verwendungZulaessig ∧
    pruefeParagraph13 .kroatisch .nein .nein = .keineGrundlageInAbs3 ∧
    gerichtssprache true .nein .kroatisch .burgenland .ja .nein .nein = { stGermain := .ja, stvWien := .ja, voGrG := .nein } ∧
    (gerichtssprache true .nein .kroatisch .burgenland .ja .nein .nein).mindestensEineGrundlage = .ja := by
  decide

/-- **Variante C:** Slowakisch ist in § 13 nicht genannt; eine deutschsprechende Person in einem Land außerhalb von Art 7 StV Wien hat keine der drei Grundlagen (`nein` heißt nur das). -/
theorem variante_c_slowakisch :
    pruefeParagraph13 .slowakisch .ja .ja = .spracheNichtGenannt ∧
    gerichtssprache true .ja .slowakisch .anderes .nein .nein .nein = { stGermain := .nein, stvWien := .nein, voGrG := .nein } ∧
    (gerichtssprache true .ja .slowakisch .anderes .nein .nein .nein).mindestensEineGrundlage = .nein := by
  decide

/-- **Variante C, nicht deutschsprechend:** Dann bleibt Art 66 Satz 4 (angemessene Erleichterungen). -/
theorem variante_c_nicht_deutschsprechend :
    gerichtssprache true .nein .slowakisch .anderes .nein .nein .nein = { stGermain := .ja, stvWien := .nein, voGrG := .nein } := by
  decide

/-- **Variante D:** Nur deutsch zugestellt, obwohl die Partei das Recht hat und die Sprache verwendet hat: nach B610/12 nicht erlassen; der Verstoß verletzt das rechtliche Gehör (§ 17 Abs 1). Wurde in beiden Sprachen zugestellt, kein sprachlicher Mangel. -/
theorem variante_d_nicht_erlassen :
    pruefeZustellung .ja false = .nichtErlassenSprache ∧ folgeVerstoss .ja = .rechtlichesGehoerVerletzt ∧
    pruefeZustellung .ja true = .sprachlichKeinMangel ∧ pruefeZustellung .offen false = .offen := by
  decide

/-- **Variante E:** Ist der Richter der Sprache nicht mächtig, ist ein Dolmetscher beizuziehen; ist er mächtig, nicht. -/
theorem variante_e_dolmetscher :
    dolmetscherBeizuziehen false = true ∧ dolmetscherBeizuziehen true = false := by
  decide

/-- **Variante F:** Sind Bezirk und Anlage offen, bleibt das Ergebnis `offen` an diesen Stufen; Art 66 Satz 4 trägt bei feststehender Staatsangehörigkeit und fehlender Deutschkenntnis. Ist auch die Deutschkenntnis offen, ist das Gesamtergebnis `offen`. -/
theorem variante_f_offen :
    gerichtssprache true .nein .kroatisch .burgenland .offen .offen .nein = { stGermain := .ja, stvWien := .offen, voGrG := .offen } ∧
    (gerichtssprache true .nein .kroatisch .burgenland .offen .offen .nein).mindestensEineGrundlage = .ja ∧
    (gerichtssprache true .offen .kroatisch .burgenland .offen .offen .nein).mindestensEineGrundlage = .offen := by
  decide

end AustrianLawLean.Faelle.MinderheitensprachVorAmt
