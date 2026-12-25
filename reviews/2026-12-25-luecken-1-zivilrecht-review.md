# Review Lücken 1, Zivilrecht (`luecken-1`, e4b127c81 und 673f622b0), 25. 12. 2026

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

## Befunde

### Klasse 1: falsches Recht

1. **§ 22 EheG, Übergangsrecht** (`EheG/NichtigkeitEhefaehigkeit.lean:37`, `:68`, `:95`; `10001871/p22/abs1`). Der Kopf sagt, die Fassung für vor August 2025 geschlossene Ehen sei ‚nicht geklärt‘; `alte_fassung_paragraf35` sagt ‚heute ist sie es‘. Beides ist falsch. § 131 Abs 2 Z 2 EheG (`NOR40270609`): „Die §§ 1 und 6, 10, 22, 35, 40 und 42 sind in der Fassung vor dem EPaRÄG 2025 anzuwenden, wenn die Ehe vor Inkrafttreten des EPaRÄG 2025 geschlossen wurde.“ Abs 1 Z 2: §§ 1 und 22 idF 2. ErwSchG gelten nur bei Begründung nach dem 30. Juni 2018. `EheG/Aufhebung.lean` wendet § 131 Abs 2 Z 2 bereits an (Widerspruch im Bestand).
   *Richtig:* Die Fassung folgt aus dem Tag der Eheschließung (bis 30. 6. 2018 alte Fassung, Geschäfts- und Urteilsfähigkeit; 1. 7. 2018 bis 31. 7. 2025 `NOR40192560`; ab 1. 8. 2025 neu). Für die erste Fassung mindestens ‚nicht gerechnet‘ als Ausgang.
2. **§ 536 ABGB, Bedingung tritt vor dem Tod ein** (`ABGB/ErbanfallSicherheiten.lean:64`). `anfallstag` gibt bei `.eingetreten t` immer `t`, auch wenn `t` vor dem Tod liegt. Beispiel: Tod 1. 3. 2026, Bedingung eingetreten 1. 1. 2025, möglicher Erbe stirbt 1. 6. 2025: `erwirbt` = `.ja`. Er ist vor dem Erblasser gestorben.
   *Richtig:* Erbanfall ist der spätere der beiden Tage; dazu ein Grenztest.
3. **§ 933b Abs 3, Fristende am freien Tag** (`VGG/Rueckgriff.lean:103`, `verjaehrung_beispiele_abs3`). Der Satz legt das Ende auf Samstag, 20. 1. 2029; `rechtzeitig` weist die Klage am Montag, 22. 1. 2029, ab. Die Verjährungsfrist mit Klage wird verschoben (§ 903 Satz 3 ABGB, Art 5 EuFrÜb; die im Repo in `Grundlagen/Fristende` belegte Linie OGH RS0017550, 1 Ob 55/13i). Die Rechnung bestand schon vorher; das Paket schreibt das Unterlassen als Annahme fest und setzt `verjaehrungEndeMitStreit` darauf auf.
   *Richtig:* Ende über `Grundlagen.Fristende` mit Rahmen als Parameter (wie `ABGB/Verjaehrung`), oder `offen` zwischen beiden Tagen.
4. **§ 24 MRG, Anwendungsbereich; Frage ‚Aufzug‘** (`Fragen/Miete.lean:149`, `MRG/Gemeinschaftsanlagen.lean:67`). Die Frage sagt jedem Mieter „Ja“ zu Aufzugkosten nach § 24. § 24 gilt nur in der Vollanwendung: § 1 Abs 4 MRG nennt für die Teilanwendung nur §§ 14, 16b, 29 bis 36, 45, 46, 49 (Wortlaut im Kopf von `MRG/Mietvertrag`). Weder Modul noch Frage nennen das.
   *Richtig:* Parameter bzw. ausgewiesene Annahme ‚Vollanwendung‘, in der Frage ein Halbsatz (‚in einer Wohnung, für die das MRG voll gilt‘).

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

