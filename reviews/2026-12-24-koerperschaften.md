# Seite „Körperschaften und Gesellschaften, die das Gesetz schafft“

Neu: `koerperschaften.html` mit `site/koerperschaften.md`, `site/koerperschaften.json`, `tools/koerperschaften.py`, Prüfung
`verify/koerperschaften_gate.py` samt Selbsttest (in `verify/check_sources.sh`), Menü, Inhaltsverzeichnis und Verweis in
„Über das Projekt“.

## Summen (aus den Daten gerechnet)

| Gruppe | Arten | gezählte Einrichtungen | Arten ohne Zahl |
|---|---|---|---|
| Körperschaften öffentlichen Rechts | 62 | mindestens 2 291 (davon 2 092 Gemeinden) | 17 |
| Anstalten und andere juristische Personen öffentlichen Rechts | 33 | 60 | 0 |
| Stiftungen und Fonds | 39 | mindestens 71 | 2 |
| Gesellschaften, die das Gesetz errichtet | 29 | 29 | 0 |
| Gesellschaften, zu deren Gründung das Gesetz ermächtigt | 19 | 23 | 0 |
| zusammen | 182 | mindestens 2 474 | 19 |

Links je Zeile: 5 mit Lean-Code zur genannten Bestimmung, 48 nur mit Verweis auf unsere Gesetzesseite, 129 ohne beides.
Die Links werden beim Seitenbau aus `stand/` abgeleitet.

## Suchwege und Trefferzahlen

Volltextsuche im RIS, geltendes Recht am 24. 12. 2026, alle Ergebnisseiten; Treffer als Bund/Land:

- Körperschaft öffentlichen Rechts 84/90; des öffentlichen Rechts 85/52; Körperschaften öffentlichen Rechts 99/96; des
  öffentlichen Rechts 144/22; öffentlichen Rechtes 8/26; des öffentlichen Rechtes 17/25; öffentlich-rechtliche
  Körperschaft 6/4; Körperschaft eigener Art 0/0
- Anstalt öffentlichen Rechts 25/18; des öffentlichen Rechts 4/0; öffentlich-rechtliche Anstalt 0/0; Anstalt mit eigener
  Rechtspersönlichkeit 0/0
- Stiftung öffentlichen Rechts 1/0; des öffentlichen Rechts 3/0; Fonds und „eigene Rechtspersönlichkeit“ 26/18; Fonds mit
  eigener Rechtspersönlichkeit 6/58; Fonds öffentlichen Rechts 4/3
- eigene Rechtspersönlichkeit 95/85; juristische Person öffentlichen Rechts 7/1; des öffentlichen Rechts 25/8;
  Dienstleistungsunternehmen des öffentlichen Rechts 1/0; Rechtspersönlichkeit 673/466
- „Gesellschaft mit beschränkter Haftung“ und „errichtet“ 37/2; „ermächtigt“, „Gesellschaft“, „zu gründen“ 32/3; „zu
  errichten“ und GmbH 20/1; Gesellschaft „wird gegründet“ 0/0; Aktiengesellschaft „wird errichtet“ 0/0; Errichtungsgesetz
  55/2; sui generis 10/0; GmbH und „wird ermächtigt“ 24 (ohne Trennung)
- Gesellschaft öffentlichen Rechts 1/0 (Spanische Hofreitschule); des öffentlichen Rechts, öffentlichen Rechtes und
  öffentlich-rechtliche Gesellschaft 0/0

Die Treffer wurden nach Stellen mit Rechtsform, Errichtung oder Gründung ausgezogen und diese gelesen, **nicht jeder
Volltext ganz**. Jedes wörtliche Zitat in den Daten wird beim Erzeugen gegen den Text der Bestimmung geprüft; die
Prüfung im Repo prüft die Zitate nicht gegen das RIS.

**Zweiter Weg: Titelsuche** im geltenden Bundes- und Landesrecht (ganzes Wort, Wortanfang, Wortende, Gesetzesform).
Größte Trefferzahl (Bestimmungen) je Suchwort, Bund/Land: Gesellschaft 388/88, GmbH 501/57, beschränkter Haftung 96/0,
Aktiengesellschaft 56/7, Errichtung 1511/534, Gründung 1164/2, Organisationsgesetz 485/935, Ausgliederung 21/3, Fonds
951/878, Stiftung 117/321, Anstalt 147/1004, Agentur 267/48, Akademie 155/54, Institut 275/295, Verband 239/452, Kammer
574/936. Zusammen 1 592 Gesetze und Verordnungen; 1 171 davon trugen nicht den Namen eines schon zitierten Gesetzes.
Diese wurden nach dem Titel durchgesehen und nur die in Frage kommenden gelesen.

