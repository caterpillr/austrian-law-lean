# Semantisches Review vom 28. Dezember 2026: Gem-VBG Salzburg, Bezug, Dienstzeit, Vorrückung, Nebengebühren, Mandat
Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft. Umfang:
`SbgGVBG/{Vorrueckung,Bezug,Ruhezeit,Nebengebuehren,Mandat}.lean`, `Fragen/GemeindedienstSbgBezug.lean`. Erst Normtext und Fragen mit eigenen Antworten, dann der Code. Kein Build; die
Ergebnisse sind aus den Definitionen abgeleitet. Die zehn Fragen-Antworten stimmen mit dem eigenen Ergebnis überein (unter den dort genannten Annahmen).

**Funde: Klasse 1: 4, Klasse 2: 4, Klasse 3: 5, Klasse 4: 3.**

## Klasse 1: falsches Ergebnis
**1.1 `Nebengebuehren.verguetung` (Z. 123): § 70 Abs 4 fehlt.** Mit der Verwendungszulage nach § 70 Abs 1 Z 3 (Leitung, Verantwortung) gelten „alle Mehrleistungen … in zeitlicher und
mengenmäßiger Hinsicht als abgegolten“ (außer Pflegedienstleitung, Verwaltung eines Seniorenwohnheims; Grenzwert im Katalog der Gemeinde möglich). Gegenbeispiel: Amtsleiterin mit dieser
Zulage, `.ueberstunde .geld 173200 40` gibt 1500 Cent. Das Modul nennt § 70 nirgends. Vorschlag: Eingabe oder ausgewiesene Annahme mit Ausgang „abgegolten“ bzw. offen.
**1.2 `Mandat.hoechststunden` (Z. 101): Vollbeschäftigung fehlt.** § 60 Abs 2 gibt freie Zeit nur „bei Vertragsbediensteten, die im Zeitpunkt der Übernahme der Funktion vollbeschäftigt
sind“. Die Funktion gibt auch einer Teilzeitbeschäftigten `some 56`; weder Kopf noch „Nicht modelliert“ nennen die Voraussetzung.
**1.3 `Vorrueckung.pflegeMonate` (Z. 213): Doppelanrechnung.** § 76 Abs 4: „Eine mehrfache Anrechnung ein und desselben Zeitraumes gemäß Abs 2, 3 und 3a ist nicht zulässig.“ Zwillinge, je 72
Monate im selben Zeitraum: `pflegeMonate [72, 72] = 144`, höchstens 72 sind zulässig. Das Verbot steht nirgends im Modul. Vorschlag: nur nicht überlappende Zeiten als ausgewiesene Annahme,
oder Zeiträume als Eingabe.
**1.4 `Bezug.bezugNachAustritt` (Z. 88): Ende des Zeitraums fehlt.** § 84 Abs 3 gibt den Anspruch nur für den Zeitraum bis zum Ablauf der Vertragszeit oder zur Beendigung durch
ordnungsmäßige Kündigung. `bezugNachAustritt .ja 100 300000 0 = some 300000`, gleich wie lang die Kündigungsfrist wäre. Vorschlag: Parameter für die Länge des Zeitraums, danach `some 0`.

## Klasse 2: Widerspruch oder still entschieden
**2.1 § 75 Abs 2 Satz 2 fehlt** (`Vorrueckung.vorrueckungstermin`, Z. 97, und Kopf). Vordienstzeiten Neuanzustellender sind so festzulegen, „dass sich nach Dienstbeginn stets ein 1. Jänner
oder ein 1. Juli“ ergibt. Das Beispiel `⟨2026,3,15⟩ → 1. 4. 2028` zeigt ohne Hinweis einen anderen Termin; der Satz steht weder im Kopf noch unter „Nicht modelliert“ (nur „der Zusatz“ wird
erwähnt).
**2.2 `Nebengebuehren.auszahlung` (Z. 221): 2014 abgeschnitten.** Kopf: „§ 104: ab dem 1. Juni 2014“; Code `j.jahr < 2015 → none`, Docstring „`none` vor 2014“. `auszahlung ⟨2014, 8⟩ = none`,
obwohl Jänner 2015 folgt.
**2.3 § 76: frühere Fassung verschwiegen** (Kopf `Vorrueckung`, Z. 40). Der Kopf sagt „§§ 75 bis 77 gelten … seit dem 1. Jänner 2016“. 55 %, die Höchstmaße und Abs 3a in dieser Form gelten
seit 1. Jänner 2019 (§ 130 Abs 13); 2016 bis 2018 waren es 60 % mit Ausschluss von Studien- und Schulzeiten in Z 1. Die Funktionen haben keinen Stichtag, und der Kopf nennt das nicht.
**2.4 Höchstmaß in Abs 3a still als Zeitraum-Deckel** (`pflegeMonate`). Derselbe Wortlaut „maximal … angerechnet“ wird in Abs 3 als offen geführt (Zeitraum oder Anrechnung), hier ohne Lesart
auf den Zeitraum festgelegt.

