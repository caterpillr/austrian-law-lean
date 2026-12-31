# Review: Finanzgebarung (K-SpvG mit DV, Vbg SpekVG, Oö. FGSVG mit Bundesschatz-VV)

**Datum:** 31. 12. 2026, nach `.agents/skills/semantische-pruefung/SKILL.md`. Nichts gebaut; Gegenbeispiele von Hand aus den Definitionen; `tools/zitate.py` über die drei Module: OK.
**Vorgehen:** Zuerst Gesetzestexte und Fragen gelesen und selbst beantwortet, Adressaten je Regel bestimmt, dann die Modelle verglichen.
**Klassen:** 1 = verdrehte Ungleichung oder Rundung; 2 = sachlicher Widerspruch zu Text oder Prosa; 3 = überzogen oder nicht mitbewiesen; 4 = kleinere Unschärfe.

## Klasse 1

Kein Fund.

## Klasse 2

1. `AustrianLawLean/KtnSpvG/Gesetz.lean`, `## Befunde`, Zeile 41 (§ 9 mit DV): „Gemeinden unter 5 000 Einwohnern und, bei wenigen einfachen Geschäften, andere Rechtsträger außer dem Land sind ausgenommen“. Für kleine Gemeinden steht keine Bedingung; § 3 Abs 1 Z 1 DV nimmt sie aber nur aus, „wenn diese ausschließlich nachstehende Finanzgeschäfte betreiben“. Gegenbeispiel: Gemeinde mit 3 000 Einwohnern und einem Zinstausch ist nicht ausgenommen (`dvAusnahme` rechnet richtig `nein`). **Vorschlag:** „Ausgenommen sind, wenn sie ausschließlich die in § 3 Abs 1 genannten einfachen Geschäfte betreiben: Gemeinden unter 5 000 Einwohnern (Z 1) sowie Gemeinden, Gemeindeverbände und andere Rechtsträger außer dem Land (Z 2; Kapitalmarktdarlehen und Leasing höchstens drei im Jahr, vorab genehmigt und berichtet).“

## Klasse 3

2. `KtnSpvG/Gesetz.lean`, `uebergangRollierung`: `e.angehoert` wird für jeden Rechtsträger verlangt. § 16 Abs 2 Satz 2 nennt nur das Land und die Rechtsträger nach § 1 Abs 1 Z 2 und 3; sichergestellte Rechtsträger (§ 16 Abs 1 Z 2 lit c mit § 12 Abs 5 Z 2) haben keine Anhörungspflicht. Gegenbeispiel: ein solcher Rechtsträger mit begründetem späterem Endtermin ohne Anhörung erhält `nein`. **Vorschlag:** im Doc-Kommentar als Lesart nennen (`angehoert := true`, wo keine Anhörung vorgesehen ist) oder den Träger als Eingabe führen.
3. `KtnSpvG/Gesetz.lean`, `drittenSteht gewaehr := gewaehr`: eine Identität ist nach AGENTS.md kein Modell; kein Satz, kein `@key 20000315/p10/abs1`. Der Vorbehalt „soweit eine Verordnung nach § 9 Abs 3 nicht anderes bestimmt“ und der Adressatenkreis (§ 1 Abs 1 und sichergestellte) stehen nicht in der Rechnung. **Vorschlag:** Funktion streichen, § 10 unter „Nicht modelliert“ führen (auch Modultabelle anpassen).

## Klasse 4

4. `KtnSpvG`, Befunde § 12: „Land und Rechtsträger nach § 1 Abs 1 Z 3 berichten“ lässt die sichergestellten Rechtsträger weg (§ 12 Abs 1; das Modell hat sie).
5. `VbgSpekVG`, Befunde § 4 Abs 2: „Anders als in Kärnten gibt es hier keine Zwischenveranlagung.“ Das Gesetz verbietet die Zwischenveranlagung nicht, es hat nur keine Ausnahme vom Kreditverbot für sie. **Vorschlag:** „keine Ausnahme für eine Zwischenveranlagung“.
6. `darlehenZweckSteht` (Vbg, Oö): Der Doc-Kommentar sagt nicht, dass das Zweckverbot nach § 4 Abs 3 sinngemäß auch für Anleihen gilt (Oö auch für sonstige Formen der Fremdfinanzierung); `@key p4/abs3` steht nur an `waehrungSteht`.
7. Prüfblatt: „§ 14 Inkrafttreten: ohne Wirkung im Modell“ (Oö, Vbg) trifft nicht zu, `inkraft` wirkt in `veranlagungSteht`. K §§ 13, 14 und Oö § 12 nochmals gelesen: Einordnung zutreffend.

## Geprüft

* Adressaten: K § 1 Abs 1 und 2, DV § 3 (Land, Gemeinde, Verband, Z 3, sichergestellt), §§ 12, 17; Vbg und Oö § 8 Abs 2 (Land nie), § 13: außer Befunden 1, 2, 4 ohne Fund. Kein Land-fremdes Recht übertragen.
* Frühere Fassungen K §§ 3, 6, 12 (`LKT40012211`, `…214`, `…220`) gegen Stichtage; Oö § 6 und Bundesschatz-VV (12. 5. 2026); Vbg LGBl. Nr. 33/2014 (Inkrafttreten 1. 7. 2014).
* Alle neun Fragen stimmen mit meinen Antworten aus Schritt 1 überein.
* Sätze gegen Doc-Kommentare (Nominale, Laufzeit, 70 %, 4 999/5 000, 3/4 Transaktionen, Übergangsfristen): ohne weiteren Fund.

## Erledigung

* Klasse 2 behoben (Befund zu § 9 nennt die Bedingung).
* Klasse 3: Lesart zur Anhörung im Docstring; `drittenSteht` gestrichen, § 10 Abs 1 unter ‚Nicht modelliert‘.
* Klasse 4: Berichtspflichtige und Zwischenveranlagung berichtigt; die übrigen Punkte offen gelassen.
