# Review NO Paket 1 (Stand no-1, 17d615bd3): Einführungsartikel I bis IX, §§ 1 bis 24 ohne §§ 6, 7, 9

Nur gelesen, nichts gebaut, keine Mutanten. Stand 24. Dezember 2026.

**Urteil: nach kleinem Fix.** Befunde 1 bis 3 ergeben falsche Ergebnisse und sind vor dem Merge zu beheben. Jeder ist lokal.

## Befunde

1. **Klasse 1, § 22 Abs 1 mit § 25 Z 2** (`p22/abs1`), NotarPartnerschaft.lean:50, :103, Tests :113 und :219. Ein Notar allein mit Kandidaten ergibt ‚offen‘. § 25 Z 2 (NOR40263737) regelt den Fall ausdrücklich: „Ist an der Partnerschaft nur ein Notar beteiligt, so muß zumindest ein der Partnerschaft angehörender Notariatskandidat zum Dauersubstituten des Notars bestellt sein.“ Richtig: möglich, mit dem Dauersubstituten als Voraussetzung (Eingabe). § 22 Abs 1 verweist selbst auf „§§ 24, 25“. Spannung, Lesart 11 im Paketbericht und Tests sind mitzuändern.
2. **Klasse 1, § 6a Abs 2 Z 7** (`p6a/abs2/z7`), Studium.lean:105 und :149. Verlangt werden nur ECTS in Z 1 bis 5. `grenzStudium` hat 0 ECTS Grundlagen des Rechts und ergibt `ja`; auch 0 in allen drei Teilen der Z 7 ginge durch. Z 7 steht in derselben Liste „folgende Wissensgebiete“ und hat anders als Z 6 kein „erforderlichenfalls“. Richtig: Grundlagen, wirtschaftswissenschaftliche und sonstige Gebiete verlangen (`nichtRechtlich` dafür teilen), oder die Frage offen führen.
3. **Klasse 1, § 19 Abs 1 lit e** (`p19/abs1/lite`), AmtsendeUndAbwesenheit.lean:148-151, Test :183. Für am 1. Jänner Geborene kommt an jedem Stichtag `offen`. Für Geburt 1. 1. 1956 endet das Amt je nach Lesart mit Ablauf des 31. 1. 2026 oder des 31. 1. 2027: davor steht in beiden ‚nicht erloschen‘ fest, danach in beiden ‚erloschen‘. Richtig: beide Enden gegen den Stichtag rechnen, `offen` nur dazwischen. Der Test schreibt das falsche Ergebnis für den 1. 2. 2027 fest.
4. **Klasse 2, § 19 Abs 1 lit b** (`p19/abs1/litb`), AmtsendeUndAbwesenheit.lean:55 und :144. Ein Amt nach § 7 Abs 1 Z 1 ergibt `nichtGeregelt`. Der Gesetzgeber hat das bewusst entschieden: BGBl. I Nr. 19/2020 Art. 2 Z 3 ersetzt „§ 7 Abs. 1“ durch „§ 7 Abs. 1 Z 2 und 3“. ErläutRV 19 BlgNR 27. GP zu Z 2, 3 und 31: „Kein Erlöschen des Amts hat dagegen die Übernahme eines der in § 7 Abs. 1 Z 1 NO angeführten Ämter zur Folge.“ Bestellt wird nach § 119 Abs 1 ein Notariatssubstitut. Richtig: `ausgeschlossen` (aus diesem Grund), Materialien zitieren. Kein Verweisfehler, keine Fehlerseite.
5. **Klasse 2, § 3b Satz 1 und § 5 Abs 4a** (`p3b/t1/satz1`, `p5/abs4a`), VollstreckbarerNotariatsakt.lean:253, Wirkungskreis.lean:357. Ohne Antrag, ohne Auslandsbedarf, ohne Berufung auf die Vollmacht oder vor anderen Stellen kommt `Wertung.offen`. Hier ist keine Wertung offen: die Vorschrift greift nicht. Richtig: eigener Ausgang (‚nicht geregelt‘) oder bei fehlendem Antrag `nein`. Die Tests (:260-261, :362-363) folgen.
6. **Klasse 2, § 13 Abs 2 Satz 2** (`p13/abs2/satz2`), SiegelUndSignatur.lean:90. Nur der erste Halbsatz ist gerechnet. Es fehlt: „welches auch einen Hinweis auf die Tätigkeit des Notars als Urkundsperson zu enthalten hat“.
7. **Klasse 2, `p17/abs1/satz1`, `p17/abs2/satz2`, `p13/abs1/satz1`**, Amtsantritt.lean:172-175, SiegelUndSignatur.lean:94. Die Schlüssel stehen an Funktionen, die die Regel nicht rechnen: ‚keine neue Angelobung‘ kommt nur im Doc-Text vor; die Bekanntmachung der Tage durch den OLG-Präsidenten fehlt in `schritte17`; `fehlendeSiegelelemente13` rechnet den Inhalt nach Abs 2, nicht die Vorlage zur Genehmigung vor der Angelobung. Richtig: ergänzen oder mit Grund als nicht modelliert führen.
8. **Klasse 2, § 1 Abs 2** (`p1/abs2`), Wirkungskreis.lean:109-131. Amtshandlungen als Gerichtskommissär fallen unter `sonstige` und ergeben `nichtGeregelt`, obwohl Abs 2 sie dem Notar zuweist. Richtig: eigener Konstruktor mit `besteht` (nach besonderen Vorschriften).
9. **Klasse 4, § 18 Abs 1** (`p18/abs1`), Amtsantritt.lean:56 und :191. Der Text sagt, am verschobenen Tag sei das Ergebnis offen, auch bei Samstag, Sonntag und Feiertag. Gerechnet und getestet wird `ja` (Zustellung 5. 9. 2026, erledigt Montag 7. 12. 2026, :200); offen ist nur der Karfreitag-Fall. Richtig: Doc-Text, Annahme und Lesart 5 im Paketbericht berichtigen.
10. **Klasse 4, Rechtsprechung § 5**, Wirkungskreis.lean:44. ‚Alle geholt; die übrigen betreffen die Haftung‘ stimmt nicht. Im Paketmaterial sind 30 von 35 gespeichert, und mehrere übrige betreffen § 5 selbst: zu Abs 3 OGH RS0071096 (1Ob45/86: »Der bloße Verdacht der Gläubigerbenachteiligung reicht nicht aus, um das Geschäft als bedenklich anzusehen; eine Nachforschungspflicht des Notars in dieser Richtung besteht nicht.«), RS0029145 (Ds1/74, Schein- gegen Umgehungsgeschäft), RS0071103 (Ds6/71); zu Abs 4 RS0071108 und RS0045799 (beide 2Ob114/38, Kosten von Eingaben). Richtig: RS0071096 und RS0029145 bei `mitwirkungVersagen5` nennen, den Satz berichtigen.
11. **Klasse 4, RS0000567**, VollstreckbarerNotariatsakt.lean:42. Als Unwirksamkeit einer Vereinbarung über den Nachweis eingeordnet. Der Rechtssatz (3Ob132/75) sagt: nicht ziffernmäßig angegebene Nebengebühren sind nicht vollstreckbar. Er gehört zu RS0000565 (lit b, `umfang`).
12. **Klasse 4, `frage_exekution_notariatsakt`**, Fragen/Rechtsberufe.lean:74-78. Die Frage nennt ‚bis Ende Juni‘, die Antwort sagt nicht, dass vor Fälligkeit keine Exekution geht (§ 7 EO). Der praktische Weg fehlt (Exekutionsantrag beim Gericht; Einwendungen des Schuldners, etwa schon bezahlt: Oppositionsklage; Mangel des Akts: Klage, § 4 NO). ‚Im Akt‘ widerspricht dem folgenden Satz zum gesonderten Akt. ‚Rechtsgrund‘ und ‚vergleichen‘ sind für Laien unerklärt.
13. **Klasse 4, `frage_notar_vor_gericht`**, Fragen/Rechtsberufe.lean:87-88. ‚Verfahren außer Streitsachen‘, ‚Exekutionsverfahren‘ und ‚Gerichtskommissär‘ sind unerklärt; § 5 NO steht für die ganze Antwort, ohne den Hinweis, was ohne Anwaltspflicht nach der ZPO gilt (im Modul nicht geprüft, das sollte die Antwort sagen).
14. **Klasse 3, § 18 Abs 2**, Amtsantritt.lean:52 und :221-229. Der Befund ‚Verlust und Feststellung sind zwei Dinge‘ ist nicht gezeigt: `verzichtetAngesehen` und `feststellung` sind per Definition immer gleich. Richtig: Feststellung als eigene Eingabe (erfolgt oder nicht) oder den Befund streichen.
15. **Klasse 4, § 10 Abs 4**, Besetzung.lean:60. VfGH G146/08 (25. 9. 2009) betrifft die Sechsjahresgrenze; der Individualantrag wurde mangels aktueller Betroffenheit zurückgewiesen. Nicht erwähnt; kein Ergebnis ändert sich.

