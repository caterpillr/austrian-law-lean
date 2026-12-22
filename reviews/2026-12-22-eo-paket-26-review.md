# Review EO Paket 26 (`09a4e4de..70aa2ba6`, Branch `eo-paket-26`), 22. 12. 2026

Nur gelesen und mit den Python-Werkzeugen geprüft; nichts gebaut, keine Mutation (VM-Last). Werte einzelner Funktionen von Hand am Code nachgerechnet.
Pfade relativ zu `AustrianLawLean/EO/`.

## Befunde

1. **Klasse 1. Art. XXXI Satz 1 und Art. XXXIV Abs 15 Satz 1: Umkehrschluss ohne ‚nur‘.** `Uebergang1991.lean:356` (`vorab`), `:366`, `Uebergang2000.lean:361`, `:366`. Bis zum Kundmachungstag liefern `massnahme31`, `verordnung31` und `verordnung34` `ausgeschlossen`, obwohl der Text nur erlaubt (‚dürfen bereits von … an‘, ‚können bereits ab …‘); bei `massnahme31` wird so auch jede organisatorische oder personelle Maßnahme vor dem 13. 12. 2003 verboten. Richtig wäre ‚nicht geregelt‘ (so `StPO/UebergangArtikel.lean:305` und `moeglichAb34` im selben Modul); `ausgeschlossen` bleibt nur für das Wirksamwerden vor dem Stichtag (‚frühestens‘). Die Sätze `grenzen34` und `vorab31_grenzen` sind mitzuändern.
2. **Klasse 2 (mit falschem Ergebnis). Art. XXXIV Abs 4 Satz 1 (`art34/abs4/satz1`): Weitergeltung für §§ 54 Abs 1, 372 Abs 2 und 389 fehlt.** `Uebergang1991.lean:151`, `:324`. Der Satz hält die aufgehobenen oder geänderten Bestimmungen (§§ 10a, 54 Abs 1, 372 Abs 2, 389) für Anträge vor dem 1. 1. 1996 aufrecht; gerechnet ist nur der Titel nach § 10a (`altTitel34`), und `anwendbar1991 .nov1991abs2` sagt bei einem Exekutionsantrag von 1993 ohne Vorbehalt `ja`. Richtig wäre eine eigene Regel (Exekutionsantrag, Stichtag 31. 12. 1995) und bei `nov1991abs2` die Ausnahme.
3. **Klasse 2. Art. XXXIV Abs 6 (`art34/abs6`): Bedingung ‚zusammen mit einem Antrag nach Abs. 2‘ fehlt.** `Uebergang1991.lean:342`, `:350`. Anträge nach §§ 292, 292a, 292b und 292k sind nur zusammen mit einem Antrag nach Abs 2 eröffnet; der Konstruktor `antrag291c` nennt das im Kommentar, `moeglichAb34` hat dafür weder Eingabe noch eigenen Fall und antwortet für §§ 292 ff wie für § 291c. Richtig wäre ein eigener Konstruktor mit dieser Tatsache (oder eine begründete Lücke).
4. **Klasse 1 (klein). Art. XXXIV Abs 7 (`art34/abs7`): falsches Anknüpfungsereignis.** `Uebergang1991.lean:211`, `Uebergang484.lean:216`. Der Text knüpft an Erklärungen an, die nach dem 29. 2. 1992 ‚abgegeben‘ worden sind; das Modell nimmt `drittschuldnererklaerung` = ‚langt ein‘, sodass eine am 28. 2. abgegebene und am 2. 3. eingelangte Erklärung unter das neue Recht fällt. Richtig wäre ein Ereignis ‚abgegeben‘.
5. **Klasse 2 (Ermessen). § 74 Abs 4, Art. VIII Abs 3 (`art8/abs3/satz1`): `offen` ist schwächer als der Text trägt.** `Uebergang1991.lean:388`. Ein Beschluss vor dem 1. 10. 1995 kann nur aus einem alten Verfahren stammen; Abs 3 löst also für § 74 Abs 4 gerade dort die Anknüpfung des Abs 2 an den Exekutionsantrag, und dass ein **späterer** Beschluss im selben Verfahren wieder dem alten Recht folgt, ergibt keinen Sinn (Größenschluss, ‚auch‘). Wie bei § 490 in Paket 25 setzt sich die speziellere Regel durch: richtig wäre `ja`, als Lesart gekennzeichnet. Wer beim strengen Wortlaut bleibt, kann `offen` mit der schon vorhandenen Begründung halten.
6. **Klasse 4. Art. III zu § 293 (`art3@NOR12160153/t1`).** `Uebergang1991.lean:291`. Der Text verweist auf § 293 ‚in der Fassung des Artikels I, Z 4, dieses Gesetzes‘ (1922), gerechnet wird das heutige `wirkung293` samt Abs 4; dass das dieselbe Fassung ist, steht nirgends. Richtig wäre eine Annahme im Kopf (ältere Fassung nicht gelesen).
7. **Klasse 4. Art. 18 § 4 betrifft keine Bestimmung der EO.** `Uebergang2000.lean:190`. Ehepakte sind nicht Gegenstand der EO (das RIS führt nur den ganzen Artikel dort, ‚Zu den §§ 382a und 414‘), die Liste `Regel2000` verspricht aber ‚je mit den Bestimmungen der EO, für die sie gelten‘. Richtig wäre ein Hinweis, dass die Regel keine EO-Bestimmung betrifft.
8. **Klasse 4. Abgelöste Fassungen sind in beiden neuen Modulen nicht als Annahme genannt**; `inKraft71`, `inKraft82` (‚Gilt … an diesem Tag?‘) sagen für jeden späteren Tag `true`. `Uebergang2000.lean:345`, `:349`. Richtig wäre die Annahme ‚`ja`/`true` heißt: Beginn eingetreten; spätere Änderungen oder Aufhebungen sind nicht geprüft‘.
9. **Klasse 4. § 45 Abs 3.** `Uebergang1991.lean:179`. Der Kommentar zu `nov1995abs2` nennt § 45 ohne Vorbehalt, für Abs 3 gilt aber Art. VIII Abs 7 (`nov1995abs7`, Anknüpfung am Antrag). Richtig wäre ‚§ 45 ohne Abs 3‘.
10. **Klasse 4. Art. X § 3.** `Uebergang1991.lean:378`. `beginn10p3` rechnet auch für Forderungen, die erst 1995 oder später überwiesen oder fällig werden (Regel ‚das spätere der beiden‘ aus § 308a, heutige Lesart); Art. X § 3 sagt dazu nichts, und dass § 308a in der Fassung 1994 gleich zählte, steht nicht als Annahme da.
11. **Klasse 4. RIS-Anmerkung zu Art. III 2000 nicht erwähnt.** `Uebergang2000.lean:88`. Das Dokument `NOR40009628` sagt selbst ‚Zu Abs. 9: Die Verordnung tritt mit 1.2.2002 in Kraft‘ und ‚Zu Abs. 12: § 292l wurde durch BGBl. I Nr. 59/2000 nicht geändert‘; der Kopf sagt, der Tag sei ‚nicht nachgeschlagen‘. Nach meiner Erinnerung (nicht nachgeprüft) trat die VO (EG) Nr. 44/2001 am 1. 3. 2002 in Kraft: beides nennen, den Tag Eingabe lassen; Kandidat für die Liste der RIS-Fehler.
12. **Klasse 4. CORRECTIONS.md, Zeile zu § 1 Z 8.** ‚Jedes rechtskräftige Erkenntnis eines Strafgerichts war ein Titel‘ stimmt nicht: vorher war es jedes Erkenntnis mit einem der in Z 8 genannten Aussprüche, gleich wann ergangen. Die anderen zwei Zeilen sind verständlich und richtig.
13. **Klasse 4. Befunde in `Exekutionstitel1`.** `Exekutionstitel1.lean:114`. Der neue Punkt steht vor dem Einleitungssatz ‚Das Modul … bildet §§ 1 und 2 EO … ab‘; er gehört in die Liste danach.
14. **Klasse 4. Annahme zu fehlenden Ereignissen.** `Uebergang1991.lean:94`. ‚Fehlt das Ereignis … `offen`‘ gilt nur, wenn **alle** fehlen: `anwendbar1991 .nov1991abs2 [(.faelligkeit, 1. 1. 1992)]` ist `nein`, obwohl der Exekutionsantrag unbekannt ist (`gilt484`, so wie in Paket 25). Richtig wäre: ‚nicht genannte Ereignisse gelten als nicht nach dem Stichtag eingetreten‘.

