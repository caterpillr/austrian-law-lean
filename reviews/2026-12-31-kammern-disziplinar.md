# Review: Kammern der Tierärzte und Apotheker, Verfolgung und Tilgung
Unabhängige Prüfung (§§ 62, 65, 84 TÄKG; §§ 40, 41, 67, 70, 82 ApoKG) gegen die zwischengespeicherten Texte; kein RIS-Abruf, kein Build.
## Befund
1. **Klasse 1**, `Kammern/Disziplinarfristen.lean` `rechtzeitig` (Z. 50–53), `getilgt` (Z. 56–57): Fällt das Ende auf ein Wochenende, bleibt jeder spätere Tag für immer `offen` (`getilgt ⟨2021,5,1⟩ ⟨2040,1,1⟩`; `rechtzeitig ⟨2027,1,10⟩ (some ⟨2050,1,1⟩) …`). Offen ist höchstens die Verschiebung auf den nächsten Werktag. Ändern: `offen` nur zwischen rechnerischem und verschobenem Ende, danach `nein` bzw. `ja`. Falsch ist damit auch `ApoKG/Disziplinar.lean` Z. 139–141 (Erkenntnis 1. 6. 2026 nach Ende Sonntag 1. 3. 2026 ist in beiden Lesarten verspätet); Satz `verspaetet_offen_am_wochenende` anpassen.
2. **Klasse 1**, `tilgungsEnde` (Z. 73–78), `tilgungsEndeApo`: Gezählt werden Strafen, der Text zählt Verurteilungen: „um so viele Jahre, als rechtskräftige und noch nicht getilgte Verurteilungen vorliegen“. Nach § 41 Abs 2 ApoKG „können auch nebeneinander verhängt werden“. Ein Erkenntnis mit Verweis (4. 5. 2020) und Geldstrafe (bezahlt 1. 6. 2020): Ende 1. 6. 2026 (+1), Modell 1. 6. 2027 (+2). Ändern: Eingabe nach Verurteilungen gliedern.
3. **Klasse 1**, Annahme 2 der Bausteine, Kopf `ApoKG/Disziplinar.lean` (Annahme 2), Fragen Z. 54–56: „das Gesetz die Verschiebung nicht regelt“ übergeht § 70 Abs 1 ApoKG: „Für die Berechnung von Fristen, die Beratung und Abstimmung sowie die Wiederaufnahme des Verfahrens gelten sinngemäß die Bestimmungen der Strafprozessordnung“ (§ 84 Abs 1 Z 5 StPO, `.ris-cache/NOR40124598.txt`: Ende an Samstag, Sonntag, Feiertag, Karfreitag: nächster Werktag). Ändern: für ApoKG diese Regel rechnen; ob sie Verjährung und Tilgung erfasst, als Lesart nennen (dann höchstens zwischen den zwei Enden `offen`). Auch § 70 Abs 3 (AVG sinngemäß) nennen.
4. **Klasse 1**, Annahme 2 („Ein Ende an einem Feiertag gilt wie ein Werktag“): `TAeKG.z1 ⟨2026,10,26⟩ 0 (some ⟨2027,10,27⟩) …` gibt `nein`, obwohl das Ende ein Feiertag ist und § 33 AVG (§ 72 Abs 1 TÄKG nimmt ihn nicht aus), § 84 StPO und Art 5 EuFrÜb Feiertage wie Sonntage behandeln. Ändern: `Grundlagen/Fristende` verwenden; Art 5 EuFrÜb im Kopf nennen.
5. **Klasse 2**, Annahme 3 („Eine Verschiebung wie in Annahme 2 wird nicht mitgerechnet“) widerspricht `getilgt`, das am Wochenende `offen` gibt. Ein bloßer Zeitablauf darf am rechnerischen Tag bleiben (Gegenlesart nennen) oder ist zwischen zwei Tagen offen; Text und Code angleichen.
6. **Klasse 2**, `Fragen` `frage_apotheker_verbot_tilgung`: „Wann wird es getilgt? Das ist offen“. Auch mit Verschiebung (Montag 7. 5. 2035) ist spätestens ab 8. 5. 2035 getilgt, ohne sie ab 6. 5. 2035; Antwort so fassen und „keine weitere Verurteilung“ nennen.
7. **Klasse 2**, `Fragen` `frage_tierarztin_fuenf_jahre`: unbedingtes „Nein“ und „Schon eine abgelaufene Frist schließt die Verfolgung aus“. § 62 Abs 2 (Hemmung), Abs 3 („tritt an deren Stelle die strafrechtliche Verjährungsfrist“) und Abs 4 (neues gleichartiges Vergehen) fehlen in der Frage; als Voraussetzungen nennen.
8. **Klasse 2**, „Nicht modelliert“ beider Köpfe zu Abs 3: „(eigene Eingabe, folgt mit dem StGB)“; eine solche Eingabe gibt es nicht.
9. **Klasse 2**, Köpfe „Geltungsbeginn/Übergang“: § 84 Abs 3 TÄKG knüpft an den „Beschluss über die Verweisung zur mündlichen Verhandlung“, nicht an Beendigung oder Rechtskraft („deshalb“ trägt nicht). § 82 Abs 7 ApoKG betrifft 2001 anhängige Verfahren und nur „Verfahrensbestimmungen“, nicht die Grenze 18. 1. 2016. Das `none` darf bleiben, als vorsichtige Eingrenzung begründen; bei Geldstrafen prüft `getilgtAm` zudem den Zahlungstag, nicht die Rechtskraft.
10. **Klasse 2**, `verfolgbarApo`, Annahme (5): Abs 5 auch auf Z 3 anzuwenden steht in Spannung zu Abs 2 Satz 2 („Abs. 1 Z 1 und 2 genannten Fristen“). Lesart vertretbar (Abs 5: „die Verjährung“), aber Gegenlesart nennen; der jetzige Satz ist zirkulär.
11. **Klasse 2**, `TAeKG` Befunde „ohne Rücksicht auf einen später eingetretenen Erfolg“: Umkehrschluss; der Text schweigt. So formulieren: „§ 62 nennt keinen Erfolg.“
12. **Klasse 3**, `tilgungsEnde`: Der Beginn ist Pflicht. Ist eine Geldstrafe weder bezahlt noch uneinbringlich, läuft ihre Frist nicht und „alle Disziplinarstrafen nur gemeinsam getilgt“; lässt man sie weg, meldet das Modell `ja`. Beginn als `Option Datum`, `none` darf nicht `ja` ergeben.
13. **Klasse 3**, `verfolgbar`, `verfolgbarApo`: Hartes `nein`, obwohl § 62 Abs 3, 4 bzw. § 40 Abs 3, 4 die Verjährung hinausschieben können (nur im Kopf ausgenommen). Als `Wertung`-Eingaben (Voreinstellung `.offen`) aufnehmen oder die Annahme im Docstring der Funktionen nennen.
14. **Klasse 3**, `ApoKG.Strafe`: § 41 kennt auch die „dauernde Entziehung“, für die § 67 Abs 4 keine Frist nennt; ihre Wirkung auf die gemeinsame Tilgung (Abs 5) fehlt auch unter „Nicht modelliert“.
15. **Klasse 3**, `beginnMitErfolg`, Annahme (3): Kennt der Disziplinaranwalt den Sachverhalt vor dem Erfolg, ist nach „läuft die Frist erst ab diesem Zeitpunkt“ offen, ob auch Z 1 später beginnt; das Modell entscheidet „nein“. Ebenso kann „noch keine Kenntnis“ (Z 1 läuft nicht) nicht eingegeben werden.
16. **Klasse 4**: Annahmenliste springt von „(5)“ auf „6.“; `takg_…_verschieden` und `apo_verweis_…` sind bloße Konstantenvergleiche, nicht als ausgewiesen gekennzeichnet; `-- Modultabelle:` fehlt; TÄKG-Beispiel Z. 152 hat eine Verfolgungshandlung nach `heute`.