Zahl je Klasse: **1: 3 · 2: 5 · 3: 1 · 4: 6.**

## Werkzeuge

* `stellen.py --streng`: 87/87 Absätze, 200/200 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (mit und ohne `--nur-fehler`): 0 Fehler, 0 Hinweise; 10 Rechtssatz-Zitate geprüft, 1 nicht prüfbar.
* `zitate_gate.py`: kein Treffer in `NO/` oder Fragen/Rechtsberufe (Gesamtbestand 1526 offline, unter dem Bestand 1581).
* `kernlogik.py`: 0 harte Verstöße, keine Warnung zu den neuen Modulen unter den angezeigten.
* `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* `mutiere.py`: nicht neu gelaufen (Vorgabe). Der Paketbericht nennt 681 von 692 getötet; nicht nachgeprüft.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `taetigkeit1` | § 1 Abs 1 | stimmt für die vier Tätigkeiten; Abs 2: Befund 8 |
| `signaturSchriftlich1a` | § 1a | stimmt |
| `oeffentlicheUrkunde2`, `urkundeNachRsp2` | § 2 | stimmt; `.nein` → `ausgeschlossen` ist ein Umkehrschluss aus ‚wenn‘, für Notariatsakte durch § 66 gedeckt (sollte dort genannt sein) |
| `einstellungNach4` | § 4 Abs 2 | stimmt |
| `landvertretung5`, `befugnisVertretung5` | § 5 Abs 1, 2 | stimmt (und/oder, Vorbehalt, Bezirksgericht, Strafsachen) |
| `nurAnwaltAusserstreit` | § 6 AußStrG | stimmt im Umfang von `vertreterBefugt6` |
| `mitwirkungVersagen5` | § 5 Abs 3 | stimmt; Rechtsprechung: Befund 10 |
| `eingabeUnterschriftFehlt5` | § 5 Abs 4 | stimmt |
| `vollmachtNachweisNoetig5` | § 5 Abs 4a | Befund 5 |
| `pflichten5a` | § 5a | stimmt |
| `merkmal`, `exekutionsfaehig3` | § 3 lit a bis d | stimmt, kumulativ; fehlend geht vor offen |
| `anspruch3a`, `ueberweisungDirekt3a` | § 3a | stimmt |
| `bestaetigungSchuldet3b`, `berichtigungSchuldet3b` | § 3b | Befund 5; Berichtigung stimmt |
| `rechtswissenschaftlich150`, `studiumGenuegt6a` | § 6a Abs 1 bis 3 | 48 Monate, 240, 200, 150 stimmen; Befund 2 |
| `anderesStudiumEntspricht6a` | § 6a Abs 4 | stimmt |
| `befugnisImGebiet8` | § 8 | stimmt |
| `ausschreibungOrdnungsgemaess10` | § 10 Abs 2 | stimmt (14 Tage offen) |
| `tauschAntragZulaessig10`, `bewerbungZulaessig10`, `wechselZulaessig10` | § 10 Abs 3 bis 5 | stimmt |
| `gesuch11` | § 11 Abs 5 | stimmt |
| `naechsteStation`, `vorschlaegeBis` | § 11 Abs 2 | stimmt |
| `vorschlagsgroesse11`, `gesondertAnzufuehren11` | § 11 Abs 2 Satz 3, 4 | stimmt (Obergrenze als Lesart ausgewiesen) |
| `reihungskriterien11`, `verwendungsanteile11` | § 11 Abs 3 | stimmt (168 Monate) |
| `beilagen11` | § 11 Abs 6 | stimmt; ‚gegebenenfalls‘ steht nur im Doc-Text |
| `sprachbestaetigung12`, `befugnisErteilbar12`, `befugnisEntziehbar12` | § 12 | stimmt |
| `siegelinhalt13`, `imZertifikatNachzuweisen13`, `fehlendeSiegelelemente13` | § 13 Abs 1, 2 | Befunde 6, 7 |
| `signaturregel13`, `signaturbefugnis13` | § 13 Abs 1 | stimmt |
| `staatswappenZulaessig13`, `notarsignaturZertifikatZulaessig13` | § 13 Abs 2, 3 | stimmt; das Pseudonymverbot wird nur für die Notarsignatur gerechnet |
| `pflichtenNotar13`, `pflichtenKammer13`, `datenaenderung13` | § 13 Abs 1, 4, 5 | stimmt; Abs 5 Satz 2 nennt keine Kammerpflicht |
| `fehlendeBeilagen14`, `nachAngelobung14` | § 14 | stimmt; `none` steht für ‚vor 2010‘ und für ‚Siegel nicht genehmigt‘ |
| `angelobungVor15` | § 15 | stimmt |
| `kundmachungsort16`, `akteNachAngelobung16` | § 16 | stimmt |
| `schritte17` | § 17 | Befund 7 |
| `letzterTag18`, `rechtzeitig18`, `folge18` | § 18 | Rechnung vertretbar; Befunde 9, 14 |
| `altersende19`, `amtErloschen19` | § 19 Abs 1, 1a | Befunde 3, 4; lit a, c, d, f bis i stimmen |
| `enthebungAuszusprechen19`, `anzeigeDerKammer19`, `mitteilungen19` | § 19 Abs 2, 3 | stimmt |
| `fortzusetzen20` | § 20 | stimmt |
| `bewilligungEntfernung21`, `entfernungZuBewilligen21` | § 21 Abs 1 | stimmt (mehr als acht Kalendertage) |
| `zaehlendeTage21`, `pflichtenNichtausuebung21`, `nichtausuebungZuBewilligen21` | § 21 Abs 2, 5 | stimmt |
| `gesonderteBewilligung21`, `wichtigerGrundInsoweit21` | § 21 Abs 3 | stimmt (über 60 Kammer, über 90 Bundesminister) |
| `aufforderung21` | § 21 Abs 4 | stimmt |
| `partnerschaftMoeglich22` | § 22 Abs 1 | Befund 1 |
| `genehmigungZuErteilen22` | § 22 Abs 2 | stimmt |
| `antragsinhalt23`, `aenderungGenehmigungNoetig23`, `widerrufZuErklaeren23`, `abhilfefristZulaessig23` | § 23 | stimmt |
| `firmenschluss24`, `firmaZulaessig24`, `firmaRechtzeitigGeaendert24`, `sitzZulaessig24`, `kanzleibetriebGewaehrleistet24` | § 24 | stimmt |

## Zusatzfragen

1. **§§ 3 bis 3b:** Alle Voraussetzungen einzeln und kumulativ; unbekannt und fehlend sauber getrennt. Belehrung oder Anerkenntnis verlangen §§ 3a, 3b nicht; die Räumung steht in lit a und ist richtig gerechnet. Stichtage an der Kundmachung bestätigt: BGBl. I Nr. 164/2005 (‚nach dem 31. Dezember 2005 abgibt‘), BGBl. I Nr. 68/2005 (‚nach dem 20. Jänner 2005 aufgenommen‘). Anschluss an § 1 Z 17 EO trägt; Bedingung und Fälligkeit sind ausdrücklich ausgeklammert.
2. **§§ 1 bis 5a:** ‚Ausschließlich oder daneben‘ regeln §§ 1 und 5 nicht und wird nicht behauptet. § 5 je Verfahrensart richtig; Streitwert und § 27 ZPO sind nicht modelliert. Abgabenbehörden und Bundesfinanzgericht fallen unter Verwaltungsbehörde und -gericht. Grundbuch und Firmenbuch laufen nur als ‚außer Streitsachen‘; der Anschluss an AußStrG § 6 gilt nicht eigens für sie.
3. **§ 6a:** Summen und Schwellen beidseitig getestet; Z 7: Befund 2. ‚Nach dem 31. August 2009 begonnen‘, abschließendes Studium und Antrag nach Abs 4 an BGBl. I Nr. 111/2007 bestätigt. RAO § 3 im Projekt rechnet dieselben Schwellen, aber keine Gebiete; kein Widerspruch.
4. **§§ 8, 10, 11:** Alter und Fristen stimmen und passen zu `NO/Ernennung` (am 64. Geburtstag nicht mehr). Verdopplung und ‚jedenfalls‘ richtig. Zur Bindung des Ministeriums: VwGH zu § 11 (Ra 2024/03/0007, 99/10/0024, 95/19/1019), VfGH- und BVwG-Suche ‚Notarstelle UND Besetzungsvorschlag‘ (VfGH G146/08, G99/00; BVwG W274 2344326-1, Informationsfreiheit) ergaben in den gelesenen Stücken nichts zur Bindung; G99/00 nicht gelesen. Das Modul behauptet keine.
5. **§ 13:** ‚verpflichtet‘ und ‚berechtigt‘ richtig; Stichtag 1. 7. 2016 passt zur Fassung. Befunde 6, 7.
6. **§§ 14 bis 18:** Zählung nach § 902 Abs 2 ABGB, ohne freies Ende; als materielle Frist, nicht als Behördenfrist gerechnet (vertretbar). Erweiterung als neuer Endtag. § 12 Abs 2 WZEVI-Gesetz trägt (‚Bisher in Bundesgesetzen angeordnete Verlautbarungen … auf EVI‘). Befunde 7, 9, 14.
7. **§ 19:** Alle neun Gründe vorhanden; ‚mehr als einjährig‘, Vorsatz und Abs 1a richtig; bedingte Nachsicht offen als ‚nicht geprüft‘ ausgewiesen (der Wortlaut stellt auf die ausgesprochene Strafe ab). lit a: BGBl. I Nr. 164/2005 liest ‚infolge der dem Bundesministerium‘; RIS-Schreibfehler, nur vermerkt. lit b: Befund 4. lit e: Befund 3.
8. **§ 21:** Acht Tage als Kalendertage, drei Tage ohne Sonn- und Feiertage, 60 und 90 je Kalenderjahr mit Entscheidungsstelle richtig.
9. **§§ 22 bis 24:** Befund 1. Beide Arten von Kandidaten zugleich: Satz 3 geht vor, als Lesart ausgewiesen. §§ 25 ff. sind sonst zu Recht Paket 2; ‚besteht‘ heißt ohne §§ 24, 25 geprüft, das steht nur im Doc-Text.
10. **Rechenprobe (von Hand):** Wirkungskreis: Zivilprozess, 1 Anwalt, zuständiges Bezirksgericht → besteht. Notariatsakt: Zeit offen, Rechtstitel nein → nein. Studium: 149 rechtswissenschaftlich plus 5 Grundlagen, Summe 200 → offen. Besetzung: 1. bis 15. 12. → offen. Siegel: 5 Elemente im Zertifikat. Amtsantritt: 5. 9. plus 3 Monate = Samstag 5. 12., Montag 7. 12. → ja (Befund 9). Amtsende: Geburt 15. 6. 1956, 1. 2. 2027 → erloschen; 4 Tage ab 24. 12. 2026 zählen 1. Partnerschaft: 2 Notare, 1 Kandidat, KG → möglich. `frage_exekution_notariatsakt`: ja, nein, nein, ja – stimmt. `frage_notar_vor_gericht`: alle sechs Ergebnisse stimmen. Sprache: Befunde 12, 13.
11. **Art. I bis IX:** Die Begründungen tragen: Personen, Kammern und Akten von 1871, drei Jahre Ermächtigung, Vollzugsklausel. Bei Art. II Abs 3 (Gerichtskommissäre) ist die Fortwirkung ehrlich als nicht geprüft ausgewiesen. Eine heute erkennbar wirksame Regel habe ich nicht gefunden.
12. **Ergebnistypen:** Befunde 4, 5. Funktionen, die fast nur ihre Eingabe wiedergeben (`eingabeUnterschriftFehlt5`, `widerrufZuErklaeren23`, `sitzZulaessig24`, `nachAngelobung14`, `aufforderung21`), bringen wenig, sind aber nicht falsch. `siegelinhalt13`, `mitteilungen19` und `antragsinhalt23` haben Nutzen (Fallunterscheidung oder Abgleich), `schritte17` nur mit den zwei Bedingungen.
13. **@key:** Befunde 6, 7. `p11/abs1/satz1` an `gesuch11` ist schwach (nur der Einlangetag bei der Kammer, nicht die Belege).
14. **Rechtsprechung:** unten.
15. **Widersprüche:** keine zu `NO/Ernennung`, `Beurkundung`, `Disziplinar`, `Haftpflicht`, `EO/Exekutionstitel1`; in Fragen/ und Faelle/ nach ‚Notar‘, ‚Notariatsakt‘ gesucht, nichts Gegenläufiges gesehen. `NTG/Tarif`, `Gruppen/Notarstellen`, `AussStrG/Beurkundungen` nicht gelesen.
16. **Werkzeuge und Tests:** oben. Fehlende Grenztests: Tauschpartner nur an der Amtszeit, nicht am Alter des zweiten Notars; 1. Jänner vor dem ersten Ende (Befund 3). Spannungen sind nur Wortlautfragen ohne `###`-Einträge, eine ‚Art‘ braucht es daher nicht. Jeder Modulkopf hat einen verständlichen Befund (einer nicht belegt: Befund 14).