## Werkzeuge

* **stellen** `Uebergang1991`, `Uebergang2000`, `Uebergang484` `--streng`: 124/124 Absätze, 164/164 Sätze, 0 Fehler, 0 Warnungen. `Einstellung39` 10/10, 29/29; `Exekutionstitel1` 21/21, 22/22; `Zahlungsvereinbarung45a` 5/5, 12/12; je 0/0. `@nicht-modelliert`: alle Begründungen tragen (Anmerkungen ohne Normtext, Verweisungsklauseln art34/abs13 und 14, Notifikation, DSG-Hinweis, Sprachregel); keine Rechenregel darunter.
* **hinweise** (sechs Module): 0 Fehler, 0 Hinweise.
* **mutiere**: nicht gelaufen (Vorgabe), kein MUTBERICHT; Angaben aus den Modulköpfen: `Uebergang1991` 216/204/202/2/12 (beide Überlebende behandelt), `Uebergang2000` 181/175/175/0/6, Nachträge 10 Überlebende, als symmetrisch begründet. Nicht nachgeprüft.

## Zusatzfragen

### 1. Regeln, Stichtage, Richtung

‚alt/neu‘ = Modell am letzten alten und ersten neuen Tag (auch in `grenztage1991`/`grenztage2000` bzw. `inkraft*_grenztage`).

