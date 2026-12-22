# Review WGG Paket 8 (§§ 8, 15d, 15e, 17a, 39; §§ 16, 29 der Novellen), `f04644fd..ba9bdea7`

Nichts gebaut, keine Mutation, kein Gate. Wochentage und Zahlen sind von Hand bzw. mit `datetime` nachgerechnet, die Lean-Ergebnisse sind aus dem Code und den `decide`-Sätzen gelesen.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 39 Abs 3 `p39/abs3/satz1`**, `WGG/UebergangBestand.lean:113`: `verwaltungsvereinigung3` rechnet die fünf Jahre nur ab 31. 3. 1979 und sagt etwa für den 1. 6. 1984 `.nein`, obwohl die Frist nach der Lesart 1. 1. 1980 noch läuft. Außerdem gibt eine Mitteilung vor dem Inkrafttreten `.ja`, während Abs 3a dafür `.offen` gibt. Richtig: beide Stichtage wie bei `verfahren16` und `altbau`, vor dem Inkrafttreten `.offen`.
2. **§ 39 Abs 3, 3a, 21b, 36 Satz 2**, `UebergangBestand.lean:113/127`, `UebergangStichtage.lean:121/256`: Fristenden auf Samstag, Sonn- oder Feiertag werden nicht verschoben (§ 903 ABGB, BGBl. 1961/37). Die Sätze behaupten darum `.nein` bzw. `.nichtGeregelt` für rechtzeitige Handlungen: Abs 36 Satz 2 am 2. bis 4. 11. 2019 (1. 11. Feiertag, Ende Mo 4. 11.), Abs 3a am 2. 8. 2021 (1. 8. Sonntag), Abs 3 am 2. 4. 1984 (31. 3. Samstag), Abs 21b am 1. 7. 2002 (30. 6. Sonntag). Richtig: das Ende über die vorhandene Fristrechnung (`Regel.zivilrecht.ende`) oder diese Tage mindestens `.offen`.
3. **§ 15e Abs 3a `p15e/abs3/satz1`**, `WGG/Fixpreisverfahren.lean:102`: `erklaerungWirksam` sagt ab 7 Monaten immer `.nein`, auch wenn rechtzeitige Einwendungen die Frist nach Abs 3a verlängern. Damit widerspricht es `fristEnde3a`. Richtig: die Funktion nimmt das Fristende (oder Einwendung und Rechtskraft) als Eingabe und ist ohne Rechtskraft nicht `.nein`.
4. **§ 17a Abs 1, 2 mit § 17 Abs 5 und § 39 Abs 27**, `WGG/Finanzierungsbeitrag.lean:210`: `ersetzbarCent` und `umfinanzierungsAnspruchCent` (neu) kennen weder Bewilligung vor 1955 (Abs 1 und 2 gelten nicht) noch Bezug vor dem 1. 7. 2000 (Abs 27). Für solche Häuser geben sie einen anderen Betrag als `anspruch` bzw. `rueckzahlung27`. Richtig: Bewilligungsjahr und Bezug als Eingaben und dieselbe Regimefunktion.
5. **§ 39 Abs 21a Satz 1**, `WGG/Eigentum.lean:285/305`: `Eigentum.anspruch` sagt für lit a `.nein`, wenn der Einmalbetrag unter der Schwelle liegt, auch wenn nach Abs 21a (Grundkosten überwiegend eingehoben, Förderung nach 1993) der Anspruch nach § 15c lit a Z 1 besteht (`anspruch21a = .ja`). Das sind zwei Antworten auf dieselbe Frage. Richtig: `litAStand` fragt `anspruch21a`, oder ohne diese Angabe `.offen`.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

