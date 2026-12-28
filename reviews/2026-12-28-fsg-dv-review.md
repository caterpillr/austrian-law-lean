# Zweitleser-Review FSG-DV (10012724), §§ 1–9, 11, 14–16 und Anlagen

Stand 28. 12. 2026, nur gelesen (`git diff main...fsg-dv`), nichts gebaut.

Klassen: K1 falsches Rechtsergebnis · K2 unehrlicher Typ, Umkehrschluss, Widerspruch, falsche Aussage · K3 fehlende Prüfung · K4 Text.

## K1 – falsches Rechtsergebnis

### K1-1 Code 96 wird als Beschränkung gerechnet
`AustrianLawLean/FSGDV/Codes2.lean:280`, Tests `:425-429`.

FSG-DV § 2 Abs 3 Z 96: „Fahrzeuge der Klasse B mit einem Anhänger mit einer höchstzulässigen Gesamtmasse von mehr als 750 kg, wobei die höchstzulässige Gesamtmasse dieser Fahrzeugkombination mehr als 3 500 kg, jedoch nicht mehr als 4 250 kg beträgt“.

Code 96 erweitert die Klasse B (FSG § 2 Abs 2 Z 2). Das Modell gibt aber `ja` („Fahrt nicht gedeckt“) für jede Fahrt außerhalb des Zusatzfensters: Anhänger 750 kg und Kombination 4 000 kg, Anhänger 751 kg und Kombination 3 500 kg, auch für das Auto ohne Anhänger. Das widerspricht `frage_anhaenger` (`Anhaenger2.mitKlasseB 750 4000 0 false = true`).

Vorschlag: Code 96 aus `codeStehtEntgegen` herausnehmen und als Berechtigung wie 114–116 führen; wenn er bleibt, `ja` nur, wenn weder B noch Code 96 die Fahrt decken. Tests anpassen.

### K1-2 Codes 79.06 und 79.05 sperren Fahrten, die die Klasse erlaubt
`Codes2.lean:278-279`, Tests `:420`, `:423`.

FSG-DV § 2 Abs 3 Z 79: „Im Rahmen der Anwendung des Artikels 13 dieser Richtlinie nur Fahrzeuge, die den in Klammern angegebenen Spezifikationen entsprechen.“ Bei 79.01 bis 79.04 heißt es „Beschränkung auf …“, bei 79.05 und 79.06 nicht.
FSG § 41a Abs 3: „Folgende Berechtigungen bleiben auch nach dem 19. Jänner 2013 bestehen: … Ziehen von Anhängern mit einer höchstzulässigen Gesamtmasse von mehr als 3500 kg mit der Klasse BE.“

Das Modell sagt: Wer BE mit 79.06 hat, darf keinen Anhänger bis 3 500 kg ziehen. Das ist das Gegenteil eines gewahrten Rechts. Bei 79.05 ebenso: `ja` für ein gewöhnliches A1-Motorrad bis 0,1 kW/kg (FSG § 41a Abs 3 nennt 79.05 nicht; Art. 13 der Richtlinie 2006/126/EG wahrt früher erteilte Berechtigungen ohne Einschränkung). Die Gegenlesart („nur Fahrzeuge, die den Spezifikationen entsprechen“) darf man nennen, dann aber `offen`, nicht fest `ja`.

Vorschlag: beide Fälle nicht als Sperre rechnen (`nein` bzw. `offen`).

## K2

### K2-1 Falsche Aussage zu Code 73 (eine „Spannung“, die es nicht gibt)
`Codes2.lean:38`; `reviews/2026-12-28-fsg-dv.md:23` und `:76`.

Im Modul: „die Richtlinie 2006/126/EG führt unter diesem Code auch dreirädrige.“ Das galt für die Urfassung 2006. Die Richtlinie (EU) 2015/653 führt: „73. Nur für vierrädrige Kraftfahrzeuge der Klasse B (B1)“; auch die Fassung 2012/36/EU nennt nur vierrädrige. Verordnung und Richtlinie stimmen überein. Zu Frage 8: weder Unterschied noch Fehler. Vorschlag: die Aussage streichen.

