# Review ASVG Pakete 14 und 15 (§§ 338 bis 351j, § 136 Abs 1, 2), Commit 77447962b

Zahl je Klasse: **K1: 5, K2: 3, K3: 3, K4: 4**. Inoffiziell, keine Rechtsauskunft.

## K1 (falsches Rechtsergebnis)

**K1-1 PVE: Wiederaufleben nach 5 statt 3 Jahren übersehen.** `ASVG/Einzelvertrag343.lean:487` `fruehererEinzelvertragLebtAuf` rechnet `jahre < 3`. § 709 Abs 2 ASVG: „Die im § 342c Abs. 12 genannte Frist von drei Jahren verlängert sich auf fünf Jahre, wenn die Invertragnahme spätestens zum 31. Dezember 2025 erfolgt ist.“ Für Verträge bis Ende 2025 sagt das Modell im 4. und 5. Jahr, der alte Vertrag lebe nicht auf. Vorschlag: Datum der Invertragnahme als Eingabe, Beispiele an beiden Grenzen.

**K1-2 Streichungsausschluss 2027/2029 fehlt.** `ASVG/Erstattungskodex351c.lean:420` `streichungsPflicht` gibt bei entfallenen Voraussetzungen immer `true`. Übergangsrecht zur Novelle BGBl. I Nr. 106/2025: „Sofern die Preise für die vom § 351c Abs. 18 erfassten Arzneispezialitäten im Jahr 2027 bis 1. Oktober 2027 … innerhalb des Preisbandes gesenkt werden, sind Streichungen … nach § 351f Abs. 1 aus gesundheitsökonomischen Gründen im Jahr 2027 bis 31. Dezember 2027 … ausgeschlossen“ (ebenso 2029; früher schon 2017/2019, 2021, 2023, 2025 mit eigenen Enden). Vorschlag: Grund, Jahr, rechtzeitige Senkung als Eingaben.

**K1-3 Rezeptgebühr-Untergrenze in Jahren ohne sie.** `Erstattungskodex351c.lean:361` `zielpreis` wendet die Untergrenze auf jedes Verfahrensjahr an. Abs 16 Satz 1 gilt nur für „eine[] aufgrund von Abs. 15 durchzuführende[] Preissenkung“ (2023), über Abs 17 und 18 auch 2025, 2027, 2029, nicht 2017, 2019, 2021. `zielpreis 2019 900 400 755 = some 755`, nach dem Text 520. Dazu: Schlüsselstärke (`bezugspreis`) gilt ebenfalls erst ab 2023.

**K1-4 Aufschiebende Wirkung bei Preisband-Streichung.** `Erstattungskodex351c.lean:463` `aufschubTage`: `.streichung` unbegrenzt. § 351c Abs 11 Satz 5: Streichung wegen nicht gesenkten Preises, „wobei einer Beschwerde abweichend vom § 351h Abs. 3 aufschiebende Wirkung im Ausmaß von 90 Tagen ab Einbringung der Beschwerde zukommt.“ Diesen Fall gibt es im Typ nicht; der `@nicht-modelliert`-Grund („es gibt nichts zu rechnen“, abs11/satz5) trägt nicht. Vorschlag: eigener Konstruktor mit `some 90`.

**K1-5 Beschwerdefrist ohne Wochenende/Feiertag.** `Erstattungskodex351c.lean:477` `beschwerdeRechtzeitig` = Zustellung + 28 Tage, `Bool`. Endet die Frist am Samstag, Sonntag oder Feiertag, ist die Beschwerde am nächsten Werktag noch rechtzeitig (§ 33 Abs 2 AVG über § 17 VwGVG; Sonderweg „beim Dachverband über das Internetportal“ allenfalls offen). Das Modell sagt „versäumt“. PAKET.md verlangt `Grundlagen/Fristende`. Gleich prüfen: `stellungnahmeRechtzeitig` (30/60 Tage), `dachverbandSaeumig`, `lskSaeumig`.

## K2 (unehrlich, Umkehrschluss, Widerspruch)

**K2-1 `vonSenkungAusgenommen` offen, obwohl der Text antwortet.** `Erstattungskodex351c.lean:373`, Annahme Z. 60. Abs 17: „Abs. 16 ist mit der Maßgabe anzuwenden, dass die am 1. Februar 2025 geltende Rezeptgebühr zu berücksichtigen ist“, Abs 18 ebenso für 2027/2029. Die einzige feste Jahreszahl in Abs 16 ist die in Satz 2; die Maßgabe ersetzt sie. Für 2023 gibt es ohnehin nur die Gebühr 2023. Die Funktion hat keinen Jahresparameter.