## Grenzfälle und Entscheidung

1. Universitäten: juristische Personen öffentlichen Rechts, nicht „Körperschaft“ (§ 4 UG) → zweite Gruppe.
2. Spanische Hofreitschule: „Gesellschaft öffentlichen Rechts“ → bei den errichteten Gesellschaften, als Ausnahme benannt.
3. Ermächtigung statt Anordnung (etwa Austro Control, Bundesbeschaffung, Nationalparkgesellschaften) → eigene Gruppe.
4. ÖBAG und ABBAG (Umwandlung angeordnet), Austria Wirtschaftsservice (Verschmelzung zur Neugründung) → errichtet.
5. ÖBB-Infrastruktur: angeordnet war die „ÖBB-Infrastruktur Betrieb AG“; heutiger Name mit Hinweis. ÖBB-Traktion nicht
   aufgenommen (Bestand unbestätigt).
6. Rotes Kreuz fehlt: Sein Gesetz spricht von der „anerkannten nationalen Gesellschaft des Roten Kreuzes“ und ihren
   „Zweigvereinen“, errichtet sie aber nicht.
7. Wiener Zeitung, ORF-Beitrags Service, Oesterreichische Nationalbank: Das geltende Gesetz gründet sie nicht → fehlen.
8. Versöhnungs- und Entschädigungsfonds, Agrarkontroll-GmbH, COFAG: Bestand, Rechtsform oder geltende Grundlage
   unbestätigt → fehlen. BIG ist aufgenommen, mit dem Hinweis, dass das geltende Gesetz sie nicht selbst errichtet.
9. Kirchen: Zahl 16 und Körperschaftsstatus aus der Liste des Bundeskanzleramts; wörtlich belegt ist der Status nur für die
   im Islamgesetz und im Israelitengesetz genannten.
10. Wiener Tourismusverband (Rechtspersönlichkeit ohne Bezeichnung der Rechtsform), OÖ-Gesellschaft der Sozialhilfeverbände
    (§ 54 Oö. SHG), Dachverbands-IT (§ 31b ASVG): nicht gezählt.

## Nachbesserung

Neu aufgenommen: Akademie der Wissenschaften (ÖAW-Gesetz; eine Rechtsform nennt es nicht), fünf Bundestheater-Gesellschaften,
Familie & Beruf Management GmbH, Bundespensionskasse AG, Bundesimmobiliengesellschaft, Nationalpark Oö. Kalkalpen GmbH,
Nationalpark Gesäuse GmbH, Gemeinde-Investitionsfonds (Tirol), dazu in bestehenden Zeilen Landes-Feuerwehrverband Tirol,
Steirische Landesjägerschaft und Landessportorganisation Wien. Rechtsanwaltskammern: 9 nach dem Kammertag.

Entfernt: der Landesverband „Burgenland Tourismus“ und die burgenländischen Tourismusverbände. Das Gesetz von 2021 hat die
Verbände aufgelöst und lässt den Landesverband nur bis zu seiner Auflösung bestehen.

Abgelehnt, je mit Grund:

- Burgenland Tourismus GmbH: Das geltende Gesetz setzt sie voraus, ordnet die Gründung aber nicht an.
- Arsenal GmbH: Bestand unbestätigt. Brenner-Basistunnel-AG: Nachfolge nicht geprüft.
- Bundesstraßen-Planungsgesellschaft Wien: alt. Post und Telekom, Postsparkasse, HBI-Bundesholding, Kärntner
  Landesholding: im RIS nur noch Eingangsbestimmung.
- MedAustron: Das Gesetz erlaubt nur die Übernahme von Anteilen. Marchfeldschlösser: keine Gründung.
- IQS: Institut des Bundes, nur Eingangsbestimmung. Agentur für Passagier- und Fahrgastrechte: keine eigene
  Rechtspersönlichkeit genannt.