### K2-2 Falsche Aussage zu Code 104
`Codes2.lean:42`.

„Die Codes 104, 105, 112, 113 und 120 sind aufgehoben“ – Code 104 gilt: FSG-DV § 2 Abs 4: „104 Lenkberechtigung ist auf Grund ärztlicher Kontrolluntersuchungen gemäß § 2 Abs. 3 letzter Satz der FSG-GV zu verlängern“. Derselbe Absatz sagt selbst „und 104, der noch in § 2 Abs 4 steht“. Vorschlag: 104 streichen; für die anderen nur behaupten, was die Aufhebungsvermerke belegen.

### K2-3 VwGH 2001/11/0026 überschießend zusammengefasst
`AustrianLawLean/FSGDV/Auslandsklassen8.lean:24`.

„Für die Umschreibung sind nur Verkehrszuverlässigkeit und gesundheitliche Eignung zu prüfen.“ Der Rechtssatz sagt: Von den allgemeinen Erteilungsvoraussetzungen (§ 3, §§ 6–12 FSG) sind nur diese beiden zu prüfen; die Voraussetzungen des § 23 Abs 3 treten hinzu. FSG § 23 Abs 3 verlangt heute Mindestalter und die Z 1 bis 5 (etwa sechs Monate Aufenthalt, Wohnsitz). Die Entscheidung erging zu einer alten Fassung. Vorschlag: „Statt der allgemeinen Erteilungsvoraussetzungen nur …; die Voraussetzungen des § 23 Abs 3 FSG gelten zusätzlich (zu einer früheren Fassung).“

### K2-4 `codeStehtEntgegen` kennt die Klasse nicht, für die der Code gilt
`Codes2.lean:262-281`.

79.01 bis 79.04 beschränken eine einzelne Klasse (§ 3 Abs 2: AM mit 79.01 oder 79.02). Wer B und AM mit 79.01 hat, bekommt für die Fahrt mit dem Auto `ja`. Vorschlag: Klasse der Fahrt und des Eintrags als Eingabe, oder im Doc ausdrücklich sagen, dass nur Fahrten in der Klasse des Codes gemeint sind.

### K2-5 `spalte10VorMindestalter` prüft die eigene Voraussetzung nicht
`Codes2.lean:340-345`. § 3 Abs 3 Satz 1 setzt die Prüfung **vor** dem Mindestalter voraus. Geburt 1980, Erteilung 2026, Klasse C ergibt `some` 2001. Vorschlag: `none`, wenn das Alter erreicht ist (oder das Prüfungsdatum als Eingabe).

### K2-6 Funktionen, die mehr entscheiden, als geprüft ist
- `MotorradAusbildung7.lean:117` `anrechenbar`: letzte Einheit **nach** dem Bezugstag ergibt `ja`.
- `Mopedpruefung11.lean:66` `bestanden`: 30 richtige von 20 Fragen ergibt `ja`.
- `Mopedpruefung11.lean:115` `aufzubewahrenBis`: rechnet ab „ausbildung“; welcher Tag die Frist auslöst, ist fest gewählt. Am Text prüfen und gegebenenfalls offen ausweisen.
- `ErsteHilfe6.lean:126` `bescheinigungAuszustellen`: `ja` aus Mitarbeit und Formangaben, also aus notwendigen Bedingungen; Umfang und Teilnahme werden nicht gefragt. Name oder Doc anpassen.
- `MotorradAusbildung7.lean:111` `ausbildung111Genuegt`: `ja` ohne die Pflichtübungen des § 7 Abs 2 und ohne die Stelle (Satz 4, 5); im Doc sagen.
- `Auslandsklassen8.lean:72` `umfangNichtRl`: bei richtlinienkonformem Schein `none`; damit fällt auch Code 73 (B1) weg, obwohl Satz 2 für sich stehen kann. Als offene Lesart ausweisen.
- Wertungen als `Bool`: `beruecksichtigungswuerdig` (`Auslandsklassen8.lean:118`), `besondersUnterwiesen`, `besondereErfahrung`, `geeignet` (`Mopedpruefung11.lean:99-109`), `besondersAusgebildet` (`ErsteHilfe6.lean:133`).
- Identität als Modell: `spalte10` (`Codes2.lean:326`), `einzelkursMoeglich` (`Verkehrscoaching14.lean:68`).