6. **§ 39 Abs 27**, `Finanzierungsbeitrag.lean:151/165/187`: `rueckzahlung`, `anspruch` und `nachfolgerForderungOk` geben für vor dem 1. 7. 2000 bezogene Häuser still das heutige Recht. Die Einschränkung steht nur im Dateikopf. Richtig: Bezugstag als Eingabe, dann an `rueckzahlung27` verweisen.
7. **§ 39 Abs 8, 11, 12**, `Entgelt.lean:488`, `Nutzflaechenschluessel.lean:147`, `BezirksgerichtsVerfahren22.lean:169`: Die alten Funktionen nehmen `altbau : Bool` vom Aufrufer und fragen `UebergangAltbau.altbau` nicht. Der offene Fall (31. 3. bis 31. 12. 1979) geht verloren. Richtig: `Wertung` aus der einen Funktion.
8. **§ 39 Abs 36 Satz 4, Abs 38**, `Eigentum.lean:384`: Die `@key`-Zeilen an `evbAnrechnung` decken § 15g und § 15i ab, die die Funktion gar nicht rechnet. Die Regeln stehen in `VorkaufsrechtDifferenzbetrag`. Ebenso hängt `p39/abs29` an `anzeigefrist` und `verlustWegenMangel`, die keinen Auflösungstag haben (nur Annahme). Richtig: die Tags dorthin setzen, wo gerechnet wird, bzw. die Stichtagsprüfung ergänzen.
9. **§ 39 Abs 31 lit a `p39/abs31/lita`**: Die Pflicht zur Schlussabrechnung bis 30. 6. 2007 wird nirgends gerechnet. `anwendbar31` deckt nur den zweiten Halbsatz. Richtig: rechnen oder als nicht modelliert mit Grund führen.
10. **§ 39 Abs 36 Satz 3**, `UebergangStichtage.lean:272`: Am 1. 8. 2019 schon anhängige Verfahren sind fest `.neu`, obwohl der Wortlaut das nicht eindeutig sagt (Zusatzfrage 5). Richtig: für diese `.offen`.
11. **§ 17a Abs 1 Satz 2, § 17 Abs 2**, `Finanzierungsbeitrag.lean:216/187`: „§ 14 Abs 1 sinngemäß“ ist nur als Bekanntgabepflicht (§ 14 Abs 1 Satz 2) gerechnet, die Entgeltberechnung selbst nicht. `p17/abs2` deckt die Alternative „durch Eigen- oder Fremdmittel ersetzt“ nicht ab. Richtig: im Kopf als nicht modelliert nennen.
12. **§ 39 Abs 6b**, `UebergangBestand.lean:180`: Ohne Abs 6a kommt `.nein` heraus, obwohl der Absatz nur eine Weitergeltung anordnet (Umkehrschluss ohne „nur“). Richtig: `.offen`.

### Klasse 3 (schwacher Satz oder Test)

13. `UebergangStichtage.lean:181`: `anwendbar31` hat den toten Parameter `Bestimmung31`, und `anwendbar31_fuer_alle` sagt damit nichts. Richtig: Parameter und Satz streichen.
14. `UebergangStichtage.lean:218`: `rueckerstattung33` hat zwei Schalter für dieselbe Tatsache (`verbrauchtBis30062016`, `verwendet`). Richtig: einen Verwendungstag nehmen.
15. Die `decide`-Sätze `abs36_ausnahme10a`, `abs3_fristen` und `abs21bc_grenzen` schreiben die falschen Grenztage aus Befund 2 fest. Mit Befund 2 ändern.

### Klasse 4 (Prosa)

16. `UebergangStichtage.lean:42`: Das Zitat aus RS0133453 bricht vor „wenn sie diese nicht innerhalb einer Frist von 20 Kalenderjahren ab deren Einhebung … verwendet hat oder verwendet“ ab. So liest es sich als sofortige Rückzahlung. Richtig: vollständig zitieren.
17. `UebergangStichtage.lean:52`: „Für die Zeit dazwischen sagt keine der beiden Stellen, was gilt“ ist zu weit (Zusatzfrage 3).
18. Paketbericht: Die Zeile zu `richtwertMietzinsAnwendbar` ist überholt. „Durchgehend nur bei Übereinstimmung als ja/nein“ stimmt wegen Abs 3 nicht.
19. `site/befunde.md:86` (Abschreibung 1 vH) und die Fragen `frage_rueckzahlung_17_jahre`, `frage_nachmieter`, `frage_vor_1955`: ohne sichtbaren Vorbehalt für Bezug vor dem 1. 7. 2000 (Abs 27).