- Hilfsfonds für Katastrophenfälle im Ausland, Jungfamilienfonds, Zukunftsfonds Steiermark: ausdrücklich ohne eigene
  Rechtspersönlichkeit. Steirischer Wissenschafts- und Forschungslandesfonds: keine genannt.
- Gesundheitsreform-, Hospiz- und Palliativ-, Wald-, Krankenkassen-Strukturfonds: keine eigene Rechtspersönlichkeit.
- Umwelt- und Wasserwirtschaftsfonds, Ehrengaben- und Hilfsfonds, NÖ Akademie für Umwelt und Energie, NÖ
  Umweltschutzanstalt: Bestand unbestätigt.
- Kärntner Ausgleichszahlungs-Fonds: nur Ermächtigung zur Umwandlung. Kärntner Sondervermögen: aufgelöst.
- Vorarlberger Landesbank-Holding: nur Haftung. Salzburger Umwelt- und Landmaschinenfonds: aufgehoben.
- Wasserleitungs- und Pflegeverbände: in der Zeile der Gemeindeverbände enthalten.
- Fonds Soziales Wien, Tiroler Landestheater, Gesundheitsholding OÖ: in den gelesenen Stellen keine Errichtung durch
  Gesetz. Tiroler Zukunftsstiftung: umgewandelt.
- Vorarlberger Jägerschaft: nach dem Jagdgesetz ein Verein. Burgenländischer Landesjagdverband: aufgelöst.

## Vollständigkeit der Länderzeilen

„Mindestens“ steht bei Landarbeiterkammern, Fischerei-, Sport-, Schilehrer- und Bergführerverbänden, Berg- und
Naturwachten, Tierseuchen- und Patientenentschädigungsfonds und den „weiteren Fonds“. Ohne den Zusatz: Landes-Feuerwehrverbände
(8; in Wien keiner im Gesetz gefunden) und Jägerschaften (7). Für eine Landarbeiterkammer in Vorarlberg, die der
Landarbeiterkammertag anführt, wurde im RIS keine Grundlage gefunden.

## Zahlen und Adressen

- Gemeinden 2 092: Statistik Austria, „Regionale Gliederungen“, erstellt am 29. 6. 2026, abgerufen am 24. 12. 2026.
- Kirchen und Religionsgesellschaften 16: Bundeskanzleramt, Kultusamt, abgerufen am 24. 12. 2026.
- Rechtsanwaltskammern 9: Österreichischer Rechtsanwaltskammertag, abgerufen am 24. 12. 2026.
- Nachgetragen am 24. 12. 2026: Webadressen der Bundesländer, Wirtschaftskammern, Ziviltechnikerkammern, Universitäten, der meisten
  Kirchen und einzelner Fonds und Anstalten (67). Jede wurde einmal abgerufen; ÖAW und Belvedere wiesen den automatischen Abruf mit 403 ab,
  die Universität Klagenfurt zeigte nur eine Zugangsprüfung. Nicht eindeutig zuzuordnende Adressen fehlen weiterhin.
- Webadressen (Einrichtungen und Mitglieder, letztere über die Seiten der Dachverbände) wurden am 24. 12. 2026 abgerufen
  und antworteten. Ohne Adresse, wo die Seite nicht erreichbar oder die Zugehörigkeit nicht klar war (etwa ÖAW,
  Belvedere, BUAK, die Wirtschaftskammern der Länder, die Ärztekammer für Vorarlberg).

## Nicht geprüft

- Bau der Webseite, Link- und Seitengrößenprüfung und Sichtprüfung: siehe Abschnitt „Gate“.
  Geprüft: Erzeugen der Seitendaten (`site/build.py --daten`), `verify/check_sources.sh --ohne-tests`, die Prüfung der
  Seite und die Selbsttests.
- Landesrecht ist sicher unvollständig. Ob ältere Gesetze, die noch im RIS stehen, durch neuere überholt sind, wurde nur
  dort geprüft, wo es auffiel.
- Bestand einzelner Einrichtungen wurde am Gesetzestext geprüft, nicht im Firmenbuch.

## Gate

Volles Gate am 24. Dezember 2026 auf `effad696c`: alle Spalten 0, auch die Negativkontrollen. Sichtprüfung im Browser am Rechner und in Handybreite.