## K3 – fehlende Prüfung

- **Judikatur zu Code 104 fehlt:** LVwG Vorarlberg 13. 3. 2017, LVwG-1-290/2016-R9 (ECLI:AT:LVWGVO:2017:LVwG.1.290.2016.R9): Bestrafung nach § 8 Abs 4 und § 37 Abs 1 FSG, weil die Auflage zu Code 104 nicht erfüllt wurde (Strafe von 300 auf 200 Euro herabgesetzt; Volltext gelesen). Das ist die direkte Antwort auf „Verstoß gegen einen Code“. In `Codes2.lean` unter Rechtsprechung nachtragen. In derselben Trefferliste: LVwG Tirol LVwG-2015/37/3054-1, VwGH 2001/11/0311 und 2008/11/0046 (von mir nicht gelesen).
- **`@key` passt nicht zur Rechnung:**
  - `Codes2.lean:312-315` `codeBeiAM` trägt `p3/abs2/satz2` und `satz3`, rechnet nur Satz 1; `mitEinzutragen` (`:302`), das Satz 2 und 3 rechnet, hat keines.
  - `Codes2.lean:382-384` `altesMusterAusgebbar` trägt `p16/abs6/s1` („sind weiterhin gültig“), rechnet nur Abs 10 Satz 2.
  - `Mopedpruefung11.lean:113-115`: `p11/abs5/satz1` wird nicht gerechnet.
  - `Codes2.lean:152` `Code.bedeutung`: `@key` auf einer Texttabelle. Die Altersregeln der Codes 80 (unter 24) und 81 (unter 21) sind rechenbar und fehlen; die Beschränkungen 45, 47, 50 fehlen in `codeStehtEntgegen` (je Code rechnen oder begründen).
  - `MotorradAusbildung7.lean:81`, `:124`: die Erlaubnis „darf an einem Tag“ ist gekeyt, aber nicht gerechnet.
- **Wiedererteilung:** FSG § 41a Abs 3 Schlussteil Satz 1 (alte Rechte gehen bei Wiedererteilung verloren) kommt bei den Codes für alte Rechte (114, 115, `Codes2.lean:286-293`) nicht vor; wenigstens im Doc nennen. `code114Gilt` liefert nach dem 21. Geburtstag `nein`, obwohl B dann dreirädrige Fahrzeuge ohnehin umfasst; der Name „Gilt“ führt irre.
- **§ 11 Abs 1 Satz 1** („darf nur erteilt werden, wenn“) wird nicht gerechnet; prüfen, ob das gewollt ist.
- **§ 6 Abs 1a:** „alle wesentlichen Inhalte“ ist keine Eingabe von `elearningZulaessig` (`ErsteHilfe6.lean:82`), die Funktion sagt trotzdem `ja`.
- **Stichtage:** `codeFuerAuflage`, `untercodeNoetig`, `merkblattNoetig`, `mitEinzutragen`, `klasseZuCode`, `befristungJahre` antworten auch für frühere Fassungen ohne `offen`. Je Funktion belegen, dass der Satz seither gleich ist, oder Stichtag setzen.

## K4 – Text