## Zusatzfragen

### 1. § 39 Absatz für Absatz

Grenztage als „letzter alt / erster neu“. „Richtig“ heißt: am Text gelesen, keine Abweichung gefunden.

| Abs | Ereignis | Stichtag, Richtung | Grenztage | Wo | Urteil |
|---|---|---|---|---|---|
| 1, 6, 7 | Anerkennung bei Inkrafttreten | Fiktion | Eingabe | `UebergangBestand` | richtig |
| 2 | Satzungsänderung | 2 Jahre ab 1979 | – | nicht modelliert | berechtigt |
| 3 | Mitteilung | binnen 5 Jahren | 30. 3. 1984 ja, 2. 4. 1984 nein | `verwaltungsvereinigung3` | **falsch** (1, 2) |
| 3a | Mitteilung | binnen 2 Jahren ab 1. 8. 2019 | 31. 7. 2021 ja, 1. 8. offen, 2. 8. nein | `verwaltungsvereinigung3a` | **falsch** am 2. 8. (2) |
| 4 | Vertragstag | vor 1. 1. 1979 | | `ZuverlaessigkeitBezuege` | schon erfasst, nur Zuordnung gesehen |
| 4a | Vertragstag | vor 1. 1. 1994, nur gegen § 26 idF 1993 | – | nicht modelliert | berechtigt; wirkt nicht auf Mieter oder Käufer |
| 5 | Prüfungsverbände | 1 Jahr ab 1979 | – | nicht modelliert | berechtigt |
| 6a | Erklärung | bis 31. 3. 2001 (Samstag) | | `EntziehungAnerkennung` | nur Zuordnung gesehen |
| 6b bis 6f | Geschäftsjahresende (6c) | vor 1. 4. 2001 | 31. 3. / 1. 4. 2001 | `UebergangBestand` | richtig außer 6b (12) |
| 6d | Nachweise | bis 31. 3. 2002 | – | nicht modelliert | berechtigt |
| 8, 11, 12 | Bezug, Bewilligung, Baubeginn | vor Inkrafttreten; Abs 11: Bewilligung nach 31. 12. 1979 | 30. 3. 1979 ja, 31. 3. offen, 1. 1. 1980 nein | `altbau` | richtig, aber nicht angeschlossen (7) |
| 8 Z 2 | Saldo | 31. 12. 1978 | | `saldo1978Anerkannt` | richtig |
| 8 Z 3 | Antragsgegenstand | Altbau | | `BezirksgerichtsVerfahren22` | Bool (7) |
| 9 S 1, 2 | Altbau-Stellplatz | | | `Wiedervermietung` | richtig (Bool) |
| 9 S 3 | Verwendung | bis 1. 1. 1979 | 1. 1. / 2. 1. 1979 | `unberuehrtStellplatzCent` | vertretbar |
| 10 | Grunderwerb | vor 1. 7. 1979 | 30. 6. / 1. 7. 1979 | `Herstellungskosten` | richtig (`none`) |
| 13 | Gläubigerstellung | solange | | `UebergangBestand` | richtig |
| 14 | Baurechtsvertrag | vor 1. 7. 1990 | 30. 6. ja, 1. 7. offen | ebenda | richtig |
| 15 | Ausnahmebewilligungen | unbefristet | – | nicht modelliert | berechtigt (Bestandsschutz für Vereinigungen, kein Mieterrecht) |
| 16 | Anhängigkeit | bei Inkrafttreten | beide Lesarten | `verfahren16` | richtig |
| 17, 17a | Tätigkeit | | | `UebergangBestand` | richtig |
| 18 Z 1 bis 5, 7, 9, 10 | Berechnungstag | ab 1. 3. 1991 (RS0113374) | 28. 2. / 1. 3. 1991 | `UebergangAltbau`, `Wertsicherung` | richtig |
| 18 Z 6 | Verordnungsauftrag | | – | nicht modelliert | berechtigt; wirkt auf Mieter nur über die Verordnung (Eingabe) |
| 18 Z 8 | Prüfung | | | `PflichtenPruefung` | nur Zuordnung gesehen |
| 19 | Einhebung | bis 31. 12. 1993 | 31. 12. / 1. 1. 1994 | `EvbPflicht` | schon erfasst |
| 20 | Anerkennung | am 31. 12. 1993 bzw. 2015 | Eingabe | `fassungPar6` | richtig |
| 21 | Übertragung | nach 31. 12. 2001 | 31. 12. 2001 / 1. 1. 2002 | `paragrafen15Gelten21` | richtig |
| 21a | Förderung | nach 31. 12. 1993; 5 Jahre 1. 9. 1999 bis 30. 6. 2000 | richtig gesetzt | `anspruch21a` | richtig, aber isoliert (5) |
| 21b | Antrag | bis 30. 6. 2002 | 30. 6. / 1. 7. | `preisregel21b` | **falsch** am 1. 7. (2) |
| 21c | Einladung | bis 30. 6. 2002 | 30. 6. ja, 1. 7. offen | | richtig |
| 22 | Geschäftsjahresende | nach 31. 12. 1998 | | `PflichtenPruefung` | nur Zuordnung gesehen |
| 23 S 1, 36 S 1 | Geschäftsjahresbeginn | nach 31. 12. 1997 bzw. 2018 | richtig | `fassung7Abs7` | richtig |
| 23 S 2 | RIS-Anmerkung | | – | nicht modelliert | berechtigt |
| 25 | Dienstverhältnis | vor 1. 7. 2000 | | `Nutzflaechenschluessel` | schon erfasst |
| 26 | Vereinbarung | auch vor 1. 7. 2000 | | `EndabrechnungEinwendungen` | nur Zuordnung gesehen |
| 27 | Bezug | vor 1. 7. 2000; ab 1. 1. 2001 1 vH | 30. 6. / 1. 7. 2000 richtig | `rueckzahlung27` | richtig, aber ältere Funktionen übergehen es (4, 6) |
| 28 | Bilanzausweis | | – | nicht modelliert | berechtigt; wirkt nicht auf Mieter |
| 29 | Auflösung | nach 30. 9. 2006 | nicht gerechnet | nur Annahme | (8) |
| 30 | Fixpreis | | | `GrundsaetzeFixpreisband` | nur Zuordnung gesehen |
| 31 | Begründung WE | vor 1. 1. 2007 | richtig | `anwendbar31`, `Jahresabrechnung` | lit a Frist fehlt (9) |
| 32 | Tag | ab 1. 1. 2016 nein | 31. 12. 2015 / 1. 1. 2016 | `alteWertsicherungAnwendbar32` | richtig |
| 33 | Tag; Einhebung | 1. 7. 2016 bis 31. 12. 2018; bis 30. 6. 2016 | richtig | `betraege2016Weiter33`, `rueckerstattung33` | richtig |
| 34 | Antrag, Angebot | nach 31. 12. 2015 | | `evbAnrechnung` | richtig |
| 35 | Geschäftsjahresbeginn | nach 31. 12. 2015 | richtig | `par10NeuAnwendbar35`, `umstellung35` | richtig |
| 36 S 2 | Anzeige, Baubeginn | 3 Monate; 31. 12. 2020 | 1. 11. offen, 2. 11. nein | `ausnahme10aGreift36` | **falsch** (2) |
| 36 S 3 | Anhängigkeit | 1. 8. 2019 | | `verfahren36` | zu fest (10) |
| 36 S 4, 5; 38 | Antrag, Vertrag | nach 1. 8. 2019 bzw. 1. 7. 2022 | | `Vorkaufsrecht…`, `Mietzins…` | Tags an `evbAnrechnung` falsch (8) |
| 37 | Vertragstag | ab 1. 8. 2019 | | `Eigentum`, `WohnungseigentumPreis`, `ZuverlaessigkeitBezuege` | schon erfasst |
| 39, 40 | Valorisierung | nach Kundmachung | ohne Tag offen | `valorisierung3940` | richtig |

