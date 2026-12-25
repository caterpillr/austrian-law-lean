# Review AktG Paket 9 (Art. 10 bis Art. 96), Zweig aktg-9

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 25. 12. 2026. Nur gelesen, nichts gebaut, kein Gate, keine Mutanten.

## Befunde

1. **Klasse 1: Antwort zur Frage ‚Aktien in Schilling‘** (`Fragen/Gesellschaften`, `frage_aktien_in_schilling_ag_a10`). Gefragt ist, ob die Aktien ‚noch gültig‘ sind, die Antwort sagt ‚Ja‘. Art. 10 regelt nur, dass Grundkapital und Aktien auf Schilling lauten dürfen. Urkunden über Inhaberaktien, die wegen der Novelle 2011 unzulässig wurden, „gelten mit Ablauf des 30. September 2014 als gemäß § 67 für kraftlos erklärt“ (§ 262 Abs 33 AktG; dazu Abs 28: sie gelten als Namensaktien). Bei nicht börsenotierten AG trifft das den typischen alten Aktionär; bei börsenotierten auch Einzelurkunden außerhalb der Sammelurkunde (§ 10 Abs 2). Das Repo rechnet das selbst (`AktG/Inhaberaktien`, `alte_urkunden_kraftlos`). Richtig: Frage auf den Nennbetrag einschränken und Urkunde und Beteiligung trennen, etwa: ‚Die Firma darf ihre Aktien weiter in Schilling führen, wenn sie vor 1999 eingetragen oder angemeldet war. Ein altes Inhaberpapier kann trotzdem seit Oktober 2014 ungültig sein. Ihren Anteil verlieren Sie dadurch nicht.‘ Mit einem Konjunkt aus `Inhaberaktien` belegen.
2. **Klasse 1: `altesRecht17_1996`, `erklaerung17_1996`** (Art 17 Abs 8, 11) haben keine Untergrenze 1. Juli 1996. Bei Anmeldung am 1. 6. 1996 und `insgesamt = .nein` kommt `ausgeschlossen` (altes Recht verboten), und `erklaerung17_1996 … true` verlangt eine Erklärung nach einem noch nicht geltenden Gesetz. OGH 6Ob35/02v: »Für vor dem 1. 7. 1996 gefasste und auch angemeldete Umwandlungsbeschlüsse müsste mangels einer ausdrücklich angeordneten Rückwirkung noch das alte Recht Anwendung finden.« Richtig: vor dem 1. 7. 1996 angemeldet ergibt ‚nicht geregelt‘ (oder `besteht`, dann mit ausgewiesener Annahme zu § 5 ABGB), keine Erklärungspflicht; Grenztests 30. 6. und 1. 7. 1996.
3. **Klasse 2: Art 23 Abs 11 AktG ist nicht wortgleich mit dem GmbHG** (`firmenbuch_a23_1991`, Modulkopf, Paketbericht). Der AktG-Text (`NOR12160209`, ebenso BGBl. Nr. 10/1991) nennt zusätzlich „§ 120 Abs. 2 und 3 der Jurisdiktionsnorm in der Fassung des Art. XII“, „Art. 6 Nr. 7 Abs. 2“ und „AktG in der Fassung des Art. III“. `GmbHG.Uebergang1991.Vorschrift23_91` hat die JN nicht: Für das AktG fiele § 120 JN unter `.andere` und damit unter ‚nicht geregelt‘. Richtig: eigene Funktion oder Fall für § 120 Abs 2, 3 JN im AktG-Modul, ‚gleicher Wortlaut‘ streichen, den AktG-Wortlaut zitieren (ist zitiert) und als Abweichung benennen.
4. **Klasse 4 (gewichtig): Art 5/1982 als geltendes Recht behauptet** (`UebergangNovellen`, Kopf und Befunde). ‚Heute wirkt noch: Art. 5 Abs 3 (… zustimmungspflichtig)‘ und ‚Ohne Betragsgrenzen gilt seit 1984 … Zustimmungspflicht‘ widersprechen den Spannungen desselben Kopfs und dem Paketbericht (‚offen‘). ‚Nach der Rechtsprechung schon am 31. Dezember 1983‘ stammt aus einer GmbH-Entscheidung und steht in keinem Satz. ‚die alten Grenzen der erledigten Übergangsfristen sind abgelaufen‘ ist unverständlich. Richtig: ‚Ob Art. 5 Abs 3 für den heutigen § 95 Abs 5 noch wirkt, ist offen‘; Geschäfte in Worten nennen (Beteiligungen und Unternehmen, Liegenschaften, Investitionen, Anleihen und Kredite, Gewährung von Krediten).
5. **Klasse 4: § 4-Gruppe zu weit** (`EuroUmstellung`, ‚Heute wirkt noch‘ und zweiter Befund): ‚bei einer 1999 bis 2001 angemeldeten AG‘ sperrt seit 2003. Es fehlen „deren Grundkapital in Nennbetragsaktien zerlegt ist“ und ‚bis 31. Dezember 2001 eingetragen‘. Die Sätze rechnen richtig.
6. **Klasse 4: Wortlaut der Frage.** (a) ‚Satzung (die Gründungsurkunde)‘ ist falsch: Die Satzung ist das Regelwerk der AG und wird laufend geändert. (b) ‚Sie dürfen ohne Ablaufdatum …‘ liest sich als Anrede. (c) ‚Ja, wenn … vor 1999‘ lässt Laien schließen, dass 1999 bis 2001 eingetragene AG mit Nennbetragsaktien es nicht dürfen (§ 4 Z 1 erlaubt es). (d) ‚Beträge wie 100, 500 oder 1 000‘: besser ‚100, 500 oder ein Vielfaches von 1 000 Schilling‘.
7. **Klasse 4: Befund ‚Altes Recht wählen‘** sagt, altes Recht für Umwandlungen ‚nur bei Anmeldung vor dem 1. Oktober 1996‘. Das widerspricht RS0116189 und `altesRechtUmwandlung17_1996` (Beschluss vor dem 1. 7. 1996: altes Recht ohne Anmeldefrist). Ausnahme ergänzen.
8. **Klasse 3: `betragsgrenzen_fehlen_a5_1982`, Doc.** ‚bei Krediten … (Z 6) sind beide `besteht`‘: Für `zustimmungspflichtig95` steht zu Z 6 keine Zusicherung im Satz (nur Investition → `offen`). Konjunkt ergänzen oder Satz streichen.
9. **Klasse 3: `beherrschung6_2017`.** Ohne `verbindlicheVorgabe` zählt `ausVorgabe` trotzdem (dritte Zeile von `mitarbeiterprogramm_a6_2017`: keine Vorgabe, Einfluss ‚aus der Vorgabe‘ = ja → ja). Die beiden Parameter widersprechen sich. Richtig: ohne Vorgabe `ausVorgabe` nicht lesen, oder nur `sonst` und `verbindlicheVorgabe` führen.
10. **Klasse 4: Fristende an freiem Tag.** Paketbericht: ‚Kein Fristende fällt auf einen freien Tag.‘ Der 31. Dezember 2000 (Art 10 § 3 Z 4) war ein Sonntag, der 1. Jänner Feiertag. `ag_aufsichtsrat_a10` prüft den 1. 1. 2001 als ‚zu spät‘ ohne Annahme zur Verschiebung. Richtig: ausweisen (wie beim 31. 12. 1983 im GmbHG-Modul) oder Verschiebung offenlassen.
11. **Klasse 4: `Frist65a_1996.bis`** nennt ‚in Cent Nennbetrag‘; 1996 gab es Schilling (Groschen). Die Endtags-Annahme 1. 7. 1999 steht in den Annahmen nur zu Abs 12, nicht zu Abs 9.
12. **Klasse 4: 200-S-Aktien.** ‚200 S wäre nichtig‘ ohne Hinweis auf § 263 Abs 2 AktG (Fassung bis nach 1999): Nach dem Schillingeröffnungsbilanzengesetz waren 200 S festgesetzt oder genehmigt möglich, bis 31. 12. 1997 anzupassen, solche Aktien „sind gemäß § 67 für kraftlos zu erklären“. Ergebnis ab 1999 unberührt; Annahme oder Halbsatz ergänzen.
13. **Klasse 3: Grenztests.** § 4: Kapitalbeschluss am 31. 12. 2001 fehlt. Art 5/1982: Z 1, 2, 5 nicht zugesichert. `ziffern_a12_1997` spricht nur die Liste nach.

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `mindestGrundkapitalBisher7` | § 7 alt, `NOR12027253` | stimmt (1 000 000 S) |
| `grundkapitalGenuegt7` | Art 10 §§ 3, 4 Z 2 | stimmt |
| `nennbetragZulaessig8` | § 8 Abs 1, 2 alt, `NOR12027254` | stimmt (100, 500, Vielfache von 1 000; 1 500 nichtig; 0 nichtig); siehe 12 |
| `bestehend10p8` | § 8 Abs 1 | stimmt als Annahme |
| `angabenNachholen10p8` | § 8 Abs 1 Satz 1 | stimmt |
| `gebuehrenfrei10p8` | § 8 Abs 1 Satz 2 | stimmt |
| `anpassung17Pflicht10p8` | § 8 Abs 2 | stimmt |
| `inKraft225gAbs3_1998` | Art 5 Z 2/1998 | stimmt |
| `erwerbAltbeschluss5_1999` | Art 5 Abs 1/1999 | stimmt; 20. 8. 1999 im RIS belegt |
| `beherrschung6_2017` | Art 6/2017 | Rechtsfolge stimmt, Parameter siehe 9; 27. 7. 2017 im RIS belegt |
| `ziffer12AktG`, `anzuwenden12AktG` | Art 12 Abs 3, 11 | stimmt |
| `anmeldung17_1996` | Art 17 Abs 7 Satz 1 | stimmt (31. 12. 1997); Folge der Versäumnis nennt der Text nicht |
| `alsFassung17_1996` | Abs 7 Satz 2 | stimmt |
| `altesRecht17_1996` | Abs 8, 11 Satz 1 | Abweichung: Untergrenze (2) |
| `erklaerung17_1996` | Abs 8, 11 Satz 2 | Abweichung: Untergrenze (2) |
| `altesRechtUmwandlung17_1996` | RS0116189 | stimmt |
| `frist65a17_1996` | Abs 9 mit § 65a Abs 2 (1996) | stimmt (drei Jahre, „zehn von Hundert“); Doc siehe 11 |
| `angaben17_1996` | Abs 12 Satz 1 | stimmt |
| `bestellung17_1996` | Abs 14 Satz 1 | stimmt (Ausgabe 28. 6. 1996) |
| `periodeBeendet17_1996` | Abs 14 Satz 2 | stimmt |
| `vorbereitung31_2003` | Art 31 Satz 1 | stimmt (Ausgabe 12. 12. 2003) |
| `verordnungWirksam31_2003` | Art 31 Satz 2 | stimmt |
| GmbHG-Funktionen für Art 5/1982 | AktG `NOR12160207` | gleich bis auf „festgestellt“ statt „festgesetzt“ (ausgewiesen) |
| … Art 8/1994 | `NOR12160298` | Text gleich |
| … Art 10 Abs 11, 11 Abs 1/1990 | `NOR12160206`, `NOR12160208` | gleich |
| … Art 23/1991 | `NOR12160209` | Abs 5 gleich, Abs 11 Abweichung (3) |
| … Art 96 Z 1, 4/2001 | `NOR40021383` | gleich |