## Rechtsprechung: Einordnungen

Justiz gegen den Text des Paketmaterials; VwGH und VfGH G146/08 im RIS-Dokument gelesen (25 Abrufe).

| Entscheidung | passt |
|---|---|
| RS0040707, RS0130152, RS0045070, RS0040482, RS0040449 | ja |
| RS0099171 | ja; der Rechtssatz ist vorsichtiger (‚keine offenbare Gesetzwidrigkeit‘) |
| RS0000895, RS0035208, RS0001919, RS0038775, RS0026334 | ja |
| RS0000262, RS0000487, RS0000565, RS0065266, RS0129959, RS0001291 | ja |
| RS0070879 | ja; die Eingabe `verpflichtungZurLeistung` sagt nicht, dass eine ausdrückliche Verpflichtung nötig ist |
| RS0001344, RS0000504 | ja |
| RS0000567 | **nein** (Befund 11) |
| RS0001104, RS0001111, RS0001422, RS0001332, RS0001541, RS0000893, RS0000428, RS0000247, RS0029455, RS0000253 | ja |
| RS0071116, RS0071125, RS0028318, RS0071133 | ja |
| VwGH 97/19/1666 (X01, X04), 95/19/1019, 99/10/0024, Ra 2024/03/0007, AW 97/19/1194 | ja |
| VwGH 2001/16/0060 | ja; der zweite Rechtssatz (nähere Prüfung nur bei konkreten Bedenken) fehlt |
| VfGH G94/78, OGH 3Ob44/26f | nicht geprüft |

