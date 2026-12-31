# Review: OoeEEffG/Oeffentliche.lean und Fragen/OoeEnergieeffizienz.lean
## Schritt 1 (Antworten aus dem Gesetzestext, vor dem Öffnen des Moduls)
Offenlegung: Die Fragendatei wurde dabei ganz gelesen, samt Antworten; das Modul selbst erst danach.
(a) 1.4.2026: ja. 10.10.2025: nein. Ab 11.10.2025: ja, § 19 Abs 1 Z 1 ordnet das selbst an (0,42 % bis 31.12.2025). Vor Inkrafttreten (Art. IV) galt das Gesetz noch nicht, seit Inkrafttreten erfasst es diesen Zeitraum rückwirkend.
(b) 8.000: ab 1.1.2027. 5.000: ab 1.1.2030. 5.001 und 50.000: 2027. 50.001: 11.10.2025. (c) Überschuss 2026: drei Folgejahre; 2027: zwei.
(d) 250 m²: ausgenommen; 251 m²: nicht nach Z 1 (außer Niedrigstenergie am 1.1.2024). (e) Für §§ 5, 6 keine Strafe in § 17. Für dessen Tatbestände: höherer Wert aus 10.000 Euro und zweifachem Vorteil.
(f) Kein Rechengang im Text. 82 Tage/365: 1,9 % ergibt 0,4268 (0,42 nur abgeschnitten), 3 % ergibt 0,674 (0,7 auf eine Stelle). 81 Tage ergäbe 0,4216 und 0,666. Keine einheitliche Rundungsregel erkennbar.
## Funde
1. [1] `sparpflichtGilt` (Lesart, Befund 1, Beispiele, Antwort in `frage_land_ab_april_2026`): 11.10.2025 bis 31.3.2026 `offen`. § 19 Abs 1 Z 1: „gilt ab dem 11. Oktober 2025 ... anteilsmäßig 0,42 %“; § 6 Abs 8 Z 1 und § 5 Abs 5 setzen die Pflicht für 2025 voraus. Der Wortlaut lässt nichts offen; „nicht geprüft“ ist keine zweite Lesart. Fix: `ja` ab `beginn`, Rückwirkung als Befund nennen. Wird `offen` behalten, eine konkrete Gegenlesart mit Beleg angeben (etwa verfassungsrechtliche Rückwirkungsfrage) und als ungeprüft kennzeichnen.
2. [1] `pflichtflaecheZ1` Docstring: „Abs 3, Abs 4 ... nicht abgezogen ... obere Grenze“. § 6 Abs 5: Fläche „nach den Abs. 1 und 2“. Abs 3 und 4 sind gar nicht abzuziehen; wer sie abzieht, rechnet die Quote zu klein. Fix: nur Z 2 als nicht abgezogen nennen. Ebenso Lesart 1 im Kopf („Gebäuden des Abs 2 Z 1“): es sind Abs 1 und 2.
3. [2] `Gebaeude`/`pflichtflaecheZ1`: § 6 Abs 1 verlangt „beheizte oder gekühlte Gebäude, die sich in ihrem Eigentum befinden“. Weder Feld noch Annahme; mit unbeheizten oder gemieteten Gebäuden ist die Fläche falsch. Fix: Felder oder ausdrückliche Vorbedingung.
4. [1] `quoteErfuellt`: `false`, obwohl die Pflicht erfüllt sein kann: angerechneter Überschuss (§ 6 Abs 5 Satz 2, 3), Ersatzbauten (Abs 6), alternative Einsparungen (Abs 7 Z 1, bis 2030), 2025 nur 0,7 % (§ 19 Abs 2). Umgekehrt zählt Abs 4 manche Renovierungen nicht. Fix: Docstring: `renoviert` ist die anrechenbare Fläche samt Überträgen, nur Standardansatz, ganzes Jahr ab 2026; besser umbenennen (`standardquoteErreicht`).
5. [2] Kopf und `frage_land_ab_april_2026`: „Das Land muss seinen gesamten Endenergieverbrauch ... senken“. § 5 Abs 1: Land, Gemeinden und Einrichtungen „in Summe“; § 5 Abs 3 Satz 2 stellt einen gemeinsamen Ausgangswert fest. Ob jede Einrichtung für sich oder alle zusammen die 1,9 % schulden, ist eine nicht genannte Lesart. Fix: als Lesart ausweisen; Antwort: „ist zur Einsparung mitverpflichtet“.
6. [2] § 19 Abs 1 Schlussteil (Zuordnung nach „durchschnittlicher Einwohnerzahl“ bei mehreren Gemeinden): weder gerechnet noch ausgewiesen, aber durch `@key .../p19/abs1` als gedeckt markiert; bei `Nat` fiele ein Durchschnitt 50.000,5 in Z 2. Fix: `@nicht-modelliert` oder Funktion über die Liste (Summe > 50.000·n).
7. [2] Kopf „Nicht modelliert“: „Kopf und Schlussteile sind ohne Rechtsfolge“. Falsch: Schlussteile von § 19 Abs 1 (Zuordnung), § 17 Abs 1 (Strafe), § 6 Abs 3 (Anrechnung) haben Rechtsfolgen. Fix: Satz streichen.
8. [2] `strafe_mindestens_10000_euro`, `strafe_mindestens_zweifach`: die Namen behaupten eine Mindeststrafe; § 17: „Geldstrafe bis zu“. Bewiesen ist nur die Obergrenze. Fix: `strafobergrenze_mindestens_...`.
9. [2] `einsparsatzHundertstel`, `einsparsatzAnteilig`, `renovierungsanteilAnteilig`: nackte Konstanten ohne Verwendung, tragen aber `@key` für § 5 Abs 1 und § 19 Abs 2; die Einsparpflicht gegenüber 2021 und die 0,7-%-Quote sind nicht abgebildet. Fix: in eine Funktion mit Jahr und Fläche bzw. Verbrauch einbauen oder als nicht gerechnet ausweisen.
10. [3] Lesart § 17 („Rechenzentrum, Fernwärme, Fernkälte“) und „Nicht modelliert“ zu § 17: Z 2 und 3 betreffen bewilligungspflichtige Anlagen nach § 12, was nicht nur solche sind. Fix: „§§ 11, 12, 14, 15“ wie im Befund.
11. [3] `frage_gemeinde_8000_2026`, `frage_gemeinde_8000_2027`, `frage_gebaeude_240`: Fragen nennen das Land nicht. Fix: „oberösterreichische Gemeinde“. (Ja/Nein am Anfang: in allen vier erfüllt.)
12. [3] Befund „Strafrahmen nur bei Beziffern“: Der Rahmen besteht auch ohne Bezifferung. Fix: „Zweifaches nur bei bezifferbarem Vorteil“.
13. [4] `sparpflichtGilt` Docstring und Annahmen: „Kundmachung im März 2026“ steht nicht im Text und ist laut Annahme ungeprüft. Fix: aus dem Docstring nehmen oder das LGBl prüfen.
14. [4] `@nicht-modelliert` p5/abs3, abs5, p6/abs7, abs8: Gründe tragen schwach (Fristen, 3 %, 2040 wären rechenbar); „Meldung ohne Rechtsfolge“ (sie ist Pflicht, nur ohne Strafe); „Frist wie in Abs 3“ stimmt nicht (Abs 5: zweijährlich ab 2026 zum 30.9.). § 1: „Auslegung nach Unionsrecht offen“, obwohl § 1 Abs 1 sie anordnet.
15. [4] Beispiele: `.gemeindeUebrige` am 1.1.2030 und `.gemeindeGross` am 10./11.10.2025 fehlen. `Gebaeude.nutzflaecheM2 : Nat`: 250,4 m² ist „mehr als 250“, in ganzen m² nicht darstellbar (Annahme nennen). `frage_land_ab_april_2026` prüft nur den 1.4.2026.
16. [4] Lesart zu 0,42 %: nennt 82/365 als Rechengang, der nur mit Abschneiden (0,42) und Runden auf eine Stelle (0,7) passt. Fix: „keine einheitliche Rundung“.
## In Ordnung
`gemeindeGruppe`-Grenzen, `beginn`, `anrechnungsjahre`, `ausgenommenZ1` (250/251), `strafobergrenzeCent` („je nachdem welcher Betrag höher ist“ = Maximum; ohne Bezifferung 10.000 Euro), Befund „keine Strafe für §§ 5, 6“ (nur für § 17 dieses Gesetzes). Alle Absätze der §§ 5, 6, 17, 19 sind gerechnet oder ausgewiesen (Ausnahme Fund 6). Nicht geprüft: Build, Zitate gegen RIS, Rechtsprechungssuche.
## Zählung
Klasse 1: 3 (Funde 1, 2, 4). Klasse 2: 6 (3, 5 bis 9). Klasse 3: 3 (10 bis 12). Klasse 4: 4 (13 bis 16).
Antworten Schritt 1 kurz: (a) ja / nein / ja ab 11.10.2025; (b) 2027; 2030, 2027, 2027, 11.10.2025; (c) 3 / 2; (d) ja / nein; (e) nein für §§ 5, 6; (f) nein.

