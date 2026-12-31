# Review PR 1625: Heeresentschädigung, Anerkennung in Gesundheitsberufen, Servituten Tirol und Vorarlberg

Stand 31. Dezember 2026. Nur gelesen, nichts gebaut, kein Gate, keine Mutation. Inoffiziell, keine Rechtsauskunft.

| Klasse | Zahl | vor dem Merge |
|---|---|---|
| K1 falsches Rechtsergebnis | 1 | 1 |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 1 | 1 |
| K3 fehlende Prüfung | 7 | 1, 2, 3 |
| K4 Text | 6 | keiner zwingend |

## K1

### K1.1 Fehlende Unterlagen ergeben „nein“, obwohl § 8 AuBG für Asylberechtigte und subsidiär Schutzberechtigte Ersatzverfahren vorschreibt
Stellen: `SanG/Nostrifikation.unterlagenVollstaendig`, `MMHmG/Nostrifikation.unterlagenVollstaendig` (mit `reisepassNoetig`), dazu die `unterlagenVollstaendig` in `SanG`-, `MMHmG`- und `MusThG/Anerkennung`.

§ 8 Anerkennungs- und Bewertungsgesetz (NOR40244498): „Im Anwendungsbereich von Bundesgesetzen, die eine Anerkennung oder Bewertung von ausländischen Bildungsabschlüssen oder Berufsqualifikationen regeln, […] gelten für Asylberechtigte, subsidiär Schutzberechtigte und [Vertriebene] folgende besondere Verfahrensbestimmungen, sofern in den Materiengesetzen keine spezielleren und […] nicht nachteiligen Regelungen für diese Verfahren vorgesehen sind: Sind [sie] aus von ihnen aufgrund ihrer Fluchtsituation nicht zu vertretenden Gründen nicht in der Lage, die […] erforderlichen Unterlagen vorzulegen, sind ihre Qualifikationen durch die zuständigen Behörden in geeigneter Weise zu ermitteln […]“.

Beispiel: Eine subsidiär schutzberechtigte Sanitäterin kann die Abschlussurkunde fluchtbedingt nicht vorlegen. `SanG…unterlagenVollstaendig` gibt `nein`. Bei MMHmG geschieht dasselbe ohne bestandene Prüfung, ebenso beim fehlenden Reisepass (`asylGewaehrt = .nein`). Das AuBG kommt im PR nirgends vor.

Vorschlag: Eingabe „schutzberechtigt und Unterlagen fluchtbedingt nicht beschaffbar“; dann `offen` statt `nein` (Ermittlung durch die Behörde), bei den `Bool`-Funktionen auf `Wertung` umstellen. § 8 AuBG im Kopf zitieren, eine Frage dazu. Außerdem unter Spannungen die Verordnung (EU) 2024/1347 Art 30 (Anerkennung von Qualifikationen bei internationalem Schutz) nennen. Von ihr habe ich nur die Fundstelle gesehen, nicht den Wortlaut.

## K2

### K2.1 § 22 HEG: Studienbeginn ab 1. Juli 2016 ergibt „jedenfalls ausgeschlossen“
Stelle: `HEG/Ueberleitung.waisenrenteStudium`, Zweig `!studienbeginn.lt inkrafttreten`.

§ 22: „gebührt die Waisenrente längstens bis zur Vollendung des 27. Lebensjahres nur dann, wenn sie ein ordentliches Studium, das vor dem Inkrafttreten […] begonnen wurde, ernsthaft und zielstrebig […] betreiben.“

* Nach § 15 Abs 1 HEG gilt die übergeleitete Rente als Waisenrente nach dem ASVG, samt ersten Teils und unter Bedachtnahme auf § 1 Abs 7.
* § 252 Abs 2 Z 1 ASVG ist gleich gebaut und gibt Studierenden die Kindeseigenschaft bei Familienbeihilfe oder ernsthaftem Studium, ohne Stichtag.
* Nach der Lesart des Modells bekäme eine 19-jährige Person mit Studienbeginn 2017 gar keine Waisenrente, ein Lehrling im selben Alter schon.
* Die Gegenlesart (§ 22 wahrt nur die alte Regel für laufende Studien, sonst gilt § 252 ASVG) ist nicht ausgeschlossen. Die Materialien wurden nach dem Modulkopf nicht gelesen.