1. `Fragen/FuehrerscheinCodes.lean:20` (Code 78): „Wann die Einschränkung wieder wegfallen kann, regelt die FSG-DV nicht.“ ist Meta-Text und lässt die Lücke offen. FSG-PV § 7 Abs 1 Satz 4: „Für den Wegfall dieser Einschränkung ist die Ablegung einer praktischen Fahrprüfung auf einem Kraftfahrzeug mit mechanisch schaltbarem Getriebe erforderlich.“ (A1/A2: Satz 5, Ausbildung). Das nennen (`FSGPV`, `einschraenkungEntfaellt`).
2. `Fragen/FuehrerscheinCodes.lean:35` und `:63`: „nach dem Modell“ streichen. In den Antworten „FSG-DV“ ausschreiben oder weglassen.
3. `Fragen/FuehrerscheinCodes.lean:28`: „gilt für jede Menge, die 0,5-Promille-Grenze hilft Ihnen dabei nicht“ ist Auslegung ohne genannte Schwelle; vorsichtiger: „Der Code erlaubt keinen Alkohol; die 0,5-Promille-Grenze reicht nicht.“
4. `frage_fsgdv_moped`: der Satz zu den 80 Prozent ist vom Theorem nicht gedeckt. `bestanden` an der Grenze mit aufnehmen.
5. `site/befunde.md:765-767`: als Frage mit „Ja / Nicht unbedingt / Nein“ geschrieben. Als kurze Aussagesätze, die nicht mit Ja oder Nein beginnen, etwa „Ein Nachweis über die Sanitätsausbildung ersetzt den Erste-Hilfe-Kurs, ohne Altersgrenze.“ Beim Coaching statt „Mindestmaß“: „Mindestdauer“.
6. `site/betraege.md:135`: „(andere Gebühren sind damit nicht beantwortet)“ ist unverständlich. Für C/D sagt FSG § 17a Abs 2 Satz 3: Schriften für das Gutachten und der neue Führerschein sind „von Stempelgebühren und Verwaltungsabgaben befreit“.
7. `site/fristen.md:43`: § 7 nennt keinen Bezugstag der 18 Monate (so auch das Modul); die Zeile sagt nur „anrechnen lassen“. Etwa „spätestens beim Antrag rechnen, besser früher handeln“ oder den offenen Bezugstag nennen.
8. `Codes2.lean:31` (VwGH 2011/11/0084): „sieht § 2 Abs 1 FSG-DV keine Eintragung vor“ lässt „nicht (explizit)“ und den Vorbehalt weg (einzutragen wäre der Berufstitel, wenn eine andere Norm dazu verpflichtet). Ergänzen.
9. `Auslandsklassen8.lean` (VwGH Ra 2015/11/0019, L02): inhaltlich richtig, aber eine allgemeine Aussage, nicht der tragende Grund (es ging um Theorieprüfung und Feststellungsbescheid). Als solche kennzeichnen.
10. `Mopedpruefung11.lean:75-78` `pruefungOrdentlich`: „in Abs 4 genannte Person“; der Text verweist auf „Abs. 4 zweiter Satz“. Wörtlich wiedergeben und als unklar kennzeichnen.

