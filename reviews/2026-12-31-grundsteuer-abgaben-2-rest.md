# Review: Jagdrechtsabgabe Sbg., Kanalgesetz Stmk., Abgabengesetz Vlbg. (31. 12. 2026)

## 1. Ergebnis
Zahlen, Grenzen und Zitate in „…“ stimmen mit dem Gesetzestext überein, aber § 11 Vlbg. AbgG wird ohne Fahrlässigkeit bejaht, und mehrere Bedingungen und Ausnahmen fehlen.
Pfade relativ zu `AustrianLawLean/`; Fragen = `Fragen/AbgabenKanalJagdVbg.lean`. Schritt 1 entstand nur aus den Gesetzestexten, den Deklarationsnamen und den Fragezeilen.

## 2. Befunde

### Klasse 1
- **K1.1** `VbgAbgG/Strafen.lean:114-121,161-162` `fahrlaessigVerstoss`, `fahrlaessigStrafbar`. § 11 Abs 1: „fahrlässig eine Abgabenverkürzung dadurch bewirkt“. Das Modell hat keine Eingabe für Fahrlässigkeit und gibt ohne Berufsvertreter `.ja`, sobald Pflichtverletzung und Verkürzung vorliegen, auch ohne Verschulden („alle anderen ohne weitere Voraussetzung“). Fix: Parameter `fahrlaessig : Wertung`, mit `und` verknüpfen, Beispiel 162 anpassen.