**K2-2 Erlöschen ohne Antrag an die Bundesschiedskommission.** `Fragen/Kassenvertrag.lean:33-35`, `ASVG/Schiedskommissionen344.lean:224/246/253`, Befund in `site/befunde`. § 348 Abs 3: „Mit Ablauf der Geltungsdauer des **nach Abs. 1 festgesetzten oder nach Abs. 2 verlängerten** Gesamtvertrags … erlöschen die … Einzelverträge.“ Den Fall ohne Antrag nennt Abs 3 nicht; § 343 Abs 2 (nach VfGH B390/2012 abschließend, so das Schwestermodul) nennt ihn auch nicht. Das Ergebnis mag richtig sein (Abhängigkeit vom Gesamtvertrag, § 341 Abs 2), ist aber nicht durch die zitierte Stelle gedeckt. Vorschlag: anders belegen (Rechtsprechung, Materialien) oder `none` für diesen Weg und Frage/Befund auf den Fall mit Festsetzung umstellen.

**K2-3 Preisband ohne Tatbestand.** `Erstattungskodex351c.lean:339/361`: Abs 11 Satz 1 verlangt grünen Bereich, wirkstoffgleiche Spezialitäten und bereits durchlaufene Preisreduktionen. Nichts davon ist Eingabe oder Annahme; `zielpreis` verlangt die Senkung von jedem Mittel.

## K3 (fehlende Prüfung, Geltung)

**K3-1 Befristungen nicht angegeben, Schlussbestimmungen nicht durchsucht.** „Geltung je Modul“ fehlt. Gefunden: § 351c Abs 10 tritt mit 31. Dezember 2029 außer Kraft, ab 1. Jänner 2030 gilt die Fassung vom 30. April 2017 (Altverfahren weiter neu); Abs 6, 7 Z 2, 10 (Fassung 49/2017) nur für Anträge nach dem 1. April 2017; Abs 9a ab 2018, Z 2 (Abschlag) Abs 11, 15, 16 in geltender Fassung ab 1. April 2022; § 350 Abs 1 Z 2 lit c, Z 3 und 4 (Fassung 200/2023) treten mit 31. Dezember 2029 außer Kraft. Betrifft `originalBleibt` bis `nachDritterReduktionStreichen`, `verordnungZulaessig` (.pflege), `abgabeAusgeschlossen`. Der Bericht des Autors sagt „der Zeitraum ist Eingabe“; eine solche Eingabe gibt es nicht.

**K3-2 `@key` an der falschen Funktion.** § 351h Abs 3 Satz 5 und 6 stehen als `@key` an `beschwerdeRechtzeitig` (Z. 475-476), gerechnet werden sie in `aufschubTage` (ohne Tag).

**K3-3 Unmögliche Eingaben / Lücken.** `bewilligungspflichtZulaessig true 0 3 = true` (ohne Verstoß gibt es keinen unterbliebenen Ersatz). `rueckzahlungNichtGelistet` prüft die Umsatzschwelle nicht. `zielpreis`: Annahme fehlt, dass Preis und Bezug wie die Rezeptgebühr inklusive USt sind (Abs 16 Satz 1). `nachAufhebung`: Bei Streichung oder Verschreibbarkeit ist die Folge Wiederaufnahme bzw. Aufhebung der Einschränkung, nicht „Antrag angenommen“.

## K4 (Text)

**K4-1 Altersgrenze** (`site/beitraege/altersgrenzen/ASVG-14.md`, Frage Z. ~40): „erlischt“ mit 70 ohne Hinweis auf die Ausnahmen bei drohender ärztlicher Unterversorgung (§ 342 Abs 1 Z 10). „Ohne Kassenvertrag dürfen Sie weiter ordinieren“ deckt keine zitierte Stelle (ÄrzteG).

**K4-2 Frist-Zeilen** (`site/beitraege/fristen/ASVG-14.md`): Folge „Der Einspruch hält den Vertrag nicht mehr aufrecht“ ist unverständlich; besser: „Die Kündigung wird wirksam; Sie können sie nicht mehr anfechten.“

**K4-3 Frage Wahlarzt** (`Fragen/Kassenvertrag.lean:24`): „hat keinen Kassenvertrag mehr“ trifft auch den vertragslosen Zustand (Folgefrage). Dann gilt § 131a (Betrag wie vor dem vertragslosen Zustand, Satzung kann erhöhen; `Krankenbehandlung133.erstattung131a`), nicht schlicht „80 % dessen, was sie bei einer Vertragsärztin bezahlt hätte“. Ergänzen: „andere Ärzte haben weiter Verträge“.