## Wortvergleich (eigene Tabelle)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| Code.nummer / bedeutung | § 2 Abs 3, 4 | stichprobenweise gleich; siehe K2-1, K2-2 |
| codeFuerAuflage | § 2 Abs 5 | keine Abweichung gefunden; ohne Stichtag |
| untercodeNoetig | § 2 Abs 3 Schlussteil | keine Abweichung gefunden |
| merkblattNoetig | § 2 Abs 6 | keine Abweichung gefunden |
| lichtbildMasse | § 2 Abs 1 Z 1 lit h | stimmt |
| codeStehtEntgegen | § 2 Abs 3 | Abweichung: K1-1, K1-2, K2-4 |
| code114Gilt / code115Deckt / code116Deckt | § 2 Abs 4 Z 114–116 | Grenzwerte stimmen; Wiedererteilung siehe K3 |
| mitEinzutragen | § 3 Abs 2 Satz 2, 3 | stimmt; `@key` fehlt |
| codeBeiAM | § 3 Abs 2 Satz 1 | stimmt |
| spalte10 / code70Staat | § 3 Abs 1 | stimmt (spalte10 ist Identität) |
| spalte10VorMindestalter / spalte11 | § 3 Abs 3 Satz 1, 2 | K2-5 / stimmt |
| code111Einzutragen | § 3 Abs 5 | stimmt |
| kostenbeitragCent | § 4 | 16 € geltend, früher 12,40 € bei C/D: stimmt |
| anlageFuerAntrag | § 5 Satz 1 | stimmt |
| altesMusterAusgebbar | § 16 Abs 10 Satz 2 | stimmt; `@key` K3 |
| unterweisungNoetig | § 6 Abs 1 | stimmt |
| umfangGenuegt / elearningZulaessig | § 6 Abs 1, 1a | Zahlen stimmen; Inhalte K3 |
| befugnisVermutet / bescheinigungAnzuerkennen / befugnisnachweisVollstaendig | § 6 Abs 2 | stimmt |
| bescheinigungAuszustellen | § 6 Abs 3, 4 | K2-6 |
| darfUnterweisen | § 6 Abs 5 Satz 1, 3 | stimmt |
| ersetztBescheinigung / alteZ7Anzuerkennen | § 6 Abs 6, § 16 Abs 15 | stimmt |
| umfang6aGenuegt / aufteilung6a / durchfuehrung6a / stelle6a / eignungsbestaetigung | § 6a Abs 1–3 | stimmt; „ein Tag“ siehe K3 |
| klein / ausbildung111Genuegt | § 7 Abs 1 Satz 1, 2 | stimmt („und“); Abs 2 fehlt, K2-6 |
| anrechenbar | § 7 Abs 1 Satz 3 | 18 Monate stimmt; K2-6 |
| uebungZulaessig | § 7 Abs 1 Satz 4, 5 | stimmt |
| klasseZuCode | § 8 Abs 1 Satz 3 | stimmt (72→A1, 74→C1, 75→D1, 76→C1E, 77→D1E) |
| umfangNichtRl | § 8 Abs 1 Satz 1, 2 | K2-6 |
| neuerFuehrerscheinMoeglich / befristungJahre / abzuliefern | § 8 Abs 4 | stimmt |
| gleichwertig | § 9 Abs 1 | Länderlisten (14 und 11 Staaten) stimmen mit dem geltenden Text |
| dokumentNachUmschreibung | § 9 Abs 2 | Typ K2-6 |
| bestanden / wiederholungErlaubt / aufsichtsverbotJahre | § 11 Abs 2 | Zahlen stimmen; K2-6 |
| pruefungOrdentlich / darfTheorie / darfAufsicht | § 11 Abs 2, 4 | K4-10, Typen K2-6 |
| aufzubewahrenBis / verkehrsschulung / platzausbildung / fahrzeugPassend | § 11 Abs 5, 6 | K2-6, K3 |
| Verkehrscoaching: Gruppen- und Einzelkurs, Durchführung, Pflichten, Bestätigung, Gebühr, Dolmetsch | §§ 14, 15 | Zahlen stimmen (33/66 €, früher 25/50 €); Bestätigung mit allen drei Voraussetzungen |

## Antworten auf die Einzelfragen (soweit nicht oben)

