# Review: Campingplatzgesetze Tirol, Vorarlberg, Burgenland

Quellen (P1 bis P4 = RIS-Gesamttexte). Zitate: Die Normzitate in „…“ stehen wörtlich in P1 bis P4; die Zitate aus Rechtssätzen stehen wörtlich in R3, R5, S10, S12. Die `decide`-Beispiele rechnen nach dem Code richtig. Die Befunde betreffen Übersetzung und Prosa.

## Befunde (schwer)

1. **TirCampG `unterbrechungZaehlt`, `beispiel_unterbrechung`, `frage_tirol_wechselnd`:** § 2 lit f („Unterbrechungen … bis zu zwei Wochen unberücksichtigt“, P1) kann auch heißen: Die Unterbrechung wird übergangen, der Aufenthalt läuft durch (Abwesenheitstage zählen mit, kein Neubeginn). Dann sind 50 Tage mit 14 Tagen Pause nicht wechselnd, also das Gegenteil des Beispiels. Die Gegenlesart fehlt. Auch „länger als 14 Tage zählt“ ist fest verdrahtet (der Text schweigt; naheliegend: neuer Aufenthalt). Offener Punkt, nicht entschieden.
2. **TirCampG Bewilligung, Befund `mobilheim_grenze` und `frage_tirol_mobilheime`:** „Die Grenze gilt für neue Plätze“ ist falsch. § 17 Abs 4 Satz 1 (P1) rechnet Bestandsmobilheime auf die 20 v. H. an; über der Grenze dürfen keine weiteren errichtet werden, nach 20 Jahren ist abzubauen.
3. **TirCampG `mobilheimGroesseOk`, `groesse_grenze`:** Der Schlusssatz des § 6 Abs 1 gilt für die „mobile Unterkunft“ (P1), nicht nur für Mobilheime. Die Einengung steht nirgends als Lesart.
4. **TirCampG `halbFreigehalten`:** § 6 Abs 1 lit b verlangt, dass „ein Kurzzeitstandplatz und mindestens die Hälfte“ freigehalten wird. Der Kurzzeitstandplatz fehlt, ebenso die sichtbare Abgrenzung aus lit a; beides steht auch nicht unter „Nicht modelliert“.
5. **TirCampG `mobilheim`:** § 2 lit g verlangt auch „freistehend“, „im Rahmen des Tourismus“ und die Eignung der Bauweise. Die Funktion liefert ohne diese drei `true`; der Docstring nennt die Bauweise, liest sie aber nicht.
6. **VbgCampG `widmungVersagt`, Befund `widmung_bestand`, Modulzitat § 20 Abs 2:** „Bestehende Campingplätze“ sind nach § 20 Abs 1 (P2) nur die bei Inkrafttreten dieses Gesetzes (Stammfassung 1981) schon bestehenden. Modell und Befund lesen „heute bestehend“, und „Für neue Plätze gilt das nicht“ bleibt ohne diese Grenze irreführend.
7. **BgldCampG Bewilligung und `frage_bgld_abstand`:** Übergangsrecht fehlt ganz. § 31 Abs 2 und der letzte Satz von Abs 3 (P3): § 23 Abs 2 bzw. § 23 Abs 2 und § 24 gelten für bestimmte vor LGBl 38/2018 aufgestellte Mobilheime nicht (vorbehaltlich Brandschutz). `abstandOk`, `hoeheOk`, `ueberdachtOk` sagen dort `false`, und der Kopf erwähnt es nicht.
8. **BgldCampG `abstandOk`:** Der Docstring nennt „größere Abstände im Aufstellplan (Eingabe)“, es gibt aber keinen solchen Parameter. Die Regel zu Gerätehütten an der Straßenfluchtlinie und zum Überragen der Parzelle (§ 23 Abs 2 Satz 2 f.) ist nicht als fehlend genannt.
9. **BgldCampG Begriff:** § 18 Abs 1 (P3) nimmt Zeltlager von Jugendorganisationen, der öffentlichen Jugendbetreuung und öffentlicher Freiluftveranstaltungen vom Begriff aus; das fehlt samt Hinweis. Fremdenverkehr und Zweck (Zelte/Wohnwagen) sind weder Eingabe noch ausgewiesene Annahme.

