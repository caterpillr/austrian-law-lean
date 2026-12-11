import AustrianLawLean.StVStGermain.Grundsaetze

/-!
# Staatsvertrag von St. Germain: Volksschulunterricht in der Minderheitensprache und öffentliche Mittel (Art 68)

**Karte „Grundrechte“:** Grundrecht: Erleichterungen für Volksschulunterricht in der eigenen Sprache der anderssprachigen österreichischen Staatsangehörigen (Art 68 Satz 1) und angemessener Teil öffentlicher Mittel für Erziehungs-,
Religions- und Wohltätigkeitszwecke der Minderheiten (Art 68 Satz 3). Schablone: kein Gleichheitsprüfschema, sondern ein **Anspruch mit Schwelle**: Die Schwelle „verhältnismäßig beträchtliche Zahl“ ist eine Wertung mit Offen-Ausgang
(AGENTS.md 3.2); der Rang und der Beleg kommen aus `StVStGermain.Grundsaetze` (`Artikel.rechtsfolgeHerleitbar`).

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Staatsvertrag von St. Germain, StGBl. Nr. 303/1920 (Gesetzesnummer 10000044), Art 68 `NOR12000961` (Verfassungsbestimmung nach Art 149 Abs 1 B-VG):

* **Art 68:** „Artikel 68. Was das öffentliche Unterrichtswesen anlangt, wird die österreichische Regierung in den Städten und Bezirken, wo eine verhältnismäßig beträchtliche Zahl anderssprachiger als deutscher österreichischer Staatsangehöriger wohnt, angemessene Erleichterungen gewähren, um sicherzustellen, daß in den Volksschulen den Kindern dieser österreichischen Staatsangehörigen der Unterricht in ihrer eigenen Sprache erteilt werde. Diese Bestimmung wird die österreichische Regierung nicht hindern, den Unterricht der deutschen Sprache in den besagten Schulen zu einem Pflichtgegenstande zu machen. In Städten und Bezirken, wo eine verhältnismäßig beträchtliche Anzahl österreichischer Staatsangehöriger wohnt, die einer Minderheit nach Rasse, Religion oder Sprache angehören, wird diesen Minderheiten von allen Beträgen, die etwa für Erziehung, Religions- oder Wohltätigkeitszwecke aus öffentlichen Mitteln in Staats-, Gemeinde- oder anderen Budgets ausgeworfen werden, ein angemessener Teil zu Nutzen und Verwendung gesichert.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die RIS-Fassung gliedert Art 68 nicht in Absätze; in den Rechtssätzen des VfGH ist von „Art 68 Abs 2“ die Rede (WI-9/79, Normenliste: „StV St Germain 1919 Art68 Abs2“). Welcher Satz damit gemeint ist, ist im gelesenen Rechtssatz nicht angegeben; das Modell spricht von Satz 1 bis 3.

## Rechtsprechung (Rechtssätze des VfGH, gelesen am 11. Dezember 2026)

* **VfGH B251/61** (22. 6. 1962, ECLI:AT:VFGH:1962:B251.1962, Rechtssatz `JFR_19620622_61B00251_01`), im Wortlaut: „Dem Art. 19 StGG ist durch die gemäß Art. 149 B-VG als verfassungsgesetzliche Bestimmungen geltenden Art. 66, 67 und 68 des Staatsvertrages von St. Germain im Zusammenhalt mit Art. 8 B-VG derogiert worden.“
  Das trägt hier nur: Der VfGH behandelt Art 68 als geltende Verfassungsbestimmung; zu Voraussetzungen oder Inhalt von Art 68 sagt der Rechtssatz nichts (siehe `StGG.Volksstaemme`).
* **VfGH WI-9/79** (5. 10. 1981, ECLI:AT:VFGH:1981:WI9.1979, Rechtssatz `JFR_10188995_79WI0009_01`): Der Rechtssatz nennt „Art67 und 68 Abs2 des Staatsvertrages von St. Germain“ und „Wertentscheidung des Verfassungsgesetzgebers zugunsten des Minderheitenschutzes“ (Kärntner Landesverfassung und Landtagswahlordnung, Wahlkreiseinteilung; „keine Bedenken“).
  Das trägt hier nur: Art 68 wird als Prüfungsmaßstab herangezogen.