5. **§ 1096, Anzeige nach § 1097** (`ABGB/BestandErhaltungZinsbefreiung.lean:102`, `p1096/abs1/satz2`; Frage ‚Heizung‘). `befreitDemGrunde` und die Frage kennen die Anzeige nicht, und ‚Spannungen: keine‘. OGH RS0126618 (6Ob38/11y, 8Ob90/10h, 10Ob4/16k, 5Ob176/23b): »Die Mietzinsminderung nach § 1096 ABGB setzt eine Anzeige iSd § 1097 ABGB voraus.« RS0134684 (5Ob176/23b, 9Ob20/23s) gibt das für unverschuldete Unkenntnis auf.
   *Richtig:* Anzeige bzw. unverschuldete Unkenntnis als Eingabe (oder Spannung mit zwei Lesarten), in der Frage ‚melden Sie den Ausfall sofort‘.
6. **§ 924, Beginn bei Annahmeverzug** (`ABGB/Gewaehrleistung.lean:169`). OGH RS0126586 (4Ob147/10m): »Die Frist des § 924 zweiter Satz ABGB beginnt zu laufen, wenn der Käufer oder Werkbesteller in Annahmeverzug gerät«. Weder gerechnet noch unter ‚Nicht modelliert‘, obwohl der Rechtssatz in der gelisteten Trefferliste (9 von 9) steht.
   *Richtig:* Doc und Parametername ‚Übergabe oder Beginn des Annahmeverzugs‘, Rechtssatz zitieren.
7. **§ 933b Abs 1 Satz 2, frühere Übergeber** (`VGG/Rueckgriff.lean:119`, `:94`). `kettenanspruch` hat nur ‚Vormann Unternehmer‘ und ‚selbst Gewähr geleistet‘; dass am Ende der Kette ein Unternehmer einem Verbraucher Gewähr geleistet hat (Satz 1, „Dasselbe gilt“), fehlt. Die Höhe ist für sie nicht berechenbar: `rueckgriffCent` gibt ohne `gewaehrAnVerbraucherGeleistet` 0.
   *Richtig:* Voraussetzung ergänzen und dem Betrag denselben Zugang öffnen (samt Abs 2 und Deckel Satz 3).
8. **§ 9c Abs 1 Satz 2 KSchG** (`KSchG/Herstellerreparatur.lean:109`). Der Auftrag muss Aufgaben „in Erfüllung der Pflichten des Herstellers gemäß der Verordnung (EU) 2024/1781“ betreffen; `istBevollmaechtigter` lässt jeden schriftlichen Auftrag genügen.
   *Richtig:* Parameter `schriftlichFuerOekodesignAufgabenBeauftragt` mit diesem Doc-Text.
9. **§ 24 Abs 3 MRG** (`MRG/Gemeinschaftsanlagen.lean:92`). Der Verweis auf § 21 Abs 3 bis 5 hat eigene Rechtsfolgen (Jahrespauschalverrechnung, höchstens 10 vH über dem Vorjahr, Abrechnung bis 30. Juni), steht nur als `@nicht-modelliert: Verweis`, und in `MRG/` wurde keine Rechnung dazu gefunden. Nach AGENTS.md trägt der Grund nicht.
   *Richtig:* rechnen (Teilbetrag-Deckel, Abrechnungsfrist) oder als offenes Paket vermerken.

### Klasse 3: schwacher Satz oder Test

10. `uebergabelage` gibt `.vermutet`, wenn der Mangel vor der Übergabe ‚hervorkommt‘ (unmögliche Eingabe nicht abgefangen). Dazu § 924 an freien Tagen: keine benannte Lesart mit Gegenlesart (`ABGB/Gewaehrleistung.lean`, Annahme 4).
11. § 933b Abs 3 Satz 2: Dass die Streitverkündigung auch die fünf Jahre hemmt, steht nur im Kopf; kein Doc-Kommentar ‚Lesart‘ an `verjaehrungEndeMitStreit`, kein Satz mit dem Unterschied.
12. Funktionen ohne eigenen Gehalt: `Naturalersatz.form` benennt nur die Wertung um; `istGemeinschaftsanlage` ist mit `anteil` nicht verbunden; `inAnhangII` spricht die Liste nach.
13. § 1374 Satz 2: `buergeTauglich` liefert `.nein`, wo der Satz nur sagt, wer tauglich „ist“. Vertretbar als Definition, dann als Lesart benennen.

### Klasse 4: Prosa