| Bestimmung | Text | Modellwert alt / neu | Urteil |
|---|---|---|---|
| Art. III (1922, § 293) | ohne Stichtag | `wirkungArt3` | richtig (Befund 6) |
| Art. 17 § 2 Abs 5 | am 1. 5. 1983 noch wirksam: nicht anzuwenden | `nein` | richtig |
| Art. XXXIV Abs 1 S 1 | mit 1. 3. 1992 | 29. 2. / 1. 3. 1992 | richtig |
| Abs 1 S 2 / Abs 2 S 1 | Antrag nach 29. 2. 1992 / fällig am 1. 3. oder später | 29. 2. / 1. 3. (beide Ereignisse) | richtig (Ausnahme Befund 2) |
| Abs 2 S 2 | auf Antrag ändern | `aenderung34` | richtig |
| Abs 4 S 1, 2 | Antrag vor 1. 1. 1996; Verfahren am 1. 1. 1996 anhängig, bis Rechtskraft | 31. 12. besteht / 1. 1. ausgeschlossen; Tag der Rechtskraft `offen` | für § 10a richtig; Befund 2 |
| Abs 4 S 2 Hs 2, Abs 6 | ab / nach dem Inkrafttreten | 29. 2. / 1. 3. | richtig (Befund 3) |
| Abs 5 | Schluss nach 29. 2. 1992 | 29. 2. / 1. 3. | richtig |
| Abs 7 | abgegeben nach 29. 2. 1992 | 29. 2. / 1. 3., aber ‚langt ein‘ | Tag richtig, Ereignis falsch (4) |
| Abs 8, 9, 10 | fällig / Beschlussdatum / Vollzug nach 29. 2. 1992 | 29. 2. / 1. 3. | richtig |
| Abs 15 | ab Tag nach Kundmachung; wirksam frühestens mit Gesetz | 6. 12. / 7. 12. 1991 | davor falsch (1) |
| Abs 16 | mit Ablauf des 31. 12. 1993 außer Kraft | 31. 12. `true` / 1. 1. 1994 `false` | richtig |
| Art. IV Abs 1 | mit 1. 7. 1992 | 30. 6. / 1. 7. | richtig |
| Abs 2 lit a | ab 1. 7. 1992 angeordnet | 30. 6. / 1. 7. | richtig |
| lit b | Inventar nach 30. 6. 1992 | 30. 6. / 1. 7. | richtig |
| lit c | am 1. 7. 1992 anhängig; Z 2, 4, 5: Schätzung nach 30. 6. | `exekution4`; 30. 6. / 1. 7. | richtig |
| Art. X § 2 Z 1 | Klage nach 31. 12. 1994 | 31. 12. / 1. 1. 1995 | richtig |
| Z 18 | Bescheide vor 1. 1. 1995 auch | `ja` | richtig |
| Z 19 | Unterbrechungsgrund nach 30. 9. 1994 | 30. 9. / 1. 10. | richtig |
| § 3 | für vor 1. 1. 1995 gepfändet, überwiesen, fällig: ab 1. 1. 1995 | `beginn10p3` | richtig (10) |
| Art. VIII Abs 1 | mit 1. 10. 1995; Antrag nach 30. 9. 1995 | 30. 9. / 1. 10. | richtig |
| Abs 2 | Exekutionsantrag nach 30. 9. 1995 | 30. 9. / 1. 10. | richtig |
| Abs 3 | auch Beschlüsse vor 1. 10. 1995 | 30. 9. `ja`; 1. 10. altes Verfahren `offen` | alt richtig; neu Befund 5 |
| Abs 5, 6 | mit 1. 7. 1996; Antrag bzw. Auftrag nach 30. 6. 1996 | 30. 6. / 1. 7. | richtig |
| Abs 7 | Antrag nach 30. 9. 1995 | 30. 9. / 1. 10. | richtig |
| Art. XXXII Z 8, 14, 17 | Klage / Entscheidung 2. Instanz / Leistung nach 31. 12. 1997 | 31. 12. / 1. 1. 1998 | richtig |
| Art. VII Z 1 | mit 1. 1. 2000 | 31. 12. / 1. 1. | richtig |
| Z 3 | am 1. 1. 2000 nicht rechtskräftig beendet: bisherige | `nein` | richtig |
| Z 4, 5 | Verhandlung am 1. 1. 2000 noch nicht geschlossen | Schluss 31. 12. `nein` / 1. 1. `ja` | richtig |
| Z 6 S 1, S 2 | anhängig, noch nicht entschieden; Abs 3 nicht auf früher eingeleitete | 31. 12. / 1. 1. | richtig |
| Art. III 2000 Abs 1 | mit 1. 10. 2000; Antrag nach 30. 9. 2000; Beitritt: führender | 30. 9. / 1. 10. | richtig |
| Abs 2, 8, 10, 13, 14, 16 S 1, 17 | jeweils nach dem 30. 9. 2000 | 30. 9. / 1. 10. | richtig |
| Abs 3, 4 | mit 1. 1. 2002 | 31. 12. / 1. 1. (§ 71: Frage 4) | richtig |
| Abs 5 | Edikt nach altem § 71: alt | `nein` | richtig |
| Abs 6 | bis 31. 12. 2001 | 31. 12. Übergangsweg / 1. 1. neu | richtig |
| Abs 7 | mit 1. 9. 2001 | 31. 8. / 1. 9. | richtig |
| Abs 9 | mit der VO (EG) | Tag als Eingabe | richtig (11) |
| Abs 11 | Antrag oder neuer Vollzug nach 30. 9. 2000; nicht bei Pfandrecht | 30. 9. / 1. 10. | richtig |
| Abs 12 | auch am 1. 10. 2000 anhängige | Ende 30. 9. `nein`, 1. 10. `offen` | richtig |
| Abs 15 | Antrag nach 31. 12. 2000 | 31. 12. / 1. 1. 2001 | richtig |
| Abs 16 S 2 | dem Bund | `geldstrafe3` | richtig |
| Art. 96 Z 1 | mit 1. 1. 2002 | 31. 12. / 1. 1. | richtig |
| Z 5, 13–17 | Entscheidung 1. Instanz / Klage / Beteiligung / Vollzug / fällig nach 31. 12. 2001 | 31. 12. / 1. 1. 2002 | richtig |
| Z 18 | erst mit 1. 1. 2003; Kuratoren generell | 31. 12. 2002 / 1. 1. 2003 | richtig |
| Art. XXXI | ab Tag nach Kundmachung; wirksam frühestens 1. 1. 2005 | 12. / 13. 12. 2003 | davor falsch (1) |
| Art. XXXII § 5 | Antrag bzw. Entscheidung nach 31. 12. 2004 | 31. 12. / 1. 1. 2005 | richtig |
| Art. 10 § 2 Abs 1 | auch früher anhängige | Ende 31. 12. 2004 `nein`, 1. 1. `offen` | richtig |
| Art. 16 Abs 1, 5, 8, 9 | mit 1. 7. 2009; Klage / Entscheidung / Vollzug nach 30. 6. | 30. 6. / 1. 7. | richtig |
| Art. 18 § 4 | vor dem Inkrafttreten geschlossen: alt | 31. 12. 2009 / 1. 1. 2010 | richtig (7) |