Nachgesehene Treffer: die 5 nicht gespeicherten zu § 5 (OGH 7Ob214/57, 5Ob196/58, 2Ob114/38 zweimal, RG VIII 172/40) betreffen Haftung und Kosten; keiner ändert ein Ergebnis. Auch die nicht zitierten Treffer zu § 3 im Paketmaterial ändern keines.

## Satz für Satz

* §§ 1: Befund 8. §§ 1a, 2, 4, 5a: in Ordnung. § 5: Befunde 5, 10.
* §§ 3, 3a: in Ordnung (Rechtsprechung: 11). § 3b: Befund 5.
* § 6a: Befund 2. §§ 8, 10, 11, 12: in Ordnung (15 nur Ergänzung).
* § 13: Befunde 6, 7. §§ 14 bis 16: in Ordnung. § 17: Befund 7. § 18: Befunde 9, 14.
* § 19: Befunde 3, 4. §§ 20, 21: in Ordnung.
* § 22: Befund 1. §§ 23, 24: in Ordnung. Art. I bis IX: in Ordnung.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Bau, kein Gate, keine Mutation (die Testergebnisse sind gelesen und von Hand nachgerechnet, nicht ausgeführt). VfGH G94/78 und G99/00, OGH 3Ob44/26f und die Entscheidungstexte hinter den Rechtssätzen. Die Fassungsstichtage der einzelnen Funktionen außer §§ 3, 3b, 6a, 14, 19. `NTG/Tarif`, `Gruppen/Notarstellen`, `AussStrG/Beurkundungen`.