0. `stand/FSG-DV-10012724.json`: gegenüber main keine Dokumentnummer verloren (7 → 27), alle Nummern aus den Dateiköpfen enthalten; Hash-Prüfung 20 Normen, 0 geändert. Von den Fehlermustern des FSG-PV-Reviews keine Kann-Regel als Folge gefunden; die übrigen Treffer stehen oben (K2-6, K3 Stichtage). Zweites Modell neben `FSG/*`: ein Widerspruch gefunden (K1-1); Code 111 und die Länderlisten rufen die vorhandenen Funktionen auf.
1. Siehe K1, K2, K3. § 4 (16 €) gilt aktuell. Fahren trotz Code: K3, Vorarlberg.
2. 80 %, zwei Wochen: 1. März → 15. März nachgerechnet; ob der 14. Tag zählt, ist als Wortlautfrage genannt. Alter 15 und Zustimmung stehen in FSG § 18, nicht in § 11 FSG-DV; keine Dublette gesehen.
3. Zwei Jahre ab 60: § 8 Abs 4 betrifft nur die Neuausstellung für Führerscheine von vor dem FSG („Für diese Neuausstellung“); FSG § 17a Abs 2 nennt heute keine Altersgrenze. Das Modul sagt das richtig; das Weglassen auf der Altersgrenzen-Seite ist begründet. Die Länderlisten sind aktuell; eine eigene Übersichtszeile halte ich nicht für nötig.
4. 4 × 33 = 2 × 66 = 132 € stimmt; die Antwort bejaht die Frage. §§ 14, 15 nennen keine Frist der Behörde (nur die zweimal jährliche Meldung der Stelle).
5. Die zwei Wochen Wartefrist nicht auf die Fristen-Seite zu nehmen ist vertretbar (Sperrzeit, keine Frist zum Handeln). Altersgrenzen: nichts Wesentliches fehlt; die Codes 80/81 wären eine Ergänzung, sobald sie gerechnet sind.
6. Acht Fragen: Anrede „Sie“, Land genannt, klare Antwort am Anfang; keine Dublette mit den bestehenden Führerschein-Fragen gefunden. Mängel: K4-1 bis K4-4. Code 111 mit 59/60 Monaten und Probezeit ist belegt.
7. `stellen.py --streng`: 0 Fehler, keine Warnung zu diesem Paket; `hinweise.py` 0 Fehler; `zitate.py` OK (offline, die drei Dateien ohne Cache online); `zitate_gate.py` keine neuen Fehlzitate; `kernlogik.py` 0 harte Verstöße; `check_sources.sh --ohne-tests` Exit 0; keine doppelten Sätze. Keine lokalen Pfade im Autorenbericht gesehen. `CORRECTIONS.md` unverändert, passend (keine veröffentlichten Ergebnisse geändert).
8. Siehe K2-1.
9. Im Wortlaut bestätigt: LVwG Stmk 20.33-158/2025, LVwG Wien VGW-131/036/9981/2018, LVwG Kärnten KLVwG-2435-2436/14/2015. Abweichungen: K2-3, K4-8, K4-9.

## Nicht geprüft

- Kein Build, keine Theoreme ausgeführt, keine Mutation, kein Gate; die Tests in `verify/test_uebersicht_*.py` nicht ausgeführt.
- Die Anlagen und die `@nicht-modelliert`-Zeilen nicht alle einzeln; §§ 14, 15 gegen den Text nur in Kernzahlen und Bestätigung.
- Anhang I der Richtlinie nicht Code für Code, nur die strittigen Codes.
- LVwG zu § 9 (68 Treffer laut Modul) nicht gelesen. „Nichts gefunden“-Vermerke nur bei § 2 (7/9 Treffer) und § 11 (1 Treffer) nachgestellt.
- Meine zwei zusätzlichen LVwG-Volltextsuchen (Code 111, Code 78) lieferten keine auswertbare Trefferliste; von den Treffern zu Code 68 keinen gelesen.

## Erledigung

Alle Befunde am Normtext nachgeprüft (RIS und EUR-Lex, 8 Sekunden Abstand). Jeder trägt, außer K4-10 in einem Punkt.

**K1**

