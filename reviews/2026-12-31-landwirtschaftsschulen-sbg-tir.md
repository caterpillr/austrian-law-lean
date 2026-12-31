# Review landwirtschaftsschulen-1 (nur gelesen; Sbg = SbgLWSchG/Berufsschulpflicht.lean, Tir = TirLWSchG/..., Fr = Fragen/LandwirtschaftsschulenSbgTir.lean)

## Funde (Klasse | Datei:Zeile | Gesetzestext | Änderung)
1 | Sbg:98-123,147 | § 25 Abs 1: „Jugendliche mit physischer oder psychischer Behinderung“ | Alterseingabe fehlt: erwachsener Lehrling mit unzumutbar=.ja erhält befreiungGeboten (Abs 1 S 1 erfasst ihn nicht; höchstens S 2 „kann“). Feld jugendlich (oder mitBehinderung) ergänzen, sonst nicht befreiungGeboten.
1 | Sbg:133-137,187; Befund 54 | § 59 Abs 1: „zum Aufsteigen ... nicht berechtigt ist, darf ... wiederholen, soweit im Abs 3 nicht anderes bestimmt ist“; Abs 2 (Berechtigte nur auf Ansuchen, mit Voraussetzungen); Abs 3 (nicht über die Höchstdauer) | „bisher=0 → ja, unabhängig von Ansuchen und Gründen“ ist falsch; § 60 Abs 2 S 1 ist nur eine Grenze. § 59 als Voraussetzung/Eingabe aufnehmen oder Ergebnis als „nicht durch § 60 ausgeschlossen“ benennen; § 59 auch unter „Nicht modelliert“ (fehlt ganz).
1 | Sbg:138-142 | § 60 Abs 2 S 2: Verlängerung „um ein weiteres Schuljahr“ | bisher=2,3,... mit Gründen ergibt offen wie bisher=1. Ab bisher≥2 nein (oder die Annahme ausdrücklich begründen).
1 | Sbg:46-47,104-106,157; Feld 90-91 | § 22 Abs 3: integrativ Ausgebildete haben „die Pflicht und das Recht zum Besuch der Berufsschule“ | lehrling erfasst nur § 20 Abs 1; ein integrativ Auszubildender erhält keinLehrling („keine Pflicht“). Befund nennt nur Abs 2 („Andere Personen ... keine Pflicht“). Eingabe/eigener Ausgang „nicht modelliert“, Texte und Theoremname einschränken.
1 | Fr:52-56 | Tir § 16 Abs 1: „ganz oder teilweise zu befreien“, „mit oder ohne Verpflichtung zur Ablegung von Prüfungen“; § 12 lit b: erst wer „befreit“ ist | „Muss ich trotzdem besuchen? Nein“ ist falsch: Befreiung kann teilweise sein und braucht den Akt der Behörde. Antwort mit „Offen“ (Befreiung geboten, Umfang offen; bis dahin Pflicht).
2 | Sbg:64-75,115-123 | § 25 Abs 1 S 2: „in besonders berücksichtigungswürdigen Fällen zur Vermeidung von Härten ... befreien“ | Härtebefreiung weder modelliert noch unter „Nicht modelliert“; .besteht gilt nur ohne sie. Nennen.
2 | Fr:8-9 | § 25 Abs 1 S 1 („hat“, Behinderung) gegen S 2 („kann“, Härte) | „ob eine Behinderung oder Härte die Schule unzumutbar macht“ vermengt beides; wer Härte als unzumutbar=.ja eingibt, erhält eine Pflicht zur Befreiung. Härte streichen/getrennt erklären.
2 | Fr:22-27 | § 25 Abs 1: „von Amts wegen“ | Frage nennt nicht, dass keine Behinderung/Unzumutbarkeit und kein Härtefall vorliegt; „keine Befreiung beantragt“ reicht für „Ja“ nicht. Ergänzen.
2 | Fr:36-39 | § 25 Abs 3: „anderen Unterricht“, „entsprechenden oder mindestens gleichwertigen“ | „Ich habe den Berufsschulunterricht schon mit Erfolg besucht“ trifft den Tatbestand nicht; „einen gleichwertigen anderen Unterricht“. Auch „insoweit“ (nur teilweise) nennen.
2 | Fr:29-32 | § 23 Abs 2: „Fachschule gemäß § 30 Abs 4 lit. a“ | Frage sagt nur „Fachschule der gleichen Fachrichtung“; eine Fachschule nach lit b (500 Stunden) genügt nicht. lit a in die Frage.
2 | Sbg:52; Tir:52 | — | Befunde nennen `offen_nur_bei_offener_zumutbarkeit`; die Sätze heißen `sbg_offen_...` (Sbg:175) und `tir_offen_...` (Tir:144). Namen berichtigen (Linkprüfung).
2 | Tir:32-33 | nur Rechtssatzsuche nach Titel | „Für § 12 und § 16 gibt es keine Entscheidung im RIS“ überzogen: „keinen Rechtssatz gefunden“.
2 | Sbg:48-49 | § 23 Abs 2: „dies gilt für das betreffende Schuljahr“ | `fachschule_erfuellt` und das Modell kennen kein Schuljahr; der Satz beweist „nur für das Schuljahr“ nicht. Als Annahme (Eingabe je Schuljahr) kennzeichnen.
3 | Sbg:168-172 | § 25 Abs 1, 3 | `ohne_ansuchen_keine_befreiung` gilt nur bei unzumutbar=.nein (bei .ja Befreiung); Docstring/Name entsprechend eingrenzen.
3 | Sbg:52-53 | § 60 Abs 2 S 2 | „Ein Ergebnis offen kommt nur aus ... § 25 Abs 1“ gilt nur für `ergebnis`; wiederholung(Am) ist auch bei Ermessen und COVID offen.
3 | Sbg:40-41,145 | § 14 Abs 1: Fachschul-Schuljahr beginnt „am zweiten Montag im September“; Abs 2 Berufsschulen ohne Kalendertag | „(Schuljahre 1. 9. bis 31. 8.)“ als grobe Annäherung kennzeichnen, nicht als Schuljahr des Gesetzes.
3 | Sbg:27-28 | — | verweist für COVID auf „Abschnitt Rechtsprechung“; gemeint ist „Übergangsregeln“.
3 | Sbg:75 | — | „§ 22 Abs 1 bis § 25 Abs 1: ...“ ist unverständlich; neu formulieren.
3 | Sbg:36-42 | § 134 Abs 4: anhängige Verfahren „nach den bisher geltenden Rechtsvorschriften fortzuführen“ | Übergangsregel fehlt.