**K4-4 RIS-Textfehler:** § 347b Abs 2 Satz 4 (Verweis auf aufgehobenen § 347 Abs 5, einzelnes Anführungszeichen): eher Redaktionsversehen aus einer Novelle; ohne BGBl-Vergleich kein belegter RIS-Fehler. § 351f Abs 2 „Bundesministerium für Gesundheit und Frauen“ ist kein RIS-Fehler, sondern eine nie angepasste Behördenbezeichnung. Aus dem Bericht streichen oder so benennen.

## Wortvergleich (tragende Funktionen)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| erlischt / pveErlischt | § 343 Abs 2, § 342c Abs 4 | stimmt (Z 9-Zeitpunkt benannt) |
| altersende, ausschlussVerhindertErloeschen | § 343 Abs 2 Z 7, Schlussteil | stimmt |
| aufloesungPflicht | § 343 Abs 3 | stimmt |
| kuendigungWirksam | § 343 Abs 4 S 1, 2 | stimmt; „soziale Härte“ kennt der Text nicht |
| einspruchRechtzeitig, vertragBesteht…, lskSaeumig, kuendigungAbgewendet | Abs 4 S 3-6 | stimmt (lskSaeumig ohne Fristende) |
| fruehererEinzelvertragLebtAuf | § 342c Abs 12 | **K1-1** |
| altersgrenzeJahre | § 342 Abs 1 Z 10 | stimmt |
| zustaendig, beschwerdeAnsBvwg | §§ 344, 345, 347a | stimmt (stichprobenweise) |
| antragMoeglich, festsetzungsEnde, ubernaechsterMonatsletzter | § 348 Abs 1, 2 | stimmt |
| einzelvertraegeErloschen | § 348 Abs 3 | **K2-2** |
| teilkuendigungWirksam, bskAnrufbar, sperreZulaessig | §§ 348c bis 348e | stimmt (nur gegen Docstring/Stichprobe) |
| istHeilmittel, abrechnungMitKasse | § 136 Abs 1, 2 | stimmt |
| verordnungZulaessig, abgabeAusgeschlossen | § 350 Abs 1, 2 | stimmt; Befristung K3-1 |
| bewilligungEinholen, dokumentationsSanktion | § 350 Abs 3 | stimmt |
| aufnahmeRot, streichungAusRot, aufnahmeGelb/Gruen | § 351c Abs 1, 8, 9 | stimmt |
| preisfeststellung…, preisRot…, rueckzahlung… | Abs 6, 7, 9a | stimmt (K3-3) |
| originalBleibt, Nachfolger-Prozentsätze (30; 28,6/11,4; 18/15; 15/10) | Abs 10 | stimmt; Befristung K3-1 |
| preisbandProzent | Abs 11, 13-18 | Sätze stimmen (30 % 2017-2021, 20 % 2023-2029; 2027 und 2029 gelten) |
| zielpreis, vonSenkungAusgenommen | Abs 16 | **K1-3, K2-1, K2-3** |
| entscheidungsfrist, aenderungsfrist, streichungsPflicht | §§ 351d-351f | **K1-2**, sonst stimmt |
| beschwerdeRechtzeitig, aufschubTage, kostenersatz | §§ 351h, 351j | **K1-4, K1-5**; Kostenersatz stimmt mit Docstring |

## Werkzeuge

`stellen.py --streng`: 0 Fehler, 0 Warnungen. `hinweise.py`: 0. `vorpruefung.py`: 1 Hinweis (Übersicht Entscheidungsfrist, vom Autor begründet). `kernlogik.py`: 0 harte Verstöße. `zitate.py --offline`: OK, 10 Dokumente ohne Zwischenspeicher nicht geprüft.

## Nicht geprüft

Kein Bau, kein Gate, keine Mutation. Zitierte Entscheidungen nicht am Volltext nachgeprüft (eigene Suchen nur zum Erlöschen: keine einschlägige Justiz-Entscheidung gefunden). VfGH-Aufhebungen nicht eigens gesucht; in den gelesenen Sätzen nur RIS-Anmerkungen zu vom Gesetzgeber aufgehobenen Absätzen. Wortlaut §§ 338, 341, 342, 342a, 342c Abs 5-11, 344-347a, 348a-348g, 351j nur stichprobenweise. Stichproben früherer Reviews entfällt (keine mitgeliefert).