### Klasse 2
- **K2.1** `VbgAbgG/Strafen.lean:110-121` `hinterziehungVerstoss`, `fahrlaessigVerstoss`. §§ 10, 11 Abs 1: „als abgabepflichtige Person oder bei Wahrnehmung der Angelegenheiten für eine abgabepflichtige Person zu ihrem oder einer anderen Person Vorteil“. Beides fehlt als Eingabe und unter „Nicht modelliert“. Fix: zwei Eingaben.
- **K2.2** `VbgAbgG/Strafen.lean:110,174` `hinterziehungVerstoss`, `hinterziehung_ohne_verkuerzung`. § 10 Abs 4: „Der Versuch ist strafbar.“ Ohne Verkürzung gibt das Modell `.nein`; der Docstring nennt den Versuch nicht (nur „Annahmen“ zum Rahmen). Fix: Ergebnis auf die vollendete Tat benennen oder Versuch als Eingabe.
- **K2.3** `VbgAbgG/Strafen.lean:123-126` `tatbestandAbs12Lita`. § 12 Abs 2: Berufsvertreter bei fahrlässiger Ordnungswidrigkeit „nur dann strafbar, wenn sie ein schweres Verschulden trifft“. Fehlt ganz, auch unter „Nicht modelliert“; die Personenbedingung der lit a („als abgabepflichtige Person oder …“) ebenso. Fix: Eingaben ergänzen oder ausweisen.
- **K2.4** `VbgAbgG/Strafen.lean:116` `fahrlaessigStrafbar`. § 11 Abs 2 gilt nur „in Ausübung ihres Berufes bei der Vertretung oder Beratung in Abgabensachen“. `berufsvertreter` sagt das nicht (eigene Steuer eines Steuerberaters). Fix: Feld benennen/beschreiben.
- **K2.5** `VbgAbgG/Strafen.lean` (Kopf). § 2: Abgaben „mit Ausnahme der Landes- und Gemeindeverwaltungsabgaben samt den dazugehörigen Nebenansprüchen“. Fehlt überall. Fix: unter „Annahmen“ oder als Eingabe.
- **K2.6** `StmkKanalG/Anschluss.lean:113-114,123` `Lage.mehraufwandGemeinde` (auch Befund Z. 41-43, Fragen Z. 47-48). § 4 Abs 3: „von der Gemeinde getragen und Bestandteil der öffentlichen Kanalanlage wird“. Die zweite Bedingung fehlt. Fix: eigenes Feld.
- **K2.7** `StmkKanalG/Anschluss.lean:121` `pflichtRoh`. § 4 Abs 6: „Der Anschlußzwang nach Abs. 1 kann auch an eine private Kanalanlage … ausgesprochen werden.“ Ohne öffentliche Kanalanlage gibt das Modell festes `.nein`; Z. 68-69 führt Abs 6 nur als „Zuordnung der Pflicht“. Fix: private Anlage als Eingabe, sonst `offen`.
- **K2.8** `StmkKanalG/Anschluss.lean:133-135` `regenwasserPflicht`. § 4 Abs 5 Satz 2: „Gleiches gilt für Regenwässer, wenn ihre Versickerung auf dem eigenen Grundstück möglich ist oder sie als Betriebsmittel … Verwendung finden.“ Weder Eingabe noch erwähnt. Fix: eigene Wertung für die Regenwasser-Ausnahme.
- **K2.9** `StmkKanalG/Anschluss.lean:126-131` `anschlussPflicht`. § 4 Abs 5: „Ausnahmen von der Verpflichtung nach Abs. 1“. Das Modell hebt damit auch die Pflicht nach Abs 3 auf, ohne das als Lesart zu nennen. Fix: als Lesart ausweisen oder dort `offen`.
- **K2.10** `StmkKanalG/Anschluss.lean:138-141` `kostenLaengeCm`. Satz 4 spricht vom „Anschlussverpflichteten“; das Modell gibt auch ohne Pflicht (kein Kanal, unbebaut) eine Kostenlänge. Fix: Pflicht voraussetzen oder als Annahme nennen.
- **K2.11** Fragen Z. 40-45 `frage_stmk_kanal_80_meter`. Antwort: Schmutz- „und Regenwässer“ ableiten; der Satz hat `regenKanal := false`, und § 4 Abs 2 sagt: „nur abzuleiten, wenn eine Regenwasser- oder Mischwasserkanalisation vorhanden ist“. Auch die öffentliche Kanalanlage in der Gemeinde fehlt in der Antwort. Fix: beide Bedingungen nennen.
- **K2.12** `SbgJagdrAbgG/Abgabe.lean:95-129`, Fragen Z. 20-28. § 2 Abs 2 Satz 2: „Die Landesregierung kann diese Beträge durch Verordnung … neu festsetzen“. Die Antworten nennen 162 € und 320 € als zu zahlen, ohne Vorbehalt, obwohl eine Verordnung nicht geprüft ist. Fix: „nach den Beträgen des Gesetzestexts, falls keine Verordnung andere festsetzt“.
- **K2.13** `SbgJagdrAbgG/Abgabe.lean:106,119-121` `abgabeCent`. Eigenjagd in der Stadt: Ergeben 0,64 € und 0,32 € beide höchstens 162 € (etwa 50 ha), steht der Betrag fest („jedenfalls aber 162 €“); das Modell gibt `none`. Fix: beide Lesarten rechnen, bei Gleichheit ausgeben.
- **K2.14** `SbgJagdrAbgG/Abgabe.lean:13,165-170` `gemeindeAnteilCent`, `landAnteilCent`. Kopf: „`none` davor“; § 1 Abs 2 gilt in dieser Fassung erst ab 2010 (§ 9 Abs 3), die Funktionen haben keinen Stichtag. Fix: Stichtag ergänzen.