### 2. Vollständigkeit
Alle 19 Dokumente sind zugeordnet, jeder Satz mit Stelle oder Begründung. Lücken in der Sache: Befunde 2 und 3. Art. 12 und Art. 115 sind zu Recht ohne Rechenregel; Art. 18 § 4: Befund 7.

### 3. § 74 Abs 4
Der Widerspruch ist nach meiner Einschätzung keiner: Befund 5.

### 4. §§ 71 und 272 Abs 5
Trägt. Art. 96 Z 18 nennt die EO-Novelle 2000 samt BGBl. ausdrücklich und verschiebt mit ‚erst mit‘; das ist eine ausdrückliche Änderung, nicht bloß eine Lesart. Im Kopf unter ‚Spannungen und Lesarten‘ offengelegt. § 71 für Liegenschaften bleibt 1. 1. 2002, Kuratoren 2003: richtig.

### 5. Art. 10 § 2 und Art. 18 § 4
Als Annahme gekennzeichnet (Kopf, beim Konstruktor `famrecht2009`). Die RIS-Seiten im Zwischenspeicher nennen 01.01.2005 und 01.01.2010: stimmt. In `stand/EO-10001700.json` stehen nur Hash und Stand, nicht der Inkrafttretenstag; nachvollziehbar ist er also nur über das RIS-Dokument.