* **VfGH B160/52** (17. 12. 1952, Rechtssatz `JFR_19521217_52B00160_01`): Art 66, 67 und 68 als verfassungsgesetzliche Bestimmungen (wie B251/61).

Eine Entscheidung, die die Schwelle „verhältnismäßig beträchtliche Zahl“ in Art 68 mit einer Zahl oder einem Prozentsatz füllt, ist **nicht gelesen**. Die 10-Prozent-Marke der Rechtsprechung zu Art 7 Z 3 StV Wien (V124/10, siehe `StVWien.Minderheitenrechte`) gilt für andere Wortlaute (Z 3, „gemischte Bevölkerung“) und wird für Art 68 **nicht** übernommen.

## Modell

* **Satz 1 (`pruefeUnterricht`):** Der Anspruch hängt an drei Dingen: anderssprachige österreichische Staatsangehörige (Tatsache), eine verhältnismäßig beträchtliche Zahl in der Stadt oder dem Bezirk (`betraechtlicheZahl`: Wertung mit Offen-Ausgang, keine Voreinstellung außer `offen`) und der Volksschule als Schulart (Tatsache).
  Ergebnis bei erfüllter Schwelle: `erleichterungenZuGewaehren` (der Wortlaut sagt „angemessene Erleichterungen gewähren, um sicherzustellen“, **nicht** „Unterricht in der Minderheitensprache ist anzubieten“). Ist die Schwelle nach dem Wortlaut nicht erreicht (`nein`), greift Art 68 nicht (`schwelleNichtErreicht`); das ist kein Verbot und kein Hinweis auf andere Normen (Art 7 Z 2 StV Wien, MinderheitenSchulG).
* **Satz 2 (nur Wortlaut, nicht modelliert):** Art 68 hindert die Regierung nicht, Deutsch zum Pflichtgegenstand zu machen. Das gilt nur für Art 68 selbst; andere Normen (Art 7 Z 2 StV Wien) prüft dieses Modul nicht.
* **Satz 3 (`pruefeMittel`):** Betrifft Minderheiten **nach Rasse, Religion oder Sprache** (weiter als Satz 1), in Städten und Bezirken, wo „eine verhältnismäßig beträchtliche Anzahl“ wohnt, und alle Beträge, die für Erziehung, Religions- oder Wohltätigkeitszwecke aus öffentlichen Mitteln ausgeworfen werden. Rechtsfolge nach dem Wortlaut: „ein angemessener Teil zu Nutzen und Verwendung gesichert“.
  Die **Höhe** des angemessenen Teils ist nicht bestimmt und nicht gelesen.