Keine der als nicht modelliert geführten Stellen wirkt nach meinem Lesen heute unmittelbar auf Mieter oder Käufer. Bei Abs 4a, 15 und 28 betrifft ein Rest nur Organe, Angestellte oder die Bauvereinigung.

### 2. Eine Quelle fürs Regime

Kein älteres Modul importiert die neuen Übergangsmodule. Neu importieren sie nur `Fixpreisverfahren` (Stichtage) und untereinander.
- Doppelt oder verschieden gerechnet: Rückzahlung (`anspruch`/`rueckzahlung`/§ 17a gegen `rueckzahlung27`), Anspruch Abs 21a, Altbau (Bool gegen `Wertung`), § 15e Frist (Befund 3).
- Still heutiges Recht für Altverträge: `Finanzierungsbeitrag.rueckzahlung`, `anspruch`, `nachfolgerForderungOk`, `ersetzbarCent`; `Eigentum.anspruch` (Abs 21a); `Mietrecht.anzeigefrist`, `verlustWegenMangel` (Abs 29).
- „Keine geänderten Ergebnisse“ trifft zu (nur Tags und Kommentare in den alten Modulen). Die vorhandenen Fälle (Berger: Bezug 2009) müssen sich nicht ändern. Ändern müssten sich Signaturen bzw. Ergebnisse nach den Befunden 5 und 6 für Altfälle.