### 6. ‚Beginn‘ gegen ‚gilt noch‘
Nicht als Annahme genannt (Befund 8). `nein` vor dem Stichtag folgt bei allen Übergangsregeln demselben Muster wie `Uebergang484`, `497`, `502` (`gilt484`, `anhaengig502`) und ist vom Zweck der Regeln gedeckt; Ausnahme ist der Umkehrschluss in Befund 1, Einschränkung Befund 14.

### 7. Nachträge
* **§ 1 Z 8:** Ereignis ‚gerichtliche Entscheidung betreffend die vermögensrechtliche Anordnung‘, ‚nach dem 30. 9. 2014‘: richtig, Grenztage richtig. Neu gegenüber `NOR40148270`: Verfall, erweiterter Verfall, Konfiskation, Einziehung, Einziehung oder Verwertung sichergestellter oder beschlagnahmter Werte (§ 115a StPO), Vollstreckung ausländischer vermögensrechtlicher Anordnungen. Keine davon nannte die alte Z 8 (nur Kosten, privatrechtliche Ansprüche, verfallene bestellte Sicherheit; diese bleiben Titel). ‚nicht geregelt‘ statt `ausgeschlossen` trägt.
* **§ 40 Abs 1:** alte Fassung ohne den Satz über die Behörde: richtig. `offen` bis 31. 7. 2017 ist vertretbar (die Behörde kann selbst betreibende Gläubigerin sein und ‚Stundung bewilligt‘ haben).
* **§ 45a Abs 2:** alte Fassung ohne Abs 2, ‚nach dem 31. Juli 2017‘: richtig in Satz 1 bis 3, Grenztage richtig.
* **Zusammenspiel:** je Norm eine Antwort und widerspruchsfrei: neu § 40 ‚nicht geregelt‘ und § 45a Aufschiebung `besteht`; alt § 40 `offen` und § 45a ‚nicht geregelt‘.
* **CORRECTIONS:** Befund 12.