Vorschlag: Für Studienbeginn ab 1. Juli 2016 (bis 27) `offen`, Lesarten in den Kopf und unter Spannungen; Materialien zu BGBl I 162/2015 lesen. `frage_heeresentschaedigung_waise_studium` dann mit „Das ist offen“ beantworten.

## K3

### K3.1 Tirol: falsche Verweise in §§ 38b und 38f bestätigt, aber weder Fehlerseite noch Vermerk im Modul
Bestätigt am RIS-Text und an der Kundmachung LGBl Nr 41/2026 (ausgegeben 22. Mai 2026), Art II. Der Fehler steht schon im Landesgesetzblatt, offenbar aus der Parallelnovelle zum Flurverfassungslandesgesetz (Art I) übernommen. Das Wald- und Weideservitutengesetz hat keine §§ 17a, 17b, 17e.

Vorschlag `site/fehler/tir-wwsg-38b-38f-verweise-17a.md`:
* titel: Tiroler Wald- und Weideservitutengesetz §§ 38b und 38f verweisen auf §§ 17a, 17b und 17e, die es dort nicht gibt
* bestimmung: § 38b Abs 1 und § 38f Abs 4 Wald- und Weideservitutengesetz (Tirol)
* art: Verweis ins Leere
* modul: AustrianLawLean/TirWWSG/Verfahren.lean
* kurz: „§ 38b Abs 1 nennt ‚§ 17a Abs. 2 lit. a bis d‘, § 38f Abs 4 ‚§ 17b Abs. 4‘ und ‚§ 17e‘. Gemeint sind offenbar § 38a Abs 2 lit a bis d, § 38b Abs 4 und § 38e. So steht es schon in LGBl Nr 41/2026, deren Art I im Flurverfassungslandesgesetz gleich gebaute §§ 17a bis 17f hat.“

### K3.2 HEG: keine Stellen-Tags
`HEG/Dienstbeschaedigung.lean` und `HEG/Ueberleitung.lean` haben weder `@key` noch `@nicht-modelliert` (PAKET § 2). `stellen.py` meldet deshalb nichts, die Stellen sind ungeprüft. `HEG/Entschaedigung.lean` hatte schon vorher keine.

### K3.3 § 29 Satz 2 HEG: Meldepflicht für Private fehlt
„Eine gesetzliche Krankenversicherung ist umgehend der Allgemeinen Unfallversicherungsanstalt zu melden.“ Nur als „nicht modelliert“ genannt, ohne Grund. Modellieren und auf die Seite Meldepflichten setzen.

### K3.4 § 23 Abs 4 HEG: Ruhen der Pflege- und Blindenzulage fehlt
Verwiesen wird auf § 29 KOVG 1957 (NOR40035573): Der Anspruch „ruht während einer mit voller Verpflegung verbundenen Heilbehandlung ab dem Tag, der auf den Beginn der Heilbehandlung folgt“, mit Weiterleistung auf Antrag. Das Modul sagt nur, dass die Versehrtenrente nicht ruht. Für Schwerbeschädigte droht eine falsche Entwarnung. Modellieren oder mit Rechtsfolge und Antrag benennen.

### K3.5 Schwache Gründe bei `@nicht-modelliert`
* Vbg § 43 Abs 4 („nicht eigens modelliert“): 14-tägige Veröffentlichung des Planes mit Einwendungen ist eine Frist für betroffene Eigentümer.
* Tir § 38a Abs 4 und Vbg § 43a Abs 2 Satz 2: Die Schwelle bei Änderungen ist rechenbar.

### K3.6 Unionsrecht bei der UVP nicht benannt
Gegen die Feststellung „keine UVP“ (Tir § 48 Abs 4, Vbg § 43g Abs 1) und gegen den Bescheid haben Nachbarn und andere Einzelne der betroffenen Öffentlichkeit kein eigenes Recht aus diesen Absätzen. Dazu gehören Art 11 RL 2011/92/EU und EuGH C-570/13, Gruber (aus Kenntnis genannt, nicht nachgeladen). Unter Spannungen aufnehmen, nicht entscheiden.