14. Veraltete Verweise: `ABGB/BestandZinsErlass.lean:6` und `ABGB/BestandGebrauch.lean:6` sagen, § 1096 (und § 1109) stehe in `MRG.Mietvertrag`; `VGG/Garantie.lean:104` führt § 9b Abs 2, 4, 5 als nicht modelliert.
15. `ABGB/Naturalersatz` nennt weder RS0030487 (2Ob49/59 u. a.; Reparatur »muss nicht schon deshalb untunlich sein«, weil sie mehr als den Wert kostet) noch § 1332a (Heilungskosten beim Tier).
16. `ABGB/Gewaehrleistung`: Vorrang der Viehmängelverordnung (§ 925) bei Tieren nicht erwähnt. `mobiltelefonOderSlateTablet` ohne die schnurlosen Telefone im Doc. Satznamen `gegenbeweis_widerlegt`, `heizkg_geht_vor`, `verfahren_grenze` doppelt im Repo.
17. Frage ‚Fahrrad von privat‘: sagt nicht, dass der Käufer den Mangel selbst beweisen muss (RS0124354); bei einem gebrochenen Rahmen ist das der Streitpunkt.

## Wortvergleich (eigener)

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `regelwerk` | § 1503 Abs 20, § 1 VGG | stimmt für Sachen gegen Entgelt; unentgeltlich und unbewegliche Sachen nicht ausdrückbar (Entgelt ist als nicht modelliert ausgewiesen) |
| `mangelhaft` | § 922 Abs 1 | stimmt |
| `aeusserungBindet` | § 922 Abs 2 | stimmt (vier Urheber, drei Ausnahmen, ‚weder … noch‘) |
| `uebergabelage` | § 924 | stimmt; Abweichung Befund 6, 10 |
| `sekundaer`, `stehtZu` | § 932 Abs 1, 2, 4 | stimmt (Abs 4 Satz 1 und 2, Geringfügigkeit nur bei Auflösung) |
| `kettenanspruch` | § 933b Abs 1 Satz 2 | Abweichung Befund 7 |
| `rueckgriffCent` | § 933b Abs 1, 2 | stimmt für den letzten Übergeber |
| `verjaehrungEndeTag`, `…MitStreit` | § 933b Abs 3 | Abweichung Befund 3, 11 |
| `ausschlussVerbindlich` | § 933b Abs 4 | stimmt |
| `erhaltung` | § 1096 Abs 1 Satz 1, § 879 Abs 3 | stimmt mit den genannten Linien |
| `befreitDemGrunde` | § 1096 Abs 1 Satz 2 | Abweichung Befund 5 |
| `befreiungCent` | ebenda | stimmt; Abrunden ist Annahme |
| `verzichtWirksam` | Satz 3 | stimmt |
| `paechterTraegtCent` | § 1096 Abs 2 | stimmt |
| `zustand`, `einwandSchuetzt` | § 1109 | stimmt |
| `aufloesungsklage` | § 1210 Abs 1, 2 | stimmt; Abs 3 nur für den Ausschluss als Satz gezeigt |
| `form`, `betragCent` | § 1323 | stimmt |
| `grad`, `schwaegerGrad` | § 41, § 43 Abs 3 EPG | stimmt |
| `vomEhebegriffErfasst` | § 44 | stimmt |
| `zulaessig` | § 137 Abs 2 Satz 2 | stimmt |
| `verliertKraft` | § 9 | stimmt |
| `anfallstag`, `erwirbt` | § 536 | Abweichung Befund 2 |
| `erbfaehig` | § 538 | stimmt |
| `mussAnnehmen` | § 1374 Satz 1 | stimmt |
| `buergeTauglich` | § 1374 Satz 2 | Befund 13 |
| `pflichtAm` | § 41a Abs 45 KSchG | stimmt (Anknüpfung an das Verlangen als Annahme) |
| `istHersteller` | § 9b Abs 2 | stimmt, zwei Lesarten |
| `istBevollmaechtigter` | § 9c Abs 1 | Abweichung Befund 8 |
| `istImporteur`, `istVertreiber` | § 9c Abs 2, 3 | stimmt |
| `reparaturGehoerig`, `ueberholteWareAnbietbar` | § 9b Abs 4, 5 | stimmt |
| `traegtKosten`, `anteil` | § 24 Abs 1, 2 MRG | Abweichung Befund 4 |
| `pauschaleEinhebbar` | § 24 Abs 2a | stimmt |
| `neueFassung2/16/29/37` | § 49k Abs 2 bis 5 | stimmt |
| `geheilt`, `nichtig` | § 22 EheG | je Fassung stimmt; Wahl der Fassung Befund 1 |