### 8. Aufrufer
`grep` über das Repo (ohne `.lake`, `.ris-cache`, `reviews`, `stand`): alle Aufrufer von `strafgerichtserkenntnis`, `grund40`, `einstellung40`, `wirkung45a`, `aufschiebungDurchBehoerde45a`, `fortsetzungNach…`, `einstellungNach…` liegen in den sechs geänderten Modulen; keine Fragen, Fälle oder Prüfungen betroffen. `akt370` setzt fest `kostenOderPrivatrecht` (für das Ergebnis dort ohne Folge). Gebaut habe ich nicht; der Autor meldet `--wfail` OK.

### 9. Häufige Fehler
Umkehrschluss ohne ‚nur‘: Befund 1. Grenztag um einen Tag: keiner. Wertung als Bool: keine neue gefunden. Sätze ohne Rechtsgehalt: keine. Bericht gegen Code: der Paketbericht behauptet nicht mehr als gebaut; ‚19 Übergangsartikel‘ und die Theorem-Zahlen habe ich nicht nachgezählt.

## Satz für Satz

| Artikel | Ergebnis |
|---|---|
| Art. III (§ 293) | Befund 6 |
| Art. 17 § 2, Art. X § 2 | in Ordnung |
| Art. X § 3 | Befund 10 |
| Art. XXXIV | Befunde 1, 2, 3, 4, 14 |
| Art. IV, Art. XXXII, Art. VII | in Ordnung |
| Art. VIII | Befunde 5, 9 |
| Art. III 2000 | Befunde 8, 11 |
| Art. 96, Art. XXXII § 5, Art. 10 § 2 (2003), Art. 16 | in Ordnung |
| Art. XXXI | Befund 1 |
| Art. 18 § 1, Art. 12, Art. 115 | in Ordnung |
| Art. 18 § 4 | Befund 7 |
| § 1 Z 8, § 40 Abs 1 Satz 4, § 45a Abs 2 | in Ordnung (Befunde 12, 13 Prosa) |

## Eigene Mutanten

Keine (keine Build-Kopie, Vorgabe VM-Last).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein `lake build`, keine Mutation, `zitate.py`/`check_sources.sh` nicht erneut gelaufen.
* Rechtsprechungsabfragen (‚0 Treffer‘) und die Kundmachungstage 6. 12. 1991 und 12. 12. 2003 nicht nachgeprüft.
* Fassung von § 293 (1922) und § 308a (1994) nicht gelesen.
* Außerhalb des Pakets aufgefallen, nicht geprüft: `fortsetzungNachBehoerde45a` und `einstellungNachBehoerde45a` lesen den Tatbestand des Satz 1 (Behörde, Gebietskörperschaft) nicht.

## Behebung

Commits `7425e9f2` und `186e75e4`, vom Hauptagenten am Diff gelesen. Alle 14 Befunde tragen und sind behoben: Verordnungen und Maßnahmen vor dem Tag nach der Kundmachung ‚nicht geregelt‘ (1), eigene Regel `nov1991abs4` (2), eigener Fall `antrag292` (3), Ereignis `drittschuldnererklaerungAbgegeben` (4), § 74 Abs 4 `ja` als Lesart mit Gegenlesart im Kopf (5), Annahmen und Texte (6 bis 14). Dazu lesen `fortsetzungNachBehoerde45a` und `einstellungNachBehoerde45a` jetzt den Tatbestand des § 45a Abs 2 Satz 1.