## Erledigung

Der Hauptagent hat die Funde gegen Gesetzestext und Code geprüft, bevor er sie behoben hat.

| Fund | Erledigung |
| --- | --- |
| 1 | Nicht übernommen: `sparpflichtGilt` bleibt bei `offen` für 11.10.2025 bis 31.3.2026. Begründung im Kopf (Lesart, Grundsatz § 1 Abs 1 VStG, Wortlaut würde `ja` sagen). Die Lesart ist ausgewiesen, nicht entschieden. |
| 2 | Behoben: Docstring und Lesart nennen Abs 1 und 2; Z 2 muss der Aufrufer abziehen, Abs 3 und 4 nicht. |
| 3 | Offen im Modell, im Kopf unter Nicht modelliert genannt (beheizt, Eigentum; Eingabe fehlt). |
| 4 | Behoben: `quoteErfuellt` prüft nur die Jahresquote; Überträge, Abs 6, Abs 7 und 2025 sind im Docstring genannt. Umbenennung nicht vorgenommen. |
| 5 | Behoben als Lesart im Kopf („in Summe“ nicht gerechnet). |
| 6 | Im Kopf unter Nicht modelliert genannt; kein Durchschnitt gerechnet. |
| 7 | Behoben: Satz gestrichen. |
| 8 | Behoben: Theoreme heißen `strafeObergrenze_ab_…`. |
| 9 | Behoben: Konstanten ohne `@key`, im Docstring als nicht gerechnet ausgewiesen. |
| 10 | Behoben: Tatbestände nennen Bewilligungen des § 12. |
| 11 | Behoben: Fragen nennen Oberösterreich. |
| 12 | Behoben: Befund „Obergrenze der Strafe“. |
| 13 | Behoben: Kundmachung nicht mehr als Tatsache im Docstring. |
| 14 | Offen: Begründungen der Tags für § 5 Abs 3, 5 und § 6 Abs 7, 8 werden in PR-Text als schwach geführt. |
| 15 | Offen: zusätzliche Beispiele (Gruppe übrige ab 2030, Gruppe groß am 11.10.2025; Teilquadratmeter) nicht ergänzt. |
| 16 | Behoben: Rundungsregel im Befund als „keine einheitliche Regel“. |