## Zusatzfragen

1. **Gewährleistung.** Öffentliche Äußerungen, drei Ausnahmen, sechs Monate (10. 9. ja, 11. 9. nein), Gegenbeweis, Unvereinbarkeit, Vorrang der Verbesserung und alle Wechselgründe stimmen. Geringfügigkeit: schon in der Fassung bis 2021 (`NOR40018130`) schließt ein geringfügiger Mangel die Wandlung aus; für alte Verträge ist `stehtZu` als ‚neue Fassung‘ ausgewiesen. ABGB oder VGG: VGG bei Verbraucherverträgen ab 1. 1. 2022 über Waren und digitale Leistungen; Tiere und B2B/privat ABGB. Unbewegliche Sachen und Bauverträge haben in `VGG.Geltungsbereich.Vertrag` keinen eigenen Gegenstand (nur über `sonstigeAusnahme`). Kein Widerspruch zu `VGG/*`, `FAGG/Verbraucherkauf`, `GewaehrleistungFaelle`, `Faelle/Gewaehrleistung`, `OnlineShopAGB` gefunden (diese nur per Fundstellensuche gelesen); `FAGG` kennt kein Vertragsdatum (bestand).
2. **Fristende.** § 933b Abs 3: verschieben oder `offen` (Befund 3). § 924 ist eine Vermutungsfrist ohne Handlung: rechnerischer Tag zulässig, aber als Lesart mit Gegenlesart zu nennen (Befund 10). `ABGB/Verjaehrung` rechnet mit `letzterTag` (verschoben); `VGG/Frist.verjaehrungEnde` verschiebt nicht (bestand, außerhalb des Pakets, derselbe Mangel).
3. **§ 933b.** Unternehmer, Aufwand (alle drei Bedingungen), Vereinbarung und Übergangsrecht (§ 1503 Abs 20) stimmen; frühere Übergeber Befund 7, Hemmung Befund 3 und 11, Deckel nur über die Eingabe.
4. **Bestand.** Übergabe und Erhaltung, Dauer und Maß, Verschulden, Verzicht (nur Miete unbeweglicher Sachen, im Voraus), Pächter, § 1109 stimmen. Kein Widerspruch zu `BestandZinsErlass`, `BestandEnde`, `MRG/Mietvertrag`; veraltete Verweise Befund 14. §§ 3 und 8 MRG sind ausgewiesen. Hinnahme und vorbehaltlose Zahlung: 6Ob60/25d (18. 3. 2026) bestätigt; 8Ob6/24a (22. 3. 2024, unter Berufung auf 9 Ob 4/23p) bestätigt die sachliche Rechtfertigung auch bei teilweiser Überwälzung. Anzeige § 1097: Befund 5. Rückstellung bei Mietzinsschulden: Zurückbehaltung und Aufrechnung schützen nicht, gerechnet.
5. **§ 1323:** `form` gibt nur die Tunlichkeit weiter, `betragCent` addiert, `betragNachVerschulden` verbindet mit § 1324. Untunlichkeit ist ausgewiesen nicht modelliert (Befund 15). § 1331 (Vorliebe) und § 1332 bleiben in `ErsatzUmfang`. **§ 41:** gerade Linie, Seitenlinie, Halbgeschwister, Schwägerschaft, 0/0 stimmen. **§ 44:** VfGH G 258/2017 vom 4. 12. 2017 als RIS-Rechtssatz vorhanden, Darstellung stimmig (Volltext nicht gelesen). **§ 137:** stimmt.
6. **§§ 536, 538, 1374:** Befunde 2, 13. **§ 1210:** wichtiger Grund und Nichtigkeit des Ausschlusses stimmen; die Rechnung über § 133 UGB ist bei gleichem Wortlaut sauber. **§ 9:** stimmt.
7. **Reparatur.** Geltung ab 1. 10. 2026; § 41a Abs 45 enthält keine Anwendungsregel nach Vertragstag. Reihenfolge Hersteller, Bevollmächtigter, Importeur, Vertreiber stimmt; § 9b Abs 3 bis 6 vollständig (hier und in `VGG/Garantie`). Anhang II (CELEX 32024L1799): zehn Gruppen, Liste richtig, Nr. 10 sind Waren mit Batterien für leichte Verkehrsmittel. Spätere delegierte Änderungen (Art 5 Abs 9) nicht geprüft, das Modell nennt den Stand ‚bei Kundmachung‘. Frage ‚Waschmaschine‘: richtig, keine falsche Entwarnung. § 9a: `VGG/Garantie` reicht (Abs 1 Satz 2 nur über die Dauer, dort ausgewiesen).
8. **§ 24:** Befunde 4, 9. **§ 49k:** Stichtag, Erneuerung, alte Befristung, Valorisierung, Verfahren stimmen. `MRG/Mietvertrag` gibt für Unternehmer-Verträge vor 2026 mit 36 bis 59 Monaten ‚zu kurz, unbefristet‘: **falsch für diese Verträge** (bestand vorher, im Doc von `mindestbefristungMonate` ausgewiesen, nicht Teil des Diffs, daher nicht gezählt). Die Webseiten-Prüfung (`Mietvertragscheck`) rechnet nach Datum; die gesehenen Fragen und Änderungssätze sprechen von 2026. Kleinster Weg: in Modulkopf und Prüfungsergebnis ‚gilt für Verträge ab 2026‘; sauber: Abschlusstag als Pflichtfeld.
9. **§ 22 EheG:** Befund 1. Heilung stimmt. Klagerecht (§ 28) steht in `EheG/Nichtigkeitsklage` und wählt die Fassung nach dem Schriftsatz, passend zu § 131 Abs 1 Z 2.
10. **Fehlende @key.** § 1210 und § 9 wären inhaltlich vollständig, aber beide Module haben keinen einzigen Tag; ein erster Tag zöge alle Paragraphen der Fassungszeile nach. Nicht zumutbar in diesem Paket. § 41a KSchG ebenso nicht (nur Abs 45 einschlägig). § 43 EPG: nur Abs 3 gerechnet, Tag nur mit Begründungen für die übrigen Absätze.
11. **Rechtsprechung.** Texte geprüft: RS0124354, RS0122926, RS0120550, RS0126728, RS0021408, 6Ob60/25d, 8Ob6/24a: stimmen. Übersehen: RS0126586 (Befund 6), RS0126618 und RS0134684 (Befund 5), RS0030487 (Befund 15). Zu § 932 Abs 4 nicht eigens gesucht; § 933b: zwei Treffer, beide genannt. Fragen: höchstens fünf Sätze, ‚Sie‘-Form, klare erste Antwort, keine Dubletten; inhaltlich Befunde 4, 5, 17.
12. **Kopftexte:** verständlich, jedes neue Modul hat ‚Befunde‘, keine lokalen Pfade.
13. **Rechenproben:** 10. 3. + 6 Monate = 10. 9.; 900 € × 40 % × 10/30 = 120 €; 1 000 + 300 = 1 300 €; Cousins 2 + 2 = 4; 150 000,01 € über der Hälfte von 300 000 €; 17 Jahre nichtig; 1. 10. 2026 Pflicht; 3 000 € × 60/600 = 300 €; 2. 7. 2023 neu; 10. 1. bis 10. 3. 2028 = 60 Tage. Alle stimmen rechnerisch.
14. **Annahmen und Nicht modelliert:** nicht tragfähig: § 22 ‚nicht geklärt‘ (1), § 933b Tage rechnerisch (3), § 24 Abs 3 (9). Die übrigen tragen.
15. **Ergebnistypen:** ‚offen‘ und `none` sind überwiegend sauber; `fahrrad_nicht_genannt` = `false` ist bei abschließender Liste richtig. Keine toten Parameter gefunden (`aufhebungsgrund35` wird nur in der alten Fassung gelesen, ausgewiesen).
16. **@key:** `stellen --streng` sauber; an den Stichproben wird gerechnet. `@nicht-modelliert` bei §§ 9b, 9c verweist auf vorhandene Rechnung in `VGG/Garantie` (trägt). Ausnahme § 24 Abs 3 (9).