### 3. Abs 32 gegen Art 4 Abs 1q

Die Daten stimmen: Abs 32 ab 1. 1. 2016 (laut Art 4 Abs 1q), neue § 13 Abs 6, § 14 Abs 7a, § 14d Abs 2, § 39 Abs 18 ab 1. 7. 2016. Gelesen habe ich die RIS-Fassung vom 31. 12. 2015: § 13 Abs 6 (`NOR40080549`, Richtwert minus 30 vH mit Wertsicherung nach § 5 RichtWG) und § 14d Abs 2 (`NOR40105113`, 1,32 Euro, wertgesichert nach § 16 Abs 6 MRG). Abs 32 schaltet nur diese Wertsicherung ab. Die alten Beträge und Deckel gelten nach Art 4 bis 30. 6. 2016 weiter, eingefroren auf dem Stand vom 31. 12. 2015. Eine Lücke im Recht sehe ich darum nicht, nur ein halbes Jahr ohne Anpassung. Das Modell passt dazu (`alteWertsicherung… = .nein`, `regel 2016 = none`, neue Fassung erst ab 1. 7.). Nur die Prosa ist zu weit (17). Die BGBl.-Kundmachung 157/2015 selbst habe ich nicht gelesen.

### 4. Stammfassung: zwei Tage

Quelle beider ist Art 4 Abs 1 Z 1: 31. 3. 1979, ausgenommen §§ 13, 14, 15, 18, 19, 21, 22 und Art II mit 1. 1. 1980. Das passt zu `Inkrafttreten.stammfassungBeginn`; die neuen Module schreiben die Daten aber selbst hin, statt die Funktion zu rufen. § 39 selbst trat nach der Tabelle am 31. 3. 1979 in Kraft. Für Abs 8 spricht Abs 11 („nach dem 31. Dezember 1979“) systematisch für den 1. 1. 1980, sonst bliebe zwischen den Tagen eine Lücke. `.offen` ist trotzdem vertretbar; das Argument gehört in die Spannungen.

### 5. Abs 36 Satz 3

Wortlaut: „§ 14 Abs. 2 und § 14d Abs. 5, jeweils idF BGBl. I Nr. 85/2019, sind auf alle ab deren Inkrafttreten bereits anhängig gemachten Verfahren anzuwenden.“
- Lesart A (enger Wortlaut): „ab Inkrafttreten … anhängig gemacht“, also die ab 1. 8. 2019 eingebrachten. „bereits“ läuft dann leer.
- Lesart B: ab Inkrafttreten auf alle „bereits anhängigen“, also auch die am 1. 8. 2019 offenen (und spätere nach allgemeinen Regeln).