## Klasse 3: fehlende Fälle, überzogen
**3.1 §§ 95, 96:** Journaldienstzulage und Bereitschaftsentschädigung stehen „an Stelle“ der Vergütungen nach §§ 92 und 94. „Nicht modelliert“ nennt die Paragraphen, nicht aber, dass
`verguetung` und `sonntagsZuschlag` dort nicht gelten.
**3.2 `Ruhezeit.nachtschwerEingehalten` (Z. 132):** keine Eingabe für Nachtarbeit oder Nachtschwerarbeit (Verordnung). `nachtschwerEingehalten musterStellung [600] = some false` auch für
reine Tagarbeit. Annahme nennen oder Parameter führen.
**3.3 Befund `Ruhezeit`, Z. 46:** Die Amtsleiterin habe „wohl aber den Anspruch auf ärztliche Untersuchung nach § 34 Abs 3“. Abs 3 gilt nur für Nachtarbeiterinnen und Nachtarbeiter, und nur
auf eigenen Wunsch.
**3.4 `Bezug.unterbrechungGilt` (Z. 151):** Kommt die Ablehnung nach zwölf Monaten, ist das Ergebnis immer `none`, auch wenn die Klage schon innerhalb von drei Monaten nach Ablauf der zwölf
Monate und vor der Ablehnung eingebracht war (dann gilt die Unterbrechung nach jeder Lesart).
**3.5 `Bezug.monatsauszahlung` (Z. 109):** „spätestens aber am Ende des Dienstverhältnisses“ (§ 86 Abs 1) fehlt und steht nicht unter „Nicht modelliert“.

## Klasse 4: Prosa
* `Vorrueckung`, Befunde Z. 66: „Fünf Jahre Hochschulstudium zählen nach der einen Lesart 33 Monate“; fünf Jahre zählen nach beiden Lesarten 33. Gemeint sind sieben Jahre (33 gegen 46,2).
* `Nebengebuehren`, Z. 47: Die Lesart zum 738. Lebensmonat beschreibt keine Rechnung; `lebensmonate` ist Eingabe.
* `Mandat`: § 60 Abs 2 wurde durch LGBl 66/2026 nicht geändert (§ 130 Abs 32 nennt nur § 60 Abs 1); „vor dem 16. Juli 2026 `none`“ ist vorsichtig, aber enger als nötig. Die Lesart „zweite
  Gemeinderäte über 8.000: 56“ hat keinen Satz zur Gegenlesart (42).

## Lesarten, ohne Fund
Vorrückungstermin samt Schalttag, Deckel Abs 3, Mitteilungs- und Nachweisfrist, „rückwirkend“ in § 77 Abs 7, Dreißigstel, Arbeitstag, Verjährung (Verschiebung nach `Grundlagen.Fristende`,
ausgewiesen), Jubiläum-Übergang 2026/2027, Stichtag 16. 7. 2026 (§§ 92, 94 gegen die Altfassungen nachgelesen).

## Prüfblatt und Judikatur
* Nachgelesen: §§ 89 und 91 wirken nicht auf die gerechneten Regeln (§ 89 nur anteiliger Bezug, § 91 nur Pauschalen). Dagegen stimmt „keine Wirkung“ für 61 bis 74 nicht (§ 70 Abs 4, Fund
  1.1) und für 95, 96 nicht (Fund 3.1).
* Wiederholt: Norm-Suche „Gem-VBG“ in Justiz, VwGH, LVwG je ohne Treffer; Justiz-Wortsuche 9 Treffer (2 Rechtssätze, 7 Entscheidungen). Stimmt. Die Volltexte sind auch hier nicht gelesen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 § 70 Abs 4 | `abgegolten70` neu; `verguetung` gibt bei abgegoltener Stunde 0, `sonntagsZuschlag` mit Zulage nach § 70 Abs 1 Z 3 `none` (Lesart im Kopf). |
| 1.2 Vollbeschäftigung | `hoechststunden` hat die Eingabe `vollbeschaeftigt`; ohne sie 0 Stunden freie Zeit. |
| 1.3 Doppelanrechnung | `pflegeHundertstel` nimmt nur Monate, die nicht schon anders angerechnet werden (Annahme an die Eingabe, im Docstring und unter „Nicht modelliert“). |
| 1.4 Ende des Zeitraums | `bezugNachAustritt` hat die Eingabe `zeitraumMonate`; danach 0. |
| 2.1 § 75 Abs 2 Satz 2 | Im Kopf zitiert, `terminNeuanstellung` neu. |
| 2.2 § 104 ab Juni 2014 | `auszahlung` gibt ab Juni 2014 ein Ergebnis. |
| 2.3 § 76 vor 2019 | Stichtag in `dienstverwandtHundertstel` und `pflegeHundertstel`, davor `none`; Kopf nennt die frühere Fassung. |
| 2.4 Höchstmaß Abs 3a | Beide Lesarten gerechnet, sonst `none`. |
| 3.1 §§ 95, 96 | Im Kopf, in den Docstrings und unter „Nicht modelliert“. |
| 3.2 Nachtschwerarbeit | `nachtschwerEingehalten` verlangt Nachtarbeit und Nachtschwerarbeit als Eingaben. |
| 3.3 ärztliche Untersuchung | Halbsatz im Befund gestrichen. |
| 3.4 späte Ablehnung | `unterbrechungGilt` rechnet beide Beginne und ist nur dann `none`, wenn sie verschieden ausgehen. |
| 3.5 Ende des Dienstverhältnisses | `monatsauszahlung` hat die Eingabe `ende`; die vorzeitige Auszahlung steht unter „Nicht modelliert“. |
| 4 Befund Studium | Auf sieben Jahre berichtigt. |
| 4 Lebensmonat | Lesart neu gefasst: Eingabe, keine Rechnung. |
| 4 § 60 | `none` vor dem 16. Juli 2026 bleibt, die früheren Fassungen sind nicht gelesen; Gegenlesart als `zweiteWeiteLesart` mit Satz `zweite_lesarten`. |
| Prüfblatt | §§ 70, 95 und 96 wirken auf §§ 92 und 94; berichtigt. |