## Werkzeuge

* `stellen.py --streng`: 39/39 Absätze, 68/68 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py`: 0 Fehler, 2 Hinweise: `fahrrad_nicht_genannt` (begründet), `wortlaut_nie_entschuldigend` (bestand). 16 Rechtssatz-Zitate ohne Text im Zwischenspeicher nicht prüfbar.
* `zitate_gate.py`: 1501 gegen Bestand 1581 (offline, 260 Dateien ohne Text übersprungen), kein Anstieg.
* `kernlogik.py`: Bestände unverändert, 0 harte Verstöße.
* `doppelte-saetze.py`: drei Namen (Befund 16). `spannung-namen.py`: nichts. Die neuen Module führen keine Spannung mit ‚Art‘.
* `mutiere`: nicht gelaufen (Auftrag); Angaben des Paketberichts nicht nachgeprüft.
* Fehlende Grenztests: § 536 Bedingung vor dem Tod; § 933b Ende am freien Tag; § 924 Hervorkommen vor Übergabe; § 22 Eheschließung vor und nach den Stichtagen.

## Satz für Satz

In Ordnung: §§ 922, 932 ABGB; § 1109; §§ 9, 41, 44, 137, 538 ABGB; § 43 Abs 3 EPG; § 1210; § 9b KSchG; § 49k MRG.
Mit Befund: § 924 (6, 10), § 933b (3, 7, 11), § 1096 (5), § 1323 (12, 15), § 536 (2), § 1374 (13), § 9c (8), § 24 MRG (4, 9), § 22 EheG (1).

## Eigene Mutanten

Keine (Auftrag). Befund 2 ist von Hand nachgerechnet, nicht gebaut.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Nichts gebaut: kein `lake build`, kein Gate, keine Mutation, keine Linkprüfung.
* 7 Ob 92/13z, RS0018547, RS0128891, RS0021233, RS0126571, RS0069987, RS0143705, RS0128946, RS0030228, RS0132537, RS0131099 nicht nachgelesen.
* VwGH und VfGH (außer Trefferliste G 258/2017) nicht durchsucht.

## Zahl und Urteil

Klasse 1: 4. Klasse 2: 5. Klasse 3: 4. Klasse 4: 4.

1. K1: § 22 EheG, Übergangsrecht steht in § 131 und wird verneint.
2. K1: § 536, Bedingung vor dem Tod gibt Vorverstorbenen ein Erbrecht.
3. K1: § 933b Abs 3, Verjährungsende am Samstag nicht verschoben.
4. K1: § 24 MRG, Frage ‚Aufzug‘ ohne Vollanwendung.
5. K2: § 1096 ohne Anzeige nach § 1097.
6. K2: § 924, Fristbeginn bei Annahmeverzug fehlt.
7. K2: § 933b, frühere Übergeber unvollständig.
8. K2: § 9c, Inhalt des Auftrags an den Bevollmächtigten fehlt.
9. K2: § 24 Abs 3 nur zitiert.
10. K3: § 924, unmögliche Eingabe und unbenannte Lesart.
11. K3: Hemmung der Fünfjahresfrist ohne Satz zur Lesart.
12. K3: drei Funktionen ohne eigenen Gehalt.
13. K3: § 1374 Satz 2, Umkehrschluss.
14. K4: veraltete Verweise.
15. K4: § 1323, RS0030487 und § 1332a fehlen.
16. K4: § 925, Doc-Lücke, doppelte Satznamen.
17. K4: Frage ‚Fahrrad‘ ohne Beweislast für den Mangel.

**Urteil: nicht reif.** Befunde 1 bis 5 vor dem Merge beheben; jeder ist örtlich begrenzt, danach kurze Nachprüfung.

## Erledigung

Alle siebzehn Befunde am Normtext geprüft; jeder trägt. Behoben:

1. § 22 EheG: `Fassung22` mit drei Zeiträumen aus dem Tag der Eheschließung (§ 131 Abs 1 Z 2, Abs 2 Z 2), Grenztage 30. 6./1. 7. 2018 und 31. 7./1. 8. 2025 (`fassung22_grenzen`).
2. § 536: Erbanfall ist der spätere der beiden Tage; wer vor dem Erblasser stirbt, erwirbt nichts, auch bei offener Bedingung (`vor_dem_erblasser_verstorben`). `erwirbt` nimmt zuerst den Todestag.
3. § 933b Abs 3 und § 28 VGG: Verjährungsende über `Grundlagen.Fristende` (`verjaehrung_am_freien_tag`, `rueckgriff_am_freien_tag`), auch bei `rechtsmangelVerjaehrungEnde` (derselbe Mangel, im Bericht nicht genannt). Die Gewährleistungsfrist selbst und die Vermutungsfrist sind keine Frist mit Handlung und rücken nicht (Lesart im Kopf).
4. § 24 MRG: `anteil` und `pauschaleEinhebbar` verlangen den Anwendungsbereich (neue Vorschrift `gemeinschaftsanlagen24`), Frage ‚Aufzug‘ mit Halbsatz.
5. § 1096: Anzeige, Kenntnis des Vermieters (RS0020583) und unverschuldete Unkenntnis (RS0134684) als Eingaben; Frage ‚Heizung‘ ergänzt.
6. § 924: Beginn bei Annahmeverzug (RS0126586) in Doc und Parametername.
7. § 933b Abs 1 Satz 2: `Glied` (letzter oder früherer Übergeber), Betrag auch für frühere (`fruehere_uebergeber_betrag`); `kettenanspruch` entfällt.
8. § 9c: Parameter `schriftlichFuerOekodesignAufgabenBeauftragt`.
9. § 24 Abs 3: `jahrespauschaleZulaessig` und `anlagenAbrechnungRechtzeitig` mit Grenztagen; der Rest des § 21 Abs 3 bis 5 ist unter ‚Nicht modelliert‘ als Folgepaket genannt.
10. § 924: Hervorkommen vor dem Beginn ist `vorFristbeginn`; freier Tag als benannte Lesart mit Gegenlesart (`vermutung_freier_tag_lesart`).
11. § 933b: Lesart an `verjaehrungEndeMitStreit`, Satz mit dem Unterschied (`streitverkuendung_hemmt_auch_fuenf_jahre`).
12. `form` ist durch `ersatz` (mit Betrag) ersetzt, `istGemeinschaftsanlage` gestrichen, `inAnhangII` ist mit `pflichtAm` verbunden (`fahrrad_nicht_genannt`).
13. § 1374 Satz 2: Umkehrschluss als Lesart mit Gegenlesart benannt.
14. Verweise in `BestandZinsErlass`, `BestandGebrauch`, `VGG/Garantie` berichtigt.
15. RS0030487 und § 1332a in `ABGB/Naturalersatz`.
16. § 925 genannt, schnurlose Telefone im Doc, Satznamen eindeutig (`gegenbeweis_widerlegt_924`, `heizkg_ohne_anteil`, `verfahren_grenze_49k`).
17. Frage ‚Fahrrad‘ sagt, dass der Käufer den Mangel selbst beweisen muss.

Zusätzlich (im Bericht außerhalb gezählt): `MRG/Mietvertrag` hat das Feld `abschluss`; für vor 2026 geschlossene Befristungen genügen drei Jahre (`befristung_vor_2026_genuegen_drei_jahre`, § 49k Abs 4). `Uebergang5Milg` importiert dafür die Mietvertragsprüfung nicht mehr; der Vergleichssatz steht jetzt als `abschluss_wie_uebergangsrecht49k` in `Pruefungen/Mietvertragscheck`. `abwaerts_p2_zu_kurz` braucht die Voraussetzung ‚ab 2026‘ nicht mehr.

**Offen:** Folgepaket zu § 21 Abs 3 bis 5 (über § 24 Abs 3); Viehmängelverordnung.

**Mutation** (`-j 1`, nur geänderte Definitionen): `Rueckgriff` 22/22, `BestandErhaltungZinsbefreiung` 7/7, `Gewaehrleistung` 9/9, `Herstellerreparatur` 11/11, `NichtigkeitEhefaehigkeit` 7/8, `ErbanfallSicherheiten` 14/15, `VGG/Frist` 4/5, `Naturalersatz` 3/4, `Gemeinschaftsanlagen` 45/46, `MRG/Mietvertrag` gegen die Sätze der Prüfung 2 40/49. Die Überlebenden sind gleichwertig (symmetrische Argumente in `nichtig`, `ersatz`, `anteil`; `<` gegen `≤` bei gleichen Tagen in `anfallstag` und `rechtsmangelVerjaehrungEnde`) oder liegen in unveränderten Teilen von `klauselMaengel` und `giltAlsUnbefristet`. Für `einredeMoeglich`, `verjaehrungEnde` und `rechtzeitig` erzeugt das Werkzeug keinen gültigen Mutanten.

**Geprüft:** gezielt mit `--wfail` die geänderten Module, ihre direkten Aufrufer und die Fragen; `check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py --nur-fehler`, `stellen.py --streng`, `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py`, Schnappschüsse der Prüfung Mietvertrag (unverändert). Kein Gate, kein Vollbau.