* K1-1: Code 96 ist keine Beschränkung mehr, sondern `code96Deckt`. `fsgdv_code96_wie_fsg` vergleicht für jede Anhängermasse und Kombination mit `FSG.Anhaenger2.mitKlasseB` (sieben Einheiten, ohne abweichende Genehmigung). Beispiel: Auto ohne Anhänger oder 750 kg und 4 000 kg Kombination war `ja` (nicht gedeckt), jetzt sperrt nichts.
* K1-2: 79.05 und 79.06 sind Berechtigungen (`code7905Deckt`, `code7906Deckt`), keine Sperren. § 41a Abs 3 Z 3 FSG nennt das Ziehen über 3 500 kg mit BE als gewahrtes Recht, Art 13 Abs 2 der Richtlinie 2006/126/EG verbietet eine Einschränkung alter Fahrerlaubnisse; die Gegenlesart (Wortlaut der Z 79) steht im Dateikopf. Beispiel: BE mit 79.06 und 3 000 kg Anhänger war `ja`, jetzt nicht gesperrt.

**K2**

* K2-1: Aussage zur Richtlinie bei Code 73 gestrichen, auch im Paketbericht.
* K2-2: Nur 112, 113 und 120 als aufgehoben genannt; 104 gilt.
* K2-3: VwGH 2001/11/0026 neu gefasst (nur statt der allgemeinen Voraussetzungen; § 23 Abs 3 FSG gilt zusätzlich; frühere Fassung). Beispiel: Ein Antragsteller unter dem Mindestalter erhält nach § 23 Abs 3 keine Umschreibung, auch wenn er verkehrszuverlässig und geeignet ist.
* K2-4: `Fahrt.klasse` und `eintrag` als Eingaben. Beispiel `fsgdv_code_klasse`: B und AM mit 79.01, die Autofahrt ist nicht gesperrt.
* K2-5: Prüfungstag als Eingabe; ist das Alter erreicht, `none`. Beispiel: Geburt 1980, Klasse C, war 2001, jetzt `none`.
* K2-6: `anrechenbar` und `bestanden` geben bei unmöglichen Eingaben `none` (30 von 20 richtig); Aufbewahrung mit beiden möglichen Anfangstagen und `offen` dazwischen; `bescheinigungAuszustellen` mit dem Umfang als Eingabe und klargestelltem Doc; `ausbildung111Genuegt` nennt im Doc, was es nicht prüft; § 8 Abs 1 Satz 2 eigene Funktion `code73BeiB1` mit `offen` für Führerscheine nach der Richtlinie; Wertungen (`beruecksichtigungswuerdig`, `besondersUnterwiesen`, `besondereErfahrung`, `geeignet`, `besondersAusgebildet`) als `Wertung`; `spalte10` entscheidet nun zwischen Wiedererteilung und Duplikat, `einzelkursMoeglich` ist in `einzelkursOrdentlich` aufgegangen.

**K3**

* K3-1: LVwG Vorarlberg LVwG-1-290/2016-R9 gelesen und zitiert. VwGH 2001/11/0311 und 2008/11/0046 sowie LVwG Tirol LVwG-2015/37/3054-1 nicht gelesen (laut Normenangabe nicht zu einem Verstoß gegen einen Code).
* K3-2: `@key` für § 3 Abs 2 Satz 2 und 3 nun bei `mitEinzutragen`; § 16 Abs 6 und § 11 Abs 5 Satz 1 sowie die Erlaubnissätze zum ‚einen Tag‘ als `@nicht-modelliert`; `Code.bedeutung` ohne `@key`; Codes 45, 47, 50, 80, 81 gerechnet (80 und 81 mit `offen` für andere Fahrzeuge, weil der Text nicht sagt, was beschränkt ist), übrige Codes begründet nicht modelliert.
* K3-3: Wiedererteilung im Doc und als Eingabe bei 114, 115, 79.05, 79.06; `code114Gilt` heißt `code114Deckt`.
* K3-4: `klasseAmNichtErteilbar`. K3-5: `alleWesentlichenInhalte` als Wertung.
* K3-6: Stichtage: `codeFuerAuflage`, `untercodeNoetig`, `merkblattNoetig`, `codeBeiAM` ab 1. 8. 2024; `mitEinzutragen` ab 1. 1. 2014 (Sätze 2 und 3 lauten in der dort gelesenen Fassung gleich, Satz 1 nicht); `klasseZuCode` und `befristungJahre` ab 19. 1. 2013.