Rechtsprechung: Die Köpfe („0 Treffer“, Modelle folgen dem Wortlaut) sind in sich stimmig; die zwischengespeicherten Entscheidungen zeigen nichts zu §§ 62, 65, 40, 67 (nicht neu abgefragt).
## Grenztage
Vor dem Modell notiert (Regeln): Jahresfrist endet am Jahrestag, Tilgung ab dem Folgetag; 30 Hemmungstage schieben um 30 Tage; Wochenende bei Verjährung offen, bei Tilgung bloßer Ablauf; § 67 nur eine Fassung. Die Daten unten sind nach dem Lesen des Modells mit Python gerechnet; § 70 ApoKG fiel erst danach auf.
- TÄKG Z 1, Kenntnis 3. 3. 2026: letzter Tag Mi 3. 3. 2027, 4. 3. verspätet; mit 30 Tagen Fr 2. 4. 2027.
- TÄKG Z 1, Kenntnis 26. 10. 2026: Di 26. 10. 2027 Feiertag, mit § 33 AVG letzter Tag 27. 10. (Modell: `nein`).
- Fünf Jahre ab 3. 3. 2021: Di 3. 3. 2026. Zehn Jahre ab 1. 3. 2016: So 1. 3. 2026, verschoben Mo 2. 3.; mit 200 Tagen Do 17. 9. 2026.
- Verweis TÄKG, rechtskräftig 1. 5. 2020: Ende Sa 1. 5. 2021 (Feiertag); mit Verschiebung Mo 3. 5., getilgt jedenfalls ab 4. 5. 2021.
- Verbot, rechtskräftig 5. 5. 2020: Ende Sa 5. 5. 2035; getilgt ab 6. 5. (Ablauf) bzw. 8. 5. 2035 (Verschiebung).
- Verweis ApoKG 6. 9. 2021: Ende Mi 6. 9. 2023, getilgt ab 7. 9. 2023. Verweis und Streichung (4. 5. 2020, 1. 1. 2019, zwei Verurteilungen): 1. 1. 2036.
## Gegenprüfung PRUEFBLATT
- Tabelle 1: falsch in Teilen: § 70 ApoKG (Fristberechnung) als nicht gelesen geführt, §§ 58–65 ApoKG sind außer Kraft (§ 82 Abs 13), § 65 Abs 3 TÄKG zugleich modelliert und nicht modelliert.
- Tabelle 2: falsch: ApoKG verweist sehr wohl auf StPO und AVG (§ 70); Art 5 EuFrÜb fehlt.
- Tabelle 3: stimmig mit den Modulköpfen; Abfragen nicht wiederholt.
- Tabelle 4: Daten und Wochentage richtig; „ohne Ausscheiden `offen`“ falsch (Befund 1); Feiertagsfall fehlt (Befund 4).
## Fazit
So nicht pushen. Jahreszahlen der Fristen und Tilgungsfristen stimmen mit dem Text überein, aber vor dem Push sind die Befunde 1 bis 4 (dauerhaft `offen`, Zählung der Verurteilungen, § 70 ApoKG, Feiertage) zu beheben und die betroffenen Beispiele, Fragen und Köpfe nachzuziehen; die Befunde 5 bis 15 sind überwiegend kleine Text- oder Eingabekorrekturen und sollten im selben Zug erledigt werden. Danach ist das Paket tragfähig.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Wochenende dauerhaft `offen`) | Behoben: `Kammern/Disziplinarfristen.lean` rechnet mit `Ende.aus` zwischen rechnerischem und verschobenem Tag; danach `nein` bzw. `ja`. Beispiele `z1`, `getilgt` in TÄKG und ApoKG geändert; ApoKG-Beispiel Z 3 mit Ausscheiden ergibt jetzt `nein` ohne Ausscheiden. |
| 2 (Verurteilungen statt Strafen) | Annahme 4 in den Köpfen (TÄKG, ApoKG): jede Strafe ist eine Verurteilung; ein Erkenntnis mit zwei Strafen wird als zwei Einträge eingegeben. Lesart ausdrücklich genannt; Befund nicht entschieden. |
| 3 (§ 70 Abs 1 ApoKG, StPO) | Behoben: ApoKG-Modul nutzt `Regel.zpo126` (§ 84 Abs 1 Z 5 StPO über § 70 Abs 1); Abs 3 (AVG sinngemäß) im Kopf genannt, nicht gerechnet. |
| 4 (Feiertage) | Behoben: `Regel.avg33` und `Regel.zpo126` mit dem Kalender `argKalender .offen` (ARG § 7 Abs 2, Karfreitag offen); Beispiel 26. 10. 2027 `offen` am 27. 10. |
| 5 (Annahme 3 gegen `getilgt`) | Behoben: Annahme 3 und `getilgt` stimmen überein (Tilgung am Tag nach dem Ende, zwischen den Enden `offen`). |
| 6 (Frage Verbot) | Behoben: Antwort nennt Samstag-Ende, Montag-Verschiebung als offene Lesart und den 8. Mai als sicheren Tag. |
| 7 (Frage Tierärztin) | Behoben: Frage nennt Hemmung, strafrechtliche Frist und Wiederholung als Voraussetzungen. |
| 8 (Verweis „folgt mit dem StGB“) | Behoben: Formulierung „eigene Eingabe, folgt mit dem StGB“ gestrichen; „Nicht modelliert“ sagt, dass eine Eingabe noch fehlt. |
| 9 (§ 84 Abs 3, Rechtskraft) | Behoben: Kopf sagt, dass § 84 Abs 3 an den Verweisungsbeschluss knüpft und die Eingrenzung eine Vorsicht ist; `getilgtAm` prüft zusätzlich den Zahlungstag. |
| 10 (Abs 5 und Abs 2 Satz 2) | Behoben: Gegenlesart im Kopf (Annahme 5) genannt; die Antwort ist die mit dem Ausscheiden. |
| 11 (Erfolg-Umkehrschluss) | Behoben: „§ 62 nennt keinen Erfolg.“ |
| 12 (Geldstrafe ohne Zahlung) | Behoben: fehlender Beginn ergibt `none` für das ganze Tilgungsende (Beispiel). |
| 13 (Abs 3 und 4 hart `nein`) | Behoben: Docstring von `verfolgbar` und Nicht-Modelliert-Liste nennen die Bedingung. |
| 14 (dauernde Entziehung) | Behoben: im Kopf (ApoKG) unter Nicht modelliert genannt. |
| 15 (Schlussteil und Z 1) | Behoben: Annahme 3 im Kopf ApoKG; die Frage, ob der Schlussteil den Beginn der Z 1 verschiebt, ist als Lesart ausgewiesen. |
| 16 (Klasse 4) | Behoben: Annahmenliste nummeriert, `-- Modultabelle` ergänzt, Konstantenvergleich als ausgewiesen gekennzeichnet, Beispiel mit Verfolgung nach „heute“ korrigiert (TÄKG). |

Nachtrag Lean: Die Module und die Fragen bauen mit `lake build` (`--wfail`); Beispiele mit `decide +kernel`, weil die Datumsrechnung mit `decide` die Rekursionstiefe überschreitet.