## Befunde (mittel)

10. **VbgCampG `zulaessigerAnteil`:** Bei einer Verordnung mit 50 % gilt nach dem Wortlaut schlicht 50 %, `none` ist falsch; bei 81 % sagt der Kopf „ändert nichts“, der Code liefert `none` statt 50. Auch „Der Satz gilt nur mit einer Verordnung“ ist falsch: 50 % gelten ohne Verordnung.
11. **VbgCampG Bewilligung:** „§ 2 Abs 6 Satz 5“ bzw. „Sätze 4 bis 5“: Der Absatz hat vier Sätze, die Regel ist Satz 4 (Kopf, Zwischenüberschrift, Docstring).
12. **VbgCampG `dauerAnteilOk`:** Liefert `some false` auch für nach § 24 Abs 2 geschützte Altbestände. Der Befund dazu lässt „bei Inkrafttreten LGBl 24/2021 rechtmäßig bestehend“ und die Unterlagen weg; „wer das lesen will, hat dafür acht Tage“ ist unverständlich (gemeint wohl: anzeigen).
13. **VbgCampG `campingplatz`, `nachbar`:** Zweck (Zelte oder Wohnwagen) fehlt; die zweite Ausnahme (Einrichtungen mit ideeller Jugendbetreuung) fehlt in Docstring und Parameter. `nachbar` prüft nicht Eigentümer bzw. Wohnungsinhaber. „Nur vom Inhaber“ und „nur an wechselnde Gäste“ (§ 2 Abs 6) stehen nicht unter „Nicht modelliert“.
14. **`gueltigMonate`, `erloeschtNicht`:** Mit „vollendeten Monaten“ gilt 60 Monate und 29 Tage (bzw. 36 und 29) noch als rechtzeitig, also nach Fristablauf. Die Eingabe ist zu grob (Tage, oder angebrochene Monate aufrunden).
15. **BgldCampG, Fassung 2027:** Kopf sagt, § 23 sei in der Fassung 2027 „nicht gelesen“, und zugleich, der Abstand laute gleich (P4 enthält § 23 Abs 2 gleichlautend). Die Übergangsregeln seien „nicht gelesen“, obwohl P4 § 31 Abs 4 und § 32 Abs 5 enthält. Befund „neu nicht enger“ gilt nur, wenn Tage je Aufenthalt und „pro Jahr“ gleichgesetzt werden (Annahme nennen).

## Befunde (Prosa und Rechtsprechung)

16. TirCampG Begriff: „beide Entscheidungen einschlägig“, im nächsten Punkt betrifft Ro 2016/06/0008 die Begriffe nicht. BgldCampG: 92/06/0180 „nicht gelesen“ und doch inhaltlich beschrieben; „die Fassung von 1994“ ist das Entscheidungsjahr, nicht eine Gesetzesfassung.
17. VbgCampG: Das Zitat 92/06/0113 lässt den zweiten Satz weg (Bewilligung geht erst unter, wenn der Platz ganz beseitigt ist), der für § 5 erheblich ist; Form »…« statt „…“. Bei 90/04/0122 fehlt die zweite Hälfte (kein Recht auf die Widmung), und die Entscheidung steht in der Modultabelle, obwohl nichts davon gerechnet ist.
18. VbgCampG: Modultabelle nennt § 1 Abs 4, der nicht modelliert ist. Die Liste der Änderungen durch LGBl 34/2026 ist unvollständig (Q5: auch § 2 Abs 2, § 3, § 11, § 15 Abs 2, § 24 Abs 2). Der Kopfabschnitt „Beispiel“ nennt 60/61 m², `beispiel_platz_vbg` prüft das nicht.
19. Interne Wörter in öffentlichen Köpfen: „Lesertext Runde 2“, „vom Leser nicht gelesen“, „Stichtag des Lesers“, „Webseite des Lesers“, „im PR als offener Punkt“.
20. „…“ um Wörter, die kein Normtext sind: „höchstens 50 m“, „beide“, „Pro Jahr“, „transportabel“ (Hausstil ‚…‘).