### Klasse 3
- **K3.1** `SbgJagdrAbgG/Abgabe.lean:43`: `abgabeCent_exakt` gibt es nicht. Satz beweisen oder Verweis streichen.
- **K3.2** ebd. Z. 58-59, 66: „nur als Eingabe (Jagdrecht besessen oder gepachtet)“: keine solche Eingabe. „nur die Obergrenze steht im Wortlaut“ (§ 7): falsch, Abs 1 und 2 nennen Tatbestände und Versuch. Z. 44: ungelesen ist eine Verordnung, nicht die Ermächtigung. Z. 140: die Einheit ist Zehntausendstel-Cent.
- **K3.3** `Fragen` Z. 26: Antwort auf „Was zahle ich“ beginnt mit „Ja,“.
- **K3.4** `SbgJagdrAbgG/Abgabe.lean:185,198`: Verschiebung nach § 33 Abs 2 AVG fest verdrahtet, obwohl Abgabensache (im Projekt gibt es die BAO-Variante); am 15. Juli gleiches Ergebnis.
- **K3.5** ebd. `satzCent` / Fragen Z. 30-33: Schritt 1 las den Stadtsatz nach dem Satzbau eher nur für Gemeinschaftsjagden (640 €); `offen` ist als Lesart ausgewiesen und vertretbar, keine Änderung nötig.
- **K3.6** `StmkKanalG/Anschluss.lean:169-172`: „15 m … Pflicht trotz Abstand“ mit `abstandCm := 1500` liegt innerhalb 100 m und prüft Satz 3 nicht. Fix: 15000, „150 m“.
- **K3.7** ebd. Z. 41 und Fragen Z. 48: „nur mit“ / „nur, wenn“, das Gesetz sagt „dann, wenn“, und das Modell gibt `offen` (Schritt 1: nein). „Bauauflage“ (Z. 43) steht nicht im Gesetzestext. Fix: „nur“ streichen.
- **K3.8** Fragen Z. 54-55: „Ich baue … an“, „erschlossenes Baugrundstück“ ist nicht die Bedingung „zusammenhängender Baulandbereich durch einen Kanalstrang erschlossen“; „Wer zahlt …?“ wird mit „Ja, Sie müssen anschließen“ beantwortet.
- **K3.9** `VbgAbgG/Strafen.lean:12,34`: „geben alle Funktionen `none` aus“; die Verstoß- und Tatbestandsfunktionen haben keinen Stichtag. Z. 60: „§ 11 Abs 1 … nicht gerechnet“ widerspricht Z. 114-121.
- **K3.10** ebd. Z. 72: verirrte Wiederholung der Modultabellen-Zeile. Z. 34: die Aussage zur COVID-19-Hemmung ist aus dem gelesenen Text nicht belegt.
- **K3.11** `erklaerungRechtzeitig`, `ordnungswidrigkeitRahmen`, `tatbestandAbs12Lita` haben kein Beispiel; bei `erklaerungRechtzeitig` steht nicht, dass `stichtag` das erste Jahr der Pachtperiode sein muss.

## 3. Schritt 1 gegen Schritt 2
| Frage oder Fall | eigene Antwort | Modell | gleich |
|---|---|---|---|
| Eigenjagd 50 ha (außerhalb Stadt) | 162 € (Verordnung vorbehalten) | 162 € | ja (K2.12) |
| Gemeinschaftsjagd Stadt, 1 000 ha | 320 € | 320 € | ja (K2.12) |
| Eigenjagd Stadt, 1 000 ha | eher 640 €, mehrdeutig | `none` | nein (K3.5) |
| Zahlung 17. 7. 2028 | im Gesetz nicht geregelt | `offen` | ja |
| Stmk 80 m | ja; Regenwasser nur mit Kanalisation | `ja` | Antworttext nein (K2.11) |
| Stmk 100 m / 100,01 m | ja / nach Abs 1 nein | `ja` / `offen` | ja / nein (K3.7) |
| Stmk 150 m, bebaut, erschlossenes Bauland | ja, Kosten bis 100 m | `ja`, 100 m | ja |
| Stmk 300 m, kein Bauland, keine Gemeindeleistung | nach Abs 1 und 3 nein | `offen` | nein (K3.7) |
| Vlbg 40 000 € vorsätzlich | bis 60 000 €, Haft möglich | ebenso | ja |
| Vlbg 20 000 € fahrlässig | keine Haft, bis 20 000 € | ebenso | ja |
| Vlbg Steuerberater | nur bei schwerem Verschulden | `offen` | ja |
| Deckel § 10 / § 11 bei 30 000 € und 60 000 € | 60 000, 30 000 / 60 000, 58 000 € | ebenso | ja |