## Erledigung

Stand 24. Dezember 2026. Alle 15 Befunde trugen; jeder wurde am Normtext geprüft, 4 zusätzlich an den ErläutRV 19 BlgNR 27. GP, 10, 11 und 15 an den Rechtssätzen bzw. am Entscheidungstext.

1. § 25 Z 2 zitiert; `partnerschaftMoeglich22` nimmt `dauersubstitutBestellt : Wertung`. § 25 steht in `stand/` ohne Moduldatei und gilt nicht als erledigt.
2. Z 7 in Grundlagen, Wirtschaftswissenschaft und sonstige Gebiete geteilt (`nichtRechtlich` entfällt); jedes muss vorkommen, die Summen sind gleich. `fehlendeGebiete` liefert `Gebiet6a`. Z 1 bis 5 wie bisher, Z 6 verlangt nichts.
3. `altersendeNach19` rechnet jede Lesart; `amtErloschen19` ist nur zwischen den zwei Enden offen; Tests am Tag vor, an und nach beiden.
4. `ausgeschlossen`, Materialien zitiert, der Vermerk entfällt. Die Funktion antwortet erst ab 1. April 2020; davor verwies lit b auf den ganzen § 7 Abs 1.
5. `bestaetigungSchuldet3b` und `vollmachtNachweisNoetig5` liefern `Option Ausgang` mit `nichtGeregelt`; offen bleibt nur die Wertung zur Exekutionsfähigkeit.
6. `imZertifikatNachzuweisen13 : List Zertifikatsangabe13` mit `hinweisUrkundsperson`.
7. `siegelvorlageRechtzeitig13` (am Tag der Angelobung offen), `neueAngelobungNoetig17`, Schritt `tageBekanntmachen`.
8. Konstruktor `gerichtskommissaer`, Satz `no_gerichtskommissaer_amt`.
9. Doc-Text, Annahme und Lesart 5 an die Rechnung angeglichen.
10. RS0071096 und RS0029145 eingeordnet, der Satz zu den übrigen Treffern berichtigt.
11. RS0000567 steht bei `umfang`.
12. Antwort neu: Fälligkeit (§ 7 Abs 2 EO, mit `zeitpunkt7` belegt) und Weg.
13. Antwort neu in Alltagssprache, mit Hinweis auf die Anwaltspflicht (§ 27 ZPO, `absoluteAnwaltspflicht`) und darauf, was nicht geprüft ist.
14. Befund gestrichen: Aus der Feststellung folgt im Modell nichts Eigenes.
15. Ein Satz zu VfGH G146/08 im Kopf von `NO/Besetzung`.

**Offen:** Innerhalb einer Ziffer des § 6a Abs 2 werden die Fächer nicht einzeln gezählt. Wer den Notar unterhalb der Anwaltspflicht vertreten darf, ist nicht geprüft.

**Mutation** (`tools/mutiere.py`, `-j 1`, nur die geänderten und neuen Definitionen): 185 Mutanten, 155 gültig, 154 getötet, 1 überlebt, 30 ungültig. Der Überlebende vertauscht die Argumente von `Wertung.und` in `studiumGenuegt6a` und ändert kein Ergebnis. Ohne gültigen Mutanten: `altersende19` (Werte durch `no_alter_grenzen` festgelegt).

## Gate

Volles Gate am 24. Dezember 2026 auf `d2d74fba0`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