Später anhängig gemachte sind damit nicht das Problem: Sie stehen nach A wörtlich drin. Zweifelhaft sind die schon anhängigen. Das Modell sollte sagen: ab 1. 8. 2019 eingebracht `.neu`, früher eingebracht und noch offen `.offen` (oder `.neu` nur als benannte Lesart), vorher erledigt `.nichtGeregelt`.

### 6. §§ 8, 15c bis 15e, 17a

- § 8: Abs 2 Z 1 bis 4 und das Verbot richtig. Abs 3 Satz 1 bis 3 und Abs 6 richtig (60. Geburtstag offen ist vorsichtig). Abs 5 Z 1 vierfach konjunktiv, richtig. Verweise Abs 5 Z 2, 3 als Eingabe in Ordnung. Der Vorrang des Abs 4 ist nur als Personenkreis (`imPersonenkreis`) da, `bevorzugungZulaessig` fragt ihn nicht.
- § 15d Abs 2, 3: 6 Monate ja, 7 nein, ohne Feststellung nein, offen bleibt offen; Antrag nach Abs 21b schließt aus. Richtig.
- § 15e Abs 2 richtig; Abs 3 siehe Befund 3; `fristEnde3a`: Rechtskraft 1. 5. + 3 Monate = 1. 8. 2026 (nach 1. 6.), Rechtskraft 1. 1. ergibt 1. 4., das reguläre 1. 6. bleibt. Richtig. § 15c lit b Z 1 bis 3 als Angebotsinhalt nicht modelliert: berechtigt.
- § 17a: 14 000 Euro nach 17 Jahren: Abschreibung 2 380, Rest 11 620 Euro. Ersatz 20 000 wird auf 11 620 begrenzt, 5 000 bleibt 5 000. § 17 Abs 6: 100 000 Euro · 3,5 vH · 1 = 103 500 Euro. Grenzen siehe Befunde 4 und 11.

### 7. §§ 16, 29 der Novellen und Testausnahme

Tags `p16@NOR12162006` und `p29@NOR12162008` sind eindeutig. Die Ausnahme in `verify/test_ris.py` verlangt Mengengleichheit mit genau den zwei genannten Dokumenten je Schlüssel: Ein drittes oder anderes Dokument macht den Test rot, ebenso eine doppelte Nummer. Eng genug. Die umbenannten Tags zeigen auf `NOR40030013` (§ 16 Art 1) und `NOR12154549` (§ 29 Art 1), das passt zur Paketliste.

### 8. Paketbericht

Siehe Befund 18. Außerdem: „Alle Stellen zugeordnet“ stimmt laut Werkzeug, heißt aber wegen der Befunde 8, 9 und 11 nicht „alle gerechnet“. „Eine Regimefunktion `altbau`“ gilt nur innerhalb des neuen Moduls.

### 9. Webseite

In `site/**/*.md` betrifft das WGG nur `befunde.md` und `module.md`. Kein veröffentlichtes Ergebnis ist durch § 39 nachweislich falsch; siehe Befund 19. `frage_vor_1955` (Haus 1954 bezogen): Ob Abs 27 („abweichend von § 17 Abs 1“) auch Häuser vor 1955 erfasst, sagt Abs 5 nicht ausdrücklich; dort gehört ein Vorbehalt hin.

### 10. Häufigste Fehler

Umkehrschluss: 12. `nein` statt offen: 2, 3, 5, 10. Funktion ohne Tatbestand oder stille Voreinstellung: 4, 6, 7, 8. Toter Parameter, Satz ohne Gehalt: 13 (auch `verwendungFuerUmfinanzierung` ist nahezu leer). Zwei Antworten: 3, 4, 5.

## Werkzeuge

- stellen (`WGG/*.lean --streng`): 396/396 Absätze, 922/922 Sätze, 0 Fehler, 0 Warnungen.
- hinweise (sieben Module des Pakets): 0 Fehler, 0 Hinweise; 12 Rechtssatz-Zitate geprüft (die Kürzung aus Befund 16 fällt dort nicht auf).
- mutiere: nicht gelaufen (VM-Last). Laut Paketbericht 850 gültige Mutanten, 14 überlebt, begründet; nicht nachgeprüft.