## Zusatzfragen

1. **§ 3:** Beide Gruppen, Z 1 bis 4, ‚bis zur‘, Sperre ab 1. 1. 2002, Aufsichtsrat bis 31. 12. 2001: stimmt Satz für Satz (außer Befund 10). AktG `NOR40161190`/`NOR40161193` und UGB `NOR40161189`/`NOR40161194` selbst verglichen: Text der §§ 3 und 4 ist gleich, nur die Anmerkungen (zu welchen Paragraphen) unterscheiden sich. Die GmbH steht in §§ 5 und 6 mit eigenen Regeln und wird für die AG nicht benützt. § 3 erfasst Nennbetrags- und Stückaktien, § 4 nur Nennbetragsaktien; so gerechnet.
2. **§ 4:** Grenztage 1. 1. 1999 / 31. 12. 2001 / 1. 1. 2002, Sperren 2002 und 2003, Lücke ‚nicht geregelt‘: stimmt.
3. **Alte §§ 7, 8:** Nummern und Geltung (1. 1. 1966 bis 31. 12. 1998) und Beträge selbst im RIS gelesen: stimmt. Ältere Sonderlage: § 263 AktG (Befund 12).
4. **§ 8:** stimmt.
5. **Art 17 Abs 7 bis 14:** siehe Tabelle. ‚aber nur insgesamt‘ und Erklärung stimmen. Endtag: 1. 7. 1999 folgt aus § 902 Abs 2 ABGB (Tag mit derselben Zahl wie das Ereignis 1. 7. 1996); 30. 6. 1999 wäre vertretbar, wenn man den Tag des Inkrafttretens als vollen ersten Fristtag zählt. Als Annahme zulässig. RS0116189 mit 6Ob35/02v (14. 3. 2002) im Volltext: trägt die eigene Sicht und die Spannung (‚Ergänzung‘ ist gültig). Die Entscheidung trägt zugleich Befund 2.
6. **Art 5/1982:** `offen` ist begründet, der Kopf hält es nicht durch (4). Ziffern 1, 2, 4, 5, 6. Art 5/1998, 5/1999, 8/1994, 10, 11/1990, 12/1997, 31/2003, 96/2001: stimmt. Art 6/2017: stimmt bis auf Parameter (9). Art 23: Abweichung (3).
7. **`Umsetzungshinweise`:** Novelle, Richtlinie bzw. Verordnung und Artikel je Zeile gegen den Paketauszug: stimmt. Art 4 Abs 1/2026 weist eine Zuständigkeit zu; keine Voraussetzung, Frist oder Folge, Begründung trägt.
8. **‚Art. II‘ oder ‚Art. III‘:** BGBl. Nr. 10/1991, Art. XXIII Abs 11, sagt „des AktG in der Fassung des Art. III“. Die GmbHG-Fassung im RIS (`NOR12160177`) schreibt ‚Art. II‘ und lässt die JN und ‚Abs. 2‘ weg (RIS-Abweichung, nur nennen). Das Zitat im GmbHG-Modul gibt das RIS getreu wieder; der Docstring zu `aktgGenannt` übernimmt den Fehler.
9. **Frage:** Vier Sätze, klare Antwort am Anfang, kein Satz über das Modell. ‚ohne Ablaufdatum‘ stimmt für die Schilling-Stückelung, nicht für die Urkunde (1). ‚Gründungsurkunde‘ falsch (6). Kraftlos gewordene Urkunden und Inhaberaktien: Befund 1. Ja, die Antwort kann Besitzer alter Urkunden in die Irre führen.
10. **Rechenproben:** `EuroUmstellung`: 150 000 g mod 100 000 = 50 000, weder 10 000 noch 50 000 → nichtig; stimmt. `UebergangNovellen`: Anmeldung 1. 3. 1998 ist fällig, Nachholen 2. 3. 1998 → versäumt; 250 von 1 000 → 150 bis 1. 7. 1999; stimmt. `Umsetzungshinweise`: keine Funktion.
11. **Nicht modelliert:** Alle Gründe tragen (Anmerkungen, Vollziehung, reine Hinweise, Art 4 Abs 1).
12. **Ergebnistypen:** Befunde 2, 3, 9. Sonst keine falschen Umkehrschlüsse; `none` steht für Unmögliches oder für ‚alte Beträge nicht anwendbar‘.
13. **@key:** wird gerechnet; Ausnahme `art23/abs11/satz1` nur teilweise (3).
14. **Schnittstellen/Frage:** Befunde 1 und 6.
15. **Zeiträume vor den Fassungen:** Art 17 Abs 8/11 falsch (2); sonst ‚nicht geregelt‘ oder `ausgeschlossen` passend. Ohne Tageseingabe: `gebuehrenfrei10p8`, `anpassung17Pflicht10p8` (unschädlich). Freie Tage: Befund 10.