**K4**

1. Antwort zu Code 78 nennt die Prüfung mit Schaltgetriebe, bei A2 und A die Ausbildung; für B genügt Ausbildung nicht (FSG-PV § 7 Abs 1).
2. „nach dem Modell“ und Paragrafen aus allen Antworten entfernt.
3. Antwort zu Code 68 wie vorgeschlagen.
4. `bestanden` an der Grenze im Satz zur Mopedfrage.
5. Die drei Einträge der Befunde-Seite sind Aussagesätze, „Mindestdauer“.
6. Klammer ersetzt: Befreiung von Stempelgebühren und Verwaltungsabgaben bei Lkw und Bus mit Verweis auf § 17a FSG; Kostenersatz bleibt.
7. Fristenzeile nennt den offenen Bezugstag; mit Antrag innerhalb der 18 Monate ist man in jeder Lesart rechtzeitig.
8. VwGH 2011/11/0084 wörtlich mit „nicht (explizit)“ und Vorbehalt.
9. Ra 2015/11/0019 als allgemeine Aussage gekennzeichnet (Entscheidungstext gelesen).
10. Abweichend: Der Verweis „Abs. 4 zweiter Satz“ ist nicht unklar. Der zweite Satz des Abs 4 ist der Satz nach den Ziffern (Aufsicht durch geeignetes Personal der prüfenden Stelle). Beide Sätze stehen nun wörtlich im Dateikopf.

**Zusatzfragen:** nichts weiter zu ändern.

**Geänderte Signaturen:** `codeStehtEntgegen` (Eintragsklasse), `Fahrt` (Klasse, Kraftrad, Seitenwagen, Räder, Balancieren, Fahrgestellnummer; ohne Leistungsgewicht und Kombinationsmasse), `codeFuerAuflage`, `untercodeNoetig`, `merkblattNoetig` (Datum, Wertung), `mitEinzutragen`, `codeBeiAM`, `klasseZuCode` (Datum), `spalte10`, `spalte10VorMindestalter` (Prüfungstag), `code114Deckt`, `code115Deckt` (Wiedererteilung), `elearningZulaessig`, `bescheinigungAuszustellen`, `darfUnterweisen`, `anrechenbar`, `bestanden`, `pruefungOrdentlich`, `darfTheorie`, `darfAufsicht`, `aufbewahrungNoetig` (statt `aufzubewahrenBis`), `umfangNichtRl`, `code73BeiB1`, `dokumentNachUmschreibung`, `einzelkursOrdentlich`.

**Mutation** (`-j 1`, nur geänderte Definitionen; Kopien gelöscht): `Codes2` erster Lauf 164 gültig, 156 getötet; nach zusätzlichen Grenzfällen bleiben zwei gleichwertige Überlebende (Grenze 0 statt 1 und 72 statt 73 in `codeFuerAuflage`, keine solchen Codes). `ErsteHilfe6` 38 von 38, `MotorradAusbildung7` 15 von 15, `Auslandsklassen8` 49 von 49, `Mopedpruefung11` 38 von 40 (zwei gleichwertig: ‚kleiner oder gleich‘ statt ‚kleiner‘ bei gleichen Tagen), `Verkehrscoaching14` 9 von 10 (gleichwertig: 1 statt 2 Einheiten bei gleichen Hälften).

**Offen:** drei nicht gelesene Entscheidungen (K3-1); ob die Codes 79.05 und 79.06 sperren (Lesart im Dateikopf); Gate, Vollbau und API-Link-Check nicht ausgeführt.