## Satz für Satz

- § 8: in Ordnung. § 15d: in Ordnung. § 15e: Befund 3. § 17a: Befunde 4, 11. § 39: Tabelle oben.
- §§ 16, 29 der Novellen: Code und Kopfzitate gelesen, in Ordnung.

## Eigene Mutanten

Keine (nichts bauen).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Build, Gate, Mutation. Die als „nur Zuordnung gesehen“ oder „schon erfasst“ markierten Zeilen der Tabelle. BGBl. I Nr. 157/2015 als Kundmachung. Rechtssätze außer RS0133453. Ergänzte Stellen-Tags nur im Diff gesehen.

RIS: zwei Abrufe (§ 13 und § 14d, Fassung 31. 12. 2015), mit Pause. Worktree unverändert (`git status` leer).

## Zahl je Klasse

Klasse 1: 5. Klasse 2: 7. Klasse 3: 3. Klasse 4: 4. Summe 19.

## Behebung

Alle 19 Befunde am Normtext nachgeprüft; alle tragen.

1. `verwaltungsvereinigung3` rechnet beide Stichtage der Stammfassung (`Inkrafttreten.stammfassungBeginn`); wo sie auseinandergehen oder die Mitteilung vor dem Inkrafttreten liegt: offen.
2. Neue Funktion `UebergangBestand.fristBis` über `Regel.zivilrecht.ende`; ob § 903 Satz 3 ABGB trägt, ist bei Abs 3, 3a, 21b, 31 lit a und 36 Satz 2 Lesart (verschobene Tage offen). Baubeginn (Abs 36 Satz 2) und Abs 21c rücken nicht. Für Fristen vor 2000 gilt der Kalender `GmbHG.Uebergang1980.kalender1980`, weil `Datum.toTag` erst ab 2000 zählt.
3. `erklaerungWirksam` nimmt das Fristende aus `fristEnde3a`; ohne Rechtskraft nach dem regulären Ende offen.
4. Eine Regimefunktion `Finanzierungsbeitrag.regime17`, alle fünf Funktionen fragen sie; vor 1955 mit Bezug vor dem 1. 7. 2000 offen (Abs 27 weicht nur von § 17 Abs 1 ab).
5. `Eigentum.litAStand` fragt `anspruch21a` (nach `Eigentum` verschoben); ohne die Angaben offen, wo Abs 21a in Betracht kommt.
6. Bezugstag ist Pflichteingabe; unbekannt: offen bzw. `none`; Abs 27: `Anspruch.nachAbs27`, `rueckzahlung27` mit derselben Regimefunktion.
7. `Entgelt`, `Nutzflaechenschluessel`, `BezirksgerichtsVerfahren22` nehmen die `Wertung` aus `UebergangAltbau.altbau`.
8. Tags abs36/satz4 und abs38 an `VorkaufsrechtDifferenzbetrag`; abs29 an neuer Funktion `Mietrecht.neueFristenAnwendbar29`.
9. `schlussabrechnungRechtzeitig31` rechnet die Frist bis 30. 6. 2007.
10. `verfahren36`: früher eingebracht und noch offen ergibt offen; beide Lesarten in den Spannungen.
11. Im Kopf von `Finanzierungsbeitrag` als nicht modelliert genannt.
12. `par7Abs3Z6aWeiter6b` sagt ohne die Voraussetzungen offen.
13. Parameter `Bestimmung31` und Satz `anwendbar31_fuer_alle` gestrichen.
14. `rueckerstattung33` nimmt den Verwendungstag.
15. Grenztag-Sätze geändert.
16. RS0133453 vollständig zitiert.
17. Spannung zu Abs 32 berichtigt; Abs 11 als systematisches Argument in `UebergangAltbau`.
18. Paketbericht berichtigt.
19. Vorbehalte in `site/befunde.md` und den Fragen.

Zusatzfrage 6: Im Kopf von `Wohnungsvergabe` steht, dass der Vorrang des § 8 Abs 4 nicht an `bevorzugungZulaessig` angeschlossen ist.