## 4. Nicht geprüft
RIS, Verordnungen, Rechtsprechung und Materialien (Auftrag: kein Netz); frühere Fassungen (Daten nur nach dem lokalen Fassungsindex); Build, Gate und Mutationstest (Prüfung nur semantisch).

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| K1.1 | `fahrlaessigVerstoss` hat jetzt den Parameter `fahrlaessig : Wertung` (§ 11 Abs 1); Beispiel ohne Verschulden ergänzt (`nein`). |
| K2.1 | Täterkreis (§ 10 Abs 1, § 11 Abs 1) als Tatsache der Eingabe, unter „Nicht modelliert“ ausgewiesen. |
| K2.2 | Versuch (§ 10 Abs 4) nicht gerechnet, ausgewiesen; die Annahme „gleicher Strafrahmen“ gestrichen. |
| K2.3 | § 12 Abs 2 (Berufsvertreter) unter „Nicht modelliert“. |
| K2.4 | Doc von `fahrlaessigStrafbar` nennt die Vertretung in Abgabensachen als Bedingung. |
| K2.5 | § 2 (Abgaben ohne Verwaltungsabgaben) als Annahme ausgewiesen. |
| K2.6 | Zweite Bedingung „Bestandteil der öffentlichen Kanalanlage“ als eigenes Feld `bestandteilKanal`; `pflichtRoh` verlangt beides. |
| K2.7 | Ohne öffentliche Kanalanlage gibt das Modell `offen` (Abs 6, private Anlage), nicht `nein`; Beispiel ergänzt. |
| K2.8 | Regenwasser-Ausnahme (Abs 5 Satz 2) als Eingabe `regenAusnahme` in `regenwasserPflicht`. |
| K2.9 | Ausnahme nach Abs 5 wirkt nur auf die Pflicht nach Abs 1 (innerhalb 100 m oder Bauland); Abs 5a für beide. `ausnahme_hebt_pflicht` mit Hypothese `abstandCm ≤ 10000`. Lesart in „Annahmen“. |
| K2.10 | Kostenlänge nur für Anschlussverpflichtete; Doc nennt die Voraussetzung. |
| K2.11 | Antwort zu 80 m nennt die öffentliche Kanalanlage und die Regenwasser-Bedingung. |
| K2.12 | Antworten zu Jagd-Beträgen mit Verordnungsvorbehalt. |
| K2.13 | Stadt-Salzburg Eigenjagd: beide Lesarten rechnen; bei gleichem Betrag (z. B. 50 ha, Mindestbetrag) steht er fest (`abgabeCent`, Beispiel). Theorem `abgabe_mindest` jetzt für beide Pfade. |
| K2.14 | `gemeindeAnteilFuer` mit Stichtag (vor 2010 `none`); reine Rechnung unverändert. |
| K3.1 | Verweis `abgabeCent_exakt` durch Beispiel `abgabeFuerJahr` ersetzt. |
| K3.2 | „nur als Eingabe“, „nur die Obergrenze“, „Ermächtigung“, „Einheit“ korrigiert. |
| K3.3 | Antwort „Ja, 320 Euro“ zu „Sie zahlen 320 Euro“. |
| K3.4 | § 33 AVG als gewählte Lesart in „Annahmen“, § 108 BAO mit gleichem Ergebnis am 15. Juli. |
| K3.5 | Kein Eingriff; `offen` bleibt als Lesart, nur bei gleichem Betrag steht der Betrag fest (K2.13). |
| K3.6 | Beispiel auf 15 000 cm (150 m) im erschlossenen Bauland geändert. |
| K3.7 | „nur mit“ durch „hängt an“ ersetzt; „Bauauflage“ gestrichen; Befund nennt Abs 6. |
| K3.8 | Frage Steiermark (150 m) neu gefasst: Bauland und zusammenhängender erschlossener Baulandbereich. |
| K3.9 | Aussage „alle Funktionen none“ auf die Rahmenfunktionen eingegrenzt; Widerspruch zu § 11 Abs 1 aufgelöst. |
| K3.10 | Doppelte Modultabellen-Zeile entfernt; Aussage zur COVID-Hemmung als „nicht geprüft“. |
| K3.11 | Beispiele für `ordnungswidrigkeitRahmen`, `tatbestandAbs12Lita`, `erklaerungRechtzeitig` ergänzt. |

Nicht erledigt: RIS-Teile (Rechtsprechung, Verordnungen), siehe `PR.md`.