## Gelesen

Die sieben Lean-Dateien; P1 (§§ 1, 2, 6, 16 bis 18 und Treffer), P2 ganz, P3 (§§ 1 bis 2, 12 bis 32 in Auszügen), P4 (Auszüge, §§ 1, 8, 23, 24, 29, 31, 32), Q3, Q5, R3 bis R6, R8, R9, S10 bis S12, Trefferlisten R1, R2, S1 (nur Kopf und Zählung); KtnCPG/Bewilligung.lean (Auszug). Nicht geprüft: Dokumentnummern im Einzelnen, Build.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Gegenlesart der Unterbrechung als Annahme (4) in `TirCampG/Begriff.lean` aufgenommen, offen gelassen. |
| 2 | Befund `mobilheim_grenze` korrigiert: § 17 Abs 4 rechnet Bestandsmobilheime an (`TirCampG/Bewilligung.lean`). |
| 3 | Befund und Docstring: Schlusssatz des § 6 Abs 1 gilt für jede mobile Unterkunft. |
| 4 | Kurzzeitstandplatz-Freihaltung und sichtbare Abgrenzung in „Nicht modelliert“ genannt. |
| 5 | `mobilheim` als reine Vorprüfung gekennzeichnet; freistehend, Bauweise, Tourismus in „Nicht modelliert“. |
| 6 | `widmungVersagt`: „bestehend“ = bei Inkrafttreten bestehend (§ 20 Abs 1), im Docstring und Befund. |
| 7 | § 31 Abs 2 (Brandschutz-Ausnahme) als Befund und in „Nicht modelliert“ aufgenommen; `false` dort ist kein sicherer Verstoß. |
| 8 | Docstring von `abstandOk`: Vorbedingung Aufstellplan, Gerätehütten-Regel nicht gerechnet. |
| 9 | § 18 Abs 1 (Zeltlager-Ausnahmen) und Fremdenverkehr/Zweck als Annahme bzw. „Nicht modelliert“ genannt. |
| 10 | `zulaessigerAnteil` korrigiert: ohne Verordnung 50; Verordnung 50 ergibt 50; 49 und 81 ergeben `none`; Theoreme angepasst. |
| 11 | „Satz 5“ → „Satz 4“ in Kopf, Docstring und Zwischenüberschrift. |
| 12 | Altbestand § 24 Abs 2 als „Nicht modelliert“; Befund „acht Tage“ durch Anzeigefrist 31. 12. 2026 ersetzt. |
| 13 | `campingplatz`/`nachbar`: Zweck und Eigentumsmerkmal als nicht geprüft benannt; Ausnahme ideelle Jugendbetreuung im Docstring. |
| 14 | Monate als angebrochene Monate aufgerundet (Annahme) in Vbg und Bgld; Gegenbeispiel 60 Monate und 29 Tage im Annahmenteil. |
| 15 | Bgld-Kopf: Übergangsregeln § 31 Abs 4 und § 32 Abs 5 (Fassung 2027) als nicht gelesen benannt; Annahme für „neu nicht enger“. |
| 16 | Rechtsprechungsprosa korrigiert (Relevanz Ro 2016/06/0008; 92/06/0180 gelesen; 1994 ist das Entscheidungsjahr). |
| 17 | 92/06/0113 als »…« mit dem zweiten Satz zitiert; 90/04/0122 aus der Modultabelle entfernt. |
| 18 | Modultabelle Vbg ohne § 1 Abs 4; Liste der Änderungen durch LGBl 34/2026 vollständig genannt; `beispiel_platz_vbg` prüft 60/61 m². |
| 19 | Interne Wörter aus den Köpfen entfernt (Runde, Leser, PR). |
| 20 | „…“ für Nicht-Normtext in ‚…‘ bzw. ‚…‘ geändert (höchstens 50 m, beide, Pro Jahr, transportabel). |

Offen bleibt: die Quellen entscheiden die Lesart der Unterbrechung in § 2 lit f TirCampG nicht (Finding 1).