### K3.7 Übersichtsseiten: höchstens fünf Zeilen
1. Fristen: Heeresschädigung, Antrag auf Versehrtenrente binnen zwei Jahren nach der Schädigung, sonst erst ab dem Monat nach dem Antrag (§ 1 Abs 7 Satz 4 HEG).
2. Meldepflichten: neue gesetzliche Krankenversicherung bei übergeleiteter Zuteilung umgehend der AUVA melden (§ 29 Satz 2 HEG).
3. Meldepflichten: im Anerkennungsverfahren Änderung von Wohnsitz oder Zustellungsbevollmächtigtem umgehend melden (§ 14a Abs 1 MusThG, § 18 Abs 9 SanG, § 10 Abs 9 MMHmG).
4. Fristen: ausgesetztes Anerkennungsverfahren binnen zwei Jahren fortsetzen, sonst formlose Einstellung (§ 14a Abs 5 MusThG, § 18 Abs 11 SanG, § 10 Abs 11 MMHmG).
5. Fristen: Vorarlberg, Einwendungen zum veröffentlichten Ablösungs- oder Regulierungsplan (14 Tage, § 43 Abs 4).

Strafen und Beträge: keine Zeile nötig. Die vorhandene Zeile zu § 35 Tir WWSG stimmt.

## K4

1. `frage_sanitaeter_bestaetigung`: „dort lässt das Modell die Antwort offen“ spricht über das Modell, dazu 2020 neben 2027. Streichen oder auf „binnen eines Monats“ kürzen.
2. `frage_masseur_reisepass`: fragt nur nach Asyl nach dem Asylgesetz 1997. Heute Asylberechtigte haben meist Asyl nach dem AsylG 2005. Frage darauf stellen („Das ist offen“, mit § 8 AuBG, siehe K1.1).
3. `frage_rezeptgebuehr`: Nächster Schritt fehlt. Den Ersatz erbringt das Bundesamt für Soziales und Behindertenwesen, nicht die AUVA (§ 39 Satz 3, auch nicht modelliert).
4. `frage_einkommen_pension`: Personenkreis fehlt (aus dem HVG übergeleitete Leistung).
5. APneu, „Wahlrecht beim Ausgleich“: Der Befund zu Niveau b ist am Wortlaut haltbar. Ergänzen, dass Art 14 Abs 2 RL 2005/36/EG grundsätzlich die Wahl gibt und Abs 3 Ausnahmen erlaubt. Der andere Befund (ausländische Organisation) hält; § 48 Abs 10 Schlussteil beschränkt die Beschwerde auf unionsrechtlich bedingte Vorschriften.
6. Fragen mit wenig Alltagsnutzen: `frage_vlbg_antrag` (Naturschutzanwalt, eine Amtsstelle) und `frage_lehraufgaben` streichen; `frage_vlbg_gemeinde` ebenfalls entbehrlich. Acht Fragen zur Anerkennung liegen über den 3 bis 6 je Abschnitt. Nützlich: Ausgang und Arztweg (HEG), späte Schadensmeldung, Vorausbezug, Sanitäter-Wahlrecht, Sanitäter-Antragsberechtigung.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `erfasst`, `anerkennung`, `berechtigt`, `anspruchAsvgGeld` | HEG § 1 Abs 1 bis 7 | stimmt |
| `heilbehandlung`, `kostenersatzKrankenversicherung` | § 1 Abs 8 | stimmt (Tag 183 als Lesart) |
| `anmeldungWirksam`, `anzeigepflichtMilitaerkommando`, `niederschriftPflicht` | § 2 | stimmt |
| `zustaendig`, `rentenantragHvg`, `leistungsanweisungAb`, `bundesamtUmfang` | §§ 11, 13, 14, 16 | stimmt |
| `fuenfzigVollendet`, `zusatzrentePruefen` | §§ 18 Abs 3, 19 | stimmt |
| `waisenrenteStudium` | § 22 | Abweichung, K2.1 |
| `neufeststellungZulaessig`, `einstellen`, `kinderzuschussAusgeschlossen` | §§ 23, 24 | stimmt; § 23 Abs 4 fehlt (K3.4) |
| `richtsatzFuer`, `einstellungAbMonat`, `einkommensleistungEinstellen` | §§ 25, 26 | stimmt, Richtsätze Eingaben |
| `kostenbeteiligung`, `hilfsmittelAuva`, `beitragHinterbliebene`, `zuteilungGilt` | §§ 28 bis 30 | stimmt; Satz 2 des § 29 fehlt |
| `sterbegeldZustaendig`, `rezeptgebuehrErsatz`, `renteNach43a`, `nachAnrechnung` | §§ 38, 39, 43a | stimmt |
| `entgegenhaltbarJahre`, `nachOderVorausbezug`, `meldeEnde`, `meldeFolge`, `dachholzVoraus`, `nachforderung` | Tir §§ 33, 35, 36 | stimmt |
| `neuesRecht` | Art III Abs 3 LGBl 41/2026 | stimmt |
| `uvpPflichtig`, `antragEnde`, `entscheidungEnde`, `mindestTage`, `alsZugestellt` | Tir §§ 38a, 38b, 38d, 38f, 43 | stimmt |
| `darfGeltendMachen`, `beschwerdeberechtigt`, `beschwerdeFeststellung`, `hoechststrafeCent` | Tir §§ 48, 56 | stimmt |
| Funktionen in `VlbgSAG/Verfahren` | Vbg §§ 26, 43, 43a bis 43g, 46 | stimmt |
| `wahlrecht`, `anerkennbar`, `ausgleichVorgeschrieben`, `drittlanddiplom`, Fristen, §§ 14b bis 14e | MusThG | stimmt; § 14 Abs 2 stellt alle Drittstaatsangehörigen gleich, eine Eingabe ist nicht nötig |
| `ausgang`, `wahlBeimAntragsteller`, `drittlanddiplom`, Fristen | SanG § 18, MMHmG §§ 10, 40 | stimmt |
| Nostrifikation | SanG §§ 19 bis 21, MMHmG §§ 12, 13 | stimmt zum Materiengesetz; AuBG fehlt (K1.1) |