## Geprüft ohne Befund
- Alle „…“-Zitate in beiden Modulköpfen stimmen wörtlich mit dem Text (Sbg §§ 22, 23, 25, 60; Tir §§ 12, 16).
- Fassungsdaten: Sbg 1. 6. 2018 (INDEX, als abgeleitet gekennzeichnet); Tir § 12 seit 1. 9. 2025, § 16 seit 1. 1. 2020; fassungsbeginn passt.
- Tir `ergebnis`: § 12 lit a vor § 16; lit a ohne Antrag; integrativ Auszubildende im Feld erfasst; ohne Lehrzeit keine Pflicht; offen nur bei lit b.
- Sbg `ergebnis`: Abs 3 nur mit Ansuchen; Abs 1 ohne Ansuchen; feststehende Tatsachen vor offener Wertung.
- § 133b Ziffern 1 und 2 (Stichtage, Fristen, Aufsteigen) richtig wiedergegeben; Zeitraum als Annahme gekennzeichnet; Verordnungen als nicht geprüft ausgewiesen.
- Tir § 129a richtig wiedergegeben (Vorbehalt genannt).
- Alle Fragen beginnen mit Ja/Nein; Lean-Werte der fünf Fragen entsprechen den Modellfunktionen; Tir „vorher besucht“ stimmt mit § 12 lit a.
- Nicht geprüft: Rechtsprechungsabfrage, Build.

## Erledigung

Alle Funde wurden am Code und am Gesetzestext nachgeprüft und behoben, außer wo die Zeile „nicht modelliert“ angibt. Das Paket
wurde dabei verkleinert: Der § 60-Teil (Wiederholung, Höchstdauer) ist gestrichen, weil er § 59 braucht.

| Fund | Erledigung |
| --- | --- |
| Sbg § 25 Abs 1: „Jugendliche“ fehlte | Eingabe `jugendlich` ergänzt; `nur_jugendliche_oder_ansuchen` beweist, dass eine Befreiung nur Jugendliche oder das Ansuchen trifft |
| Sbg § 59/§ 60 Wiederholung | Funktion gestrichen; §§ 59 und 60 stehen unter „Nicht modelliert“ mit Grund |
| Sbg § 60 Abs 2 Satz 2 (ab bisher ≥ 2) | entfällt mit dem § 60-Teil |
| Sbg § 22 Abs 3 integrativ | `lehrling` umfasst die integrative Ausbildung; Befund und Zitat ergänzt |
| Tir Frage zu § 16 „Nein“ | Antwort jetzt „Das ist offen, bis die Schulbehörde befreit“ (Befreiung, Umfang offen) |
| Sbg § 25 Abs 1 Satz 2 Härtebefreiung | „besteht“ nur unter Vorbehalt; Lesart und „Nicht modelliert“ nennen sie |
| Sbg Frage „von Amts wegen“ | Frage nennt Volljährigkeit, keine Behinderung, keine Befreiung |
| Sbg Frage zu § 25 Abs 3 | Frage und Antwort nennen „gleichwertigen Unterricht“ und „insoweit“ |
| Sbg Frage zu § 30 Abs 4 | Frage nennt lit. a |
| Befund-Namen `offen_…` | Header und Beweise nutzen `sbg_…` bzw. `tir_…` |
| Tir „keine Entscheidung im RIS“ | „kein Rechtssatz gefunden“ |
| Sbg § 23 Abs 2 Schuljahr | Schuljahr als Eingabe je Schuljahr, im Befund genannt |
| § 133b Zeitraum | entfällt mit dem § 60-Teil; § 133b steht als Übergangsregel ohne Einrechnung |
| Verweis „Abschnitt Rechtsprechung“ für COVID | entfällt |
| Unverständlicher Satz zu § 22 Abs 1 bis § 25 Abs 1 | entfällt |
| § 134 Abs 4 Übergang | unter „Übergangsregeln“ genannt |