## Rechtsprechung

| Nummer | Einordnung gegen den Text |
|---|---|
| RS0112730 (OGH 6Ob240/99h, 6Ob250/00h, 6Ob17/06b) | passt; Rechtssatz steht zu GmbH-Normen, sagt aber ‚Kapitalgesellschaft‘ |
| RS0059893 (OGH 8Ob595/90) | passt (GmbH, ausdrücklich Z 4 bis 6); im Befund zur AG nicht tragfähig (4) |
| RS0116189 (OGH 6Ob35/02v) | passt |
| RS0114990 (OGH 6Ob250/00h) | passt als ‚zur GmbH, nicht übernommen‘ |

VwGH und VfGH, Volltextsuche ‚1. Euro-JuBeG UND Aktiengesellschaft‘ und ‚EU-GesRÄG UND Übergangsbestimmung‘: je 0 Treffer; kein Ergebnis ändert sich. Volltext gelesen: 6Ob35/02v.

## Werkzeuge

* `stellen.py --streng`: 61/61 Absätze, 88/88 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py`: 0 Fehler, 0 Hinweise; 4 Rechtssatz-Zitate geprüft.
* `zitate_gate.py`: keine Meldung zu den neuen Dateien.
* `kernlogik.py`: 0 harte Verstöße (3 Warnungen, Bestand).
* `doppelte-saetze.py`, `spannung-namen.py` mit den drei Modulen: keine Ausgabe.
* Mutation: nur aus dem Paketbericht (199 von 203 getötet, vier gleichwertig), nicht nachgerechnet.
* Modulköpfe: alle drei mit **Befund**; Spannung mit gültiger ‚Art‘.

## Satz für Satz

Art 10 §§ 3, 4: in Ordnung (5, 10). § 8: in Ordnung. Art 5/1982: 4, 8. 5/1998, 5/1999: in Ordnung. 6/2017: 9. 8/1994, 10, 11/1990, 12/1997: in Ordnung. 17/1996: 2, 7, 11. 23/1991: 3. 31/2003, 96/2001: in Ordnung. Elf Umsetzungshinweise: in Ordnung.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Bau, Gate, Mutation; Webseite; `stand/`; Richtlinientexte; 6Ob167/00b, 8Ob595/90 (Volltext), 2009/17/0205; Überschrift-Zuordnung der Umsetzungshinweise über den Paketauszug hinaus; § 65a in der Fassung 1999.

## Zahl und Urteil

Klasse 1: 2. Klasse 2: 1. Klasse 3: 3. Klasse 4: 7.

**Urteil: nach kleinem Fix** (1 bis 4 vor dem Merge).

## Erledigung

Stand 25. 12. 2026. Kein Gate, kein Vollbau.

| Befund | Erledigung |
|---|---|
| 1 | Behoben. Die Frage trennt Schilling, Papier und Beteiligung und sagt nichts zum Wert; der Satz `frage_aktien_in_schilling_ag_a10` belegt auch `urkundeKraftlos262` und `giltAlsNamensaktie262` aus `AktG/Inhaberaktien`. § 67 steht über die Verweisung in § 262 Abs 33 dahinter; er nimmt nur die Urkunde, nicht die Beteiligung (Abs 28: Namensaktie). Die Aussage zum Anteil gilt für das nach Abs 33 ungültige Papier, nicht für 200-S-Aktien nach § 263 Abs 2. |
| 2 | Behoben. `altesRecht17_1996` und `erklaerung17_1996` sagen für Anmeldungen vor dem 1. Juli 1996 nichts; Grenztests 30. 6. und 1. 7. 1996. Die Beschlüsse nach § 2 UmwG vor dem 1. Juli rechnet weiter `altesRechtUmwandlung17_1996`. |
| 3 | Am RIS (`NOR12160209`) bestätigt. Neu `anwendung23_91AktG` mit eigenen Fällen für § 120 JN (Abs 2 und 3) und Art. 6 Nr. 7 (Abs 2); ‚gleicher Wortlaut‘ gestrichen; Docstring in `GmbHG/Uebergang1991` auf ‚Art. III‘ (Ergebnis dort unverändert); RIS-Abweichung im Paketbericht unter RIS-Kandidaten. |
| 4 | Behoben. ‚Offen‘ überall, wo das Modell offen ist; die Geschäfte in Worten; die Aussage zum 31. Dezember 1983 und zu den ‚alten Grenzen‘ gestrichen. |
| 5 | Behoben: beide Bedingungen (Nennbetragsaktien, Eintragung bis 31. Dezember 2001) stehen in Kopf und Befund. |
| 6 | Behoben mit der neuen Frage: keine ‚Gründungsurkunde‘, ‚Sie‘ nur als Anrede, AG von 1999 bis 2001 genannt. Die Beträge stehen nicht mehr in der Antwort. |
| 7 | Behoben: Die Ausnahme für vor dem 1. Juli 1996 beschlossene Umwandlungen steht im Befund. |
| 8 | Behoben: Konjunkt zur Gewährung von Krediten mit `zustimmungspflichtig95` im Satz. |
| 9 | Behoben: `ausVorgabe` wird nur mit einer Vorgabe gelesen; vor dem 27. Juli 2017 zählt sie, danach nicht. Signatur unverändert, ein Ergebnis des neuen Moduls ändert sich (ohne Vorgabe zählt `ausVorgabe` nicht mehr). |
| 10 | Behoben für die AG: `aufsichtsratBeibehalten10p3z4` gibt für den 1. und 2. Jänner 2001 `offen`; Annahme im Kopf. Die Funktion im UGB-Modul ist nicht geändert (Folgearbeit). |
| 11 | Behoben: Groschen statt Cent; Annahme zum 1. Juli 1999 nennt Abs 9 und 12. |
| 12 | Am RIS (§ 263, Fassung 1998) bestätigt; Halbsatz im Befund und Annahme. |
| 13 | Behoben: Kapitalbeschluss am 31. Dezember 2001 (§ 4), Z 1, 2 und 5 bei Art. 5/1982; `ziffern_a12_1997` prüft zusätzlich die Zuordnung zu Abs 3 und 11. |

Mutation der geänderten und neuen Definitionen: 72 Mutanten, 61 gültig, 58 getötet, 3 gleichwertig überlebt (Einzelheiten im Paketbericht).

Offen: das Verhältnis von Art. 5 Abs 3/1982 zum heutigen § 95 Abs 5; der 1. und 2. Jänner 2001 im UGB-Modul; das BGBl. Nr. 10/1991 wurde beim Fix nicht selbst gelesen.