## Stichprobe aus den mitgelieferten Reviews

Alle sechs stehen im Code: Eingaben `besuchtEinrichtung` und `ordentlichesStudium`; `sonstige` ist `offen` samt `voraussetzungenWeggefallen`; `rezeptgebuehrErsatz` ohne Krankenversicherung `ja`; `einzustellen` gibt bei unmöglicher Reihenfolge `none`; `beteiligungsrecht` mit `ausland`; `dachholzVoraus` ohne feuersichere Ausführung `none`.

## Werkzeuge und stand/

* `stellen.py` und `--streng` (geänderte Module): 0 Fehler. Vor dem Nachladen fehlender Texte in den Zwischenspeicher waren es 162 Fehler „kein Text“.
* `hinweise.py`: 0 Fehler, 1 Hinweis (bestehender Satzname in `MMHmG/Berechtigung`). `zitate.py --offline`: OK, 5 Dokumente ohne Text ungeprüft. `kernlogik.py`: 0 harte Verstöße.
* `vorpruefung.py`: 5 Hinweise; der COVID-Hinweis zu `antragEnde` ist gegenstandslos (erst ab Mai 2026), die Übersichtshinweise sind teils in K3.7.
* `stand/`: keine Einträge verloren (nur umgeordnet), keine künftigen Fassungen, keine Kollision bei Gesetzesnummern oder Kürzeln. Indizes: 67, 82/03, 74, 6630.

## Nicht geprüft

* Materialien zu HEG, AuBG und LGBl 41/2026; Wortlaut der Verordnung (EU) 2024/1347; SanG- und MMHmG-Durchführungsverordnungen; partieller Zugang nach § 18a SanG nur am Modul gelesen.
* HEG § 3, § 26, § 37 (vorher vorhanden). Richtsatzwerte 2026 und 2027 (im PR Eingaben). Beiträge freiwillig Versicherter nach Verordnung (§ 29 Satz 4).
* Rechtsprechung: nur die Volltextsuche Justiz zum HEG nachgeholt (4 Treffer, darunter OLG Linz 12 Rs 78/25i, wie angegeben).