* **Herleitbarkeit (`art68_herleitbar`):** Art 68 hat Verfassungsrang und einen gelesenen Beleg; die Rechtsfolge ist herleitbar (`StVStGermain.Grundsaetze`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

„Verhältnismäßig beträchtliche Zahl“ (Satz 1) und „verhältnismäßig beträchtliche Anzahl“ (Satz 3) sind Wertungen ohne gelesene Zahlengrenze. Jeder Ergebnistyp hat den Ausgang `offen`; `offen` heißt **nicht** „Anspruch besteht“ und **nicht** „Anspruch besteht nicht“.
Ein feststehender Mangel (kein Staatsangehöriger, andere Schulart) schlägt `offen`. Nirgends wird aus einer Zahl, einer Gemeinde oder einer Sprache ein Anspruch abgeleitet.

## Befunde

* **Offene Schwelle ergibt nie einen Anspruch (`schwelle_offen_nie_anspruch`):** Ist offen, ob eine verhältnismäßig beträchtliche Zahl wohnt, ist das Ergebnis `offen`, nicht `erleichterungenZuGewaehren`.
* **Der Wortlaut garantiert nicht den Unterricht, sondern Erleichterungen (`ergebnis_nur_erleichterungen`):** Das Modell hat keinen Ausgang „Anspruch auf Unterricht in der Minderheitensprache“.
* **Satz 3 ist weiter als Satz 1 (`mittel_auch_fuer_religion`):** Eine Minderheit nach Religion (nicht nach Sprache) kann sich auf Satz 3 berufen, nicht auf Satz 1.
* **Schwelle verfehlt ist kein Verbot (`schwelle_verfehlt_nicht_unzulaessig`):** `schwelleNichtErreicht` ist weder „zulässig“ noch „unzulässig“ zu lesen.

## Spannungen

Keine in diesem Modul. Das Verhältnis von Art 68 zum Elementarunterricht nach Art 7 Z 2 StV Wien (anderer Wortlaut, strengere Rechtsprechung) steht in `StVWien.Minderheitenrechte`.

## Nicht modelliert

* Welche Erleichterungen „angemessen“ sind, und die Höhe des „angemessenen Teils“ öffentlicher Mittel (nicht gelesen).
* Das Verhältnis zum MinderheitenSchulG für Kärnten und zum Minderheiten-Schulwesen im Burgenland (nicht gelesen; das RIS verweist in der Anmerkung darauf).
* Die Zahl, ab der eine Zahl „verhältnismäßig beträchtlich“ ist: keine Entscheidung gelesen; deshalb bleibt die Wertung dem Aufrufer.
* Die Rechtsprechung der Gerichte außerhalb des VfGH und des EGMR.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVStGermain.Volksschule

open Grundlagen.Wertung
open StVStGermain.Grundsaetze (Artikel)

/-- Ergebnis der Prüfung von Art 68 Satz 1. -/
inductive UnterrichtErgebnis where
  /-- Nicht anderssprachige österreichische Staatsangehörige oder keine Volksschule: Art 68 Satz 1 nicht eröffnet. -/
  | nichtBetroffen
  /-- Die Schwelle „verhältnismäßig beträchtliche Zahl“ ist nach dem Wortlaut nicht erreicht: Satz 1 greift nicht. Kein Verbot und keine Aussage über andere Normen. -/
  | schwelleNichtErreicht
  /-- Die Schwelle ist erreicht: nach dem Wortlaut „angemessene Erleichterungen“ zu gewähren, um den Unterricht in der eigenen Sprache sicherzustellen. Nicht: Anspruch auf einen bestimmten Unterricht. -/
  | erleichterungenZuGewaehren
  | offen
  deriving DecidableEq, Repr

/-- **Art 68 Satz 1.** `anderssprachigerStaatsangehoeriger` und `volksschule` sind Tatsachen; `betraechtlicheZahl` ist eine Wertung ohne gelesene Zahlengrenze. -/
def pruefeUnterricht (anderssprachigerStaatsangehoeriger volksschule : Bool) (betraechtlicheZahl : Wertung) : UnterrichtErgebnis :=
  if anderssprachigerStaatsangehoeriger = false ∨ volksschule = false then .nichtBetroffen
  else match betraechtlicheZahl with
    | .nein => .schwelleNichtErreicht
    | .ja => .erleichterungenZuGewaehren
    | .offen => .offen

theorem unterricht_alle_ausgaenge :
    pruefeUnterricht false true .ja = .nichtBetroffen ∧ pruefeUnterricht true false .ja = .nichtBetroffen ∧
    pruefeUnterricht true true .nein = .schwelleNichtErreicht ∧ pruefeUnterricht true true .ja = .erleichterungenZuGewaehren ∧
    pruefeUnterricht true true .offen = .offen := by
  decide

/-- **Offene Schwelle ergibt nie einen Anspruch:** Ist offen, ob eine verhältnismäßig beträchtliche Zahl wohnt, ist das Ergebnis nie `erleichterungenZuGewaehren`. -/
theorem schwelle_offen_nie_anspruch (a v : Bool) : pruefeUnterricht a v .offen ≠ .erleichterungenZuGewaehren := by
  cases a <;> cases v <;> decide

/-- Wo die Schwelle erreicht ist und es eine Volksschule gibt, ergibt sich genau dann `erleichterungenZuGewaehren`, wenn die Schwelle `ja` ist. -/
theorem erleichterungen_genau_bei_schwelle (z : Wertung) :
    pruefeUnterricht true true z = .erleichterungenZuGewaehren ↔ z = .ja := by
  cases z <;> simp [pruefeUnterricht]

/-- **Verfehlte Schwelle ist kein Verbot:** Es gibt keinen Ausgang „unzulässig“; `schwelleNichtErreicht` ist vom Ausgang „zu gewähren“ verschieden und hat keinen Ausgang des Typs „Verbot“ neben sich. -/
theorem schwelle_verfehlt_nicht_unzulaessig :
    pruefeUnterricht true true .nein ≠ .erleichterungenZuGewaehren ∧ pruefeUnterricht true true .nein ≠ .offen := by
  decide

/-- **Ergebnis nur Erleichterungen:** Die einzige bejahende Aussage von Satz 1 ist `erleichterungenZuGewaehren`; sie hängt nicht an der Art der Erleichterung. -/
theorem ergebnis_nur_erleichterungen (a v : Bool) (z : Wertung) (h : pruefeUnterricht a v z = .erleichterungenZuGewaehren) :
    a = true ∧ v = true ∧ z = .ja := by
  cases a <;> cases v <;> cases z <;> simp_all [pruefeUnterricht]

-- **Satz 2** (Art 68) hindert die Regierung nicht, den Unterricht der deutschen Sprache zum Pflichtgegenstand zu machen. Das ist reiner Wortlaut ohne Prüfschritt und wird nicht als Konstante nachgebildet (eine `Wertung := .ja` mit `rfl`-Beweis wäre ein trivialer Satz); es gilt nur für Art 68, nicht für andere Normen.

/-- Ergebnis der Prüfung von Art 68 Satz 3. -/
inductive MittelErgebnis where
  /-- Keine Minderheit nach Rasse, Religion oder Sprache oder kein Staatsangehöriger: Satz 3 nicht eröffnet. -/
  | nichtBetroffen
  /-- Der Betrag dient nicht Erziehungs-, Religions- oder Wohltätigkeitszwecken oder stammt nicht aus öffentlichen Mitteln: Satz 3 greift nicht. -/
  | nichtErfasst
  /-- Die Schwelle ist nicht erreicht: Satz 3 greift nicht. -/
  | schwelleNichtErreicht
  /-- Nach dem Wortlaut ist der Minderheit „ein angemessener Teil“ gesichert. Die Höhe ist nicht bestimmt. -/
  | angemessenerTeilGesichert
  | offen
  deriving DecidableEq, Repr

/-- **Art 68 Satz 3.** `minderheitsangehoerig` (Staatsangehörige, die einer Minderheit nach Rasse, Religion oder Sprache angehören) und `zweckUndMittelErfasst` (Erziehung, Religion oder Wohltätigkeit; öffentliche Mittel) sind Tatsachen; die Anzahl ist eine Wertung. -/
def pruefeMittel (minderheitsangehoerig zweckUndMittelErfasst : Bool) (betraechtlicheAnzahl : Wertung) : MittelErgebnis :=
  if minderheitsangehoerig = false then .nichtBetroffen
  else if zweckUndMittelErfasst = false then .nichtErfasst
  else match betraechtlicheAnzahl with
    | .nein => .schwelleNichtErreicht
    | .ja => .angemessenerTeilGesichert
    | .offen => .offen

theorem mittel_alle_ausgaenge :
    pruefeMittel false true .ja = .nichtBetroffen ∧ pruefeMittel true false .ja = .nichtErfasst ∧
    pruefeMittel true true .nein = .schwelleNichtErreicht ∧ pruefeMittel true true .ja = .angemessenerTeilGesichert ∧
    pruefeMittel true true .offen = .offen := by
  decide

/-- **Satz 3 ist weiter als Satz 1:** Auch eine Minderheit nach Religion (nicht nur nach Sprache) fällt unter Satz 3; die Prüfung kennt die Sprache gar nicht als Voraussetzung. Satz 1 verlangt „anderssprachige“ Staatsangehörige. -/
theorem mittel_auch_fuer_religion : pruefeMittel true true .ja = .angemessenerTeilGesichert ∧ pruefeUnterricht false true .ja = .nichtBetroffen := by
  decide

/-- **Offene Anzahl ergibt nie einen gesicherten Anteil.** -/
theorem anzahl_offen_nie_gesichert (m z : Bool) : pruefeMittel m z .offen ≠ .angemessenerTeilGesichert := by
  cases m <;> cases z <;> decide

/-- Art 68 hat Verfassungsrang und einen gelesenen Beleg: die Rechtsfolge ist herleitbar. -/
theorem art68_herleitbar : Artikel.art68.rechtsfolgeHerleitbar = .ja := by decide

end AustrianLawLean.StVStGermain.Volksschule
