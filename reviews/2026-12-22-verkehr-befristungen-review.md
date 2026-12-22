# Review PR #1259: Befristungen im Verkehrsrecht (SeilbG, GütbefG, SchFG)

Zweiter Leser. Gesetzestexte, SeilGV § 4, VO (EG) Nr. 1072/2009 Art 4 und 5 und Rechtsprechung selbst abgefragt (RIS und CELLAR, 22. 12. 2026). Nichts gebaut, nichts geändert. Inoffiziell, keine Rechtsauskunft.

**Ergebnis: K1: 2, K2: 2, K3: 2, K4: 7. In dieser Form nicht mergen.**

## Befunde

### 1. K1: Monatsrechnung gibt an Grenztagen falsche Ergebnisse
`SeilbG/Konzession.lean:113-117, 163-172, 213`, `GuetbefG/Gueltigkeitsdauer.lean:80-81, 109`, `SchFG/Befaehigung.lean:112-124`.

Die Beispiele lesen ‚Monat‘ als Kalendermonat. Das Modell nennt keinen anderen Bezugstag, ein Nutzer muss so umrechnen:

| Norm | Daten | Modell | Richtig (§ 902 Abs 2 ABGB als Zählweise) |
|---|---|---|---|
| § 28 Abs 1 SeilbG | Ablauf 15. 6. 2030, Antrag 20. 6. 2029 | rechtzeitig | verspätet (letzter Tag 15. 6. 2029) |
| § 28 Abs 4 SeilbG | Ablauf 30. 6. 2030, Antrag 1. 6. 2027 | rechtzeitig | zu früh (frühestens 30. 6. 2027) |
| § 28 Abs 3 SeilbG | Ablauf 1. 6. 2030, Entscheidung 20. 12. 2029 | `nichtNachSatz2` | verlängert (Termin war 1. 12. 2029) |
| § 27 Z 2 SeilbG | Fristende 1. 1. 2030, Wiederaufnahme 30. 4. 2030 | keine Entziehung | zu entziehen (Frist bis 1. 4. 2030) |
| §§ 7a Abs 2, 7b Abs 2 GütbefG | ausgestellt 31. 1. 2026, Prüfung 1. 1. 2036 bzw. 2031 | außerhalb der Befristung | innerhalb |
| § 125 Abs 2 SchFG | erster Anlass 1. 1. 2026, zweiter 31. 1. 2031 | ein Jahr | sechs Monate |

Normtext: „spätestens ein Jahr vor Ablauf“, „frühestens drei Jahre vor Ablauf“, „nicht spätestens sechs Monate vor Ablauf“, „nicht binnen drei Monaten nach Ablauf der Einstellungsfrist“, „innerhalb eines Beobachtungszeitraumes von fünf Jahren ab dem ersten Anlassfall“.

Der Modulkopf sagt „tagesgenaue Zählung ist nicht modelliert“. Die Funktionen antworten trotzdem bestimmt statt `offen`.

Vorschlag: auf `Datum` umstellen (wie bei #1257):
- vorwärts `Datum.plusMonate`/`plusJahre`;
- rückwärts (‚spätestens/frühestens vor Ablauf‘) den vorhandenen `Grundlagen/DatumZurueck.monateZurueck` (nicht die beiden privaten `minusMonate`);
- Handlungsfristen mit Wochenende (§ 27 Z 2, § 5 Abs 1a): `Grundlagen/MaterielleFrist.inFrist` (§ 903 ABGB, Art 5 EuFrÜb);
- § 28 Abs 1, 3, 4: ob und wohin ein Termin vor dem Ablauf am Wochenende rückt, `offen` lassen (§§ 32, 33 AVG regeln Fristen im Verfahren; für die rückwärts gerechnete Frist als Lesart kennzeichnen);
- bloßer Zeitablauf (Lizenz, Fahrerbescheinigung, Konzession, Beobachtungszeitraum): keine Wochenendverschiebung.

### 2. K1: `generalrevisionGrundfrist` gibt für bestehende Seilbahnen ein falsches Jahr
`SeilbG/Konzession.lean:266-270`, Frage `frage_seilbahn_generalrevision`.

§ 4 Abs 3 Z 2 SeilGV: „Die erste Generalrevision von allen weiteren Seilbahnen, die gemäß § 49a Abs. 2 SeilbG 2003 binnen sieben Jahren nach Inkrafttreten dieser Verordnung fällig wäre und deren erstmalige Betriebsbewilligung a) bis zum 31. Dezember 1971 erteilt worden ist, hat binnen drei Jahren, b) zwischen dem 1. Jänner 1972 und dem 31. Dezember 1979 erteilt worden ist, hat binnen vier Jahren, …“. Z 3: Die weiteren Fristen zählen ab dem Ablauf der Übergangsfrist.

Beispiel aus LVwG Tirol 14. 9. 2026, LVwG-2026/15/0885-5: Betriebsbewilligung 6. 3. 1974, Generalrevision bis spätestens **1. 11. 2028**. Das Modell liefert 1974 + 40 = 2014 und für die nächste 2044 statt 2058.

Umgekehrt zu spät: § 4 Abs 2 Z 3 (wiederaufgestellt: 30 Jahre) und Z 1 lit a (verlängerte Konzession: „binnen Ablauf der Konzessionsfrist“). Hier sagt die Grundfrist jemandem, er dürfe länger zuwarten. § 4 ändert also Ergebnisse in beide Richtungen.

Die Funktion hat keine Eingabe, an der sie eine bestehende, verlängerte oder wiederaufgestellte Anlage erkennt. Der Vorbehalt im Kopf genügt nicht: Alle vor dem 1. 11. 2024 betriebenen Anlagen fallen unter § 4 Abs 3 oder können darunter fallen.

Vorschlag: § 4 Abs 2 und 3 modellieren, oder `none`/`offen`, wenn die Bewilligung vor dem 1. 11. 2024 liegt oder ein Fall des Abs 2 vorliegen kann.

### 3. K2: § 5 Abs 1a GütbefG: heutiges Zehnjahresintervall für alte Konzessionen
`GuetbefG/Gueltigkeitsdauer.lean:39-42, 145-165`.

Heute: „alle zehn Jahre ab Erteilung der Konzession“. RIS, Fassung 1. 1. 2024 und 1. 1. 2007: „alle **fünf** Jahre ab Erteilung der Konzession“. Die zehn Jahre gelten erst seit BGBl. I Nr. 41/2025 (RIS: in Kraft 25. 7. 2025).

`nachweis_faellig_bis_gdw` behauptet: „Bis zum Monat `t` sind genau so viele Nachweise fällig geworden, wie volle Zehnjahresspannen seit der Erteilung vergangen sind“. Konzession Jänner 2019, `t` = Februar 2025: Modell null, tatsächlich war im Jänner 2024 einer fällig.

‚Nicht modelliert‘ nennt „nicht geprüft“ und nur die Gefahr eines zu frühen Termins, nicht die fehlenden Nachweise.

Vorschlag: Stichtag als Eingabe; Termine vor dem 25. 7. 2025 nach fünf Jahren oder `offen`. Welche Fälligkeit eine alte Konzession nach der Novelle zuerst trifft, als Lesart kennzeichnen (keine Übergangsregel in § 26).

### 4. K2: Die ‚offene‘ Lesart zu § 125 Abs 2 SchFG übergeht Materialien
`SchFG/Befaehigung.lean:28-31, 126-137`, `Fragen/Verkehrsrecht.lean:71-74`, `site/befunde.md:582`.

LVwG Vorarlberg 28. 11. 2023, LVwG-459-1/2023-R1, gibt die Materialien wieder (ErlRV 1161 BlgNR 27. GP): „In Anlehnung an die führerscheinrechtlichen Entzugsbestimmungen in Bezug auf Alkoholdelikte erfolgte die Festlegung eines angemessenen Beobachtungszeitraums (fünf Jahre), nach dessen Verstreichen ein Delikt wieder als Erstdelikt gilt.“

Ein neues „Erstdelikt“ spricht stark dafür, dass mit ihm ein neuer Zeitraum beginnt. Das entscheidet die Lesart nicht zwingend, gehört aber ins Modul. Die Aussage „sagt der Text nicht“ bleibt richtig.

Dieselbe Stelle: „Abs. 2 gibt den Inhalt des § 129 Abs. 4 der geltenden Fassung wieder“. Die Vorgängerregel (Fassung 2021: sechs Monate, ein Jahr, dann unbefristet, ohne Beobachtungszeitraum) bestand also. Ob Anlässe von vor 2022 mitzählen, ist damit eine konkrete Übergangsfrage und sollte unter ‚Nicht modelliert‘ mit § 129 Abs 4 alt genannt werden.

Vorschlag: Materialien zitieren und die Voreinstellung von `neubeginn` entweder begründet `.offen` lassen oder als Lesart auf `.ja` setzen. Befund anpassen. Die Materialien vorher an der ErlRV selbst prüfen (ich habe sie nur aus dem Erkenntnis).

### 5. K3: Landesverwaltungsgerichte nicht abgefragt, zwei einschlägige Entscheidungen fehlen
Modulköpfe `SeilbG:28-41`, `SchFG:15-20`.

- LVwG-459-1/2023-R1 (Vorarlberg): Rechtssatz „§ 125 Abs 2 SchFG ist auch auf Bodensee-Schifferpatente anwendbar. Bei einer Alkoholisierung im Schiffsverkehr geht § 125 Abs 2 SchFG als lex specialis und lex posterior dem § 12.08 BSO vor.“ Im Spruch Aussetzung „ab Zustellung des Bescheides“.
- LVwG-2026/15/0885-5 (Tirol): § 49a SeilbG mit § 4 Abs 3 SeilGV; erstmalige Betriebsbewilligung bei Umbau und Teilung. Ordentliche Revision zugelassen, also möglicherweise beim VwGH offen.

Beim VwGH bestätigt sich die Angabe des Autors: nichts zu den modellierten Fristen.

Vorschlag: beide in die Köpfe aufnehmen.

### 6. K3: `stand/` unvollständig
Es fehlen Bestimmungen, die die Module zitieren oder tragend verwenden:
- SeilbG §§ 120, 121, 122;
- SeilGV (Gesetzesnummer 20012669) §§ 4, 16, 19, als eigene Datei;
- GütbefG §§ 3, 28;
- SchFG §§ 44, 126, 156.

`hash_gate.py` meldet Änderungen daran sonst nie.

### 7. K4: Themenzuordnung der Webseite fehlt
`site/build.py:310-333` (`THEMA_GESETZ`). `SeilbG`, `GuetbefG` und `SchFG` fehlen, die Module landen unter „Weitere“. Der Kommentar dort verlangt den Eintrag. Vorschlag: in Gruppe 6 wie `GelverkG`, `KflG`, `EisbG`.

### 8. K4: ‚Am Jahrestag abgelaufen‘
`GuetbefG/Gueltigkeitsdauer.lean:39-41, 47-48`, `frage_fahrerbescheinigung_abgelaufen`.

§ 902 Abs 2 ABGB: Das Ende einer nach Jahren bestimmten Frist fällt auf den Tag, „welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht“. Danach gilt das Dokument am Jahrestag noch. § 902 spricht von Fristen, die Übertragung auf eine Gültigkeitsdauer ist eine Lesart, liegt aber näher als die gewählte. Die Aussage „das Gesetz sagt dazu nichts“ sollte § 902 nennen. Der Fehler geht zulasten des Inhabers (keine unrechtmäßige Erlaubnis). Vorschlag: Jahrestag `offen` oder gültig.

### 9. K4: § 3 Abs 2a GütbefG verkürzt
`GuetbefG/Gueltigkeitsdauer.lean:37-38, 100-102`. „Dort ist `abgabegrund` falsch“. § 3 Abs 2a Satz 3: „Wird der Konzessionsumfang eingeschränkt, so sind die überzähligen … beglaubigten Abschriften der Gemeinschaftslizenz … unverzüglich bei der Konzessionsbehörde abzugeben.“ Vorschlag: diese Abgabepflicht nennen, sonst liest sich die Ausnahme als „nichts abzugeben“.

### 10. K4: Stichtag der Novelle nicht genannt
`GuetbefG/Gueltigkeitsdauer.lean:18-19, 84-88`. Ohne das Datum weiß niemand, ob `nachNovelle` oder `vorNovelle` gilt. RIS: 25. 7. 2025 (§ 28 Abs 8: mit Ablauf des Kundmachungstages). Vorschlag: nennen, besser `Datum` und das Modell wählt selbst.

### 11. K4: Schifferausweis: Verlängerung und Eingabe
`Fragen/Verkehrsrecht.lean:77-79`, `SchFG/Befaehigung.lean:63-73`. § 10 Abs 3: „innerhalb dieser Frist ist eine zweimalige Verlängerung zulässig“. Nach dem Wortlaut führt auch die Verlängerung nicht über die Frist hinaus. „zunächst … (Verlängerungen sind hier nicht geprüft)“ legt das Gegenteil nahe. Außerdem sagen, dass `befristet m` die ab Ausstellung verbleibende Aufenthaltsdauer ist; wer die Gesamtdauer eingibt, erhält eine zu lange Befristung.

### 12. K4: Beginn der Aussetzung fehlt, auch unter ‚Nicht modelliert‘
`SchFG/Befaehigung.lean:40-52`. § 125 Abs 7: „Bis zu einer Entscheidung der Behörde gilt die Sicherstellung zugleich als Aussetzung“; Abs 10: „Vor Wiederausfolgung … ist das selbstständige Führen … nicht zulässig.“ Vorschlag: beides nennen, damit niemand aus „sechs Monate“ schließt, danach ohne Weiteres fahren zu dürfen. Ebenso in `frage_seilbahn_verlaengerung_spaet` § 28 Abs 3 Satz 3 erwähnen (verspäteter Antrag: gilt bis zur Entscheidung als verlängert).

### 13. K4: `inKraft` ist eine tote Annahme, bei § 28 Abs 3 Satz 2 mit unnötigem `offen`
`SeilbG/Konzession.lean:11-15, 210-212`. Die SeilGV ist seit 1. 11. 2024 in Kraft. § 28 Abs 3 Satz 2 lautet in der Fassung 1. 1. 2018 wortgleich; `false` ergibt dennoch `offen`. Vorschlag: Parameter streichen oder durch das Datum ersetzen. (Bei § 49a ist `none` richtig, die Bestimmung ist neu.)

## Antworten zu den Fragen

**1. SeilbG.** § 25 Abs 2 und § 43 Abs 2 sind nur zitiert.

| Norm | Länge, Beginn | Art | Grenztage | Folge der Versäumung |
|---|---|---|---|---|
| § 28 Abs 1 | 1 Jahr vor Ablauf | Antrag | Befund 1 | zulässig, gilt als verspätet |
| § 28 Abs 4 | frühestens 3 Jahre vor Ablauf | Antrag | Befund 1 | Folge nicht geregelt, richtig offen gelassen |
| § 28 Abs 3 S 2 | 6 Monate vor Ablauf | Entscheidung der Behörde | Befund 1 | kraft Gesetzes ein Jahr länger, außer vom Antragsteller verursacht |
| § 27 Z 2 | 3 Monate ab Ende der Einstellungsfrist | Wiederaufnahme | Befund 1 | Entziehung mit Bescheid, Erlöschen nach § 26 Z 4 |
| § 49a Abs 2 | 40, dann 30 Jahre ab erstmaliger Betriebsbewilligung | Generalrevision abschließen | Befund 2 | Abs 6: Betriebsbewilligung zu entziehen, Erlöschen nach § 26 Z 6 |
| § 26 Z 1 | Konzessionsdauer | Zeitablauf | nicht modelliert | Erlöschen kraft Gesetzes |

- Verlängerungsantrag: zu früh, verspätet und nach Ablauf sind sauber getrennt; später Entscheid bei zu frühem Antrag richtig `offen`. Satz 3 nicht modelliert.
- ‚Auf ein Jahr verlängert‘: ein weiteres Jahr ist richtig („diese [Konzessionsdauer] als auf ein Jahr verlängert“; insgesamt ein Jahr ergibt bei einer laufenden Konzession keinen Sinn).
- Offene Lesart zu § 27 Z 2: vertretbar. Für die Einstellungsfrist spricht die Parallele in § 26 Z 2 („Eine einmalige Verlängerung dieser Frist“, dort die bescheidmäßig festgesetzte). Sie könnte genannt werden.
- Generalrevision: nicht für Schlepplifte. § 4 SeilGV ändert Ergebnisse (Befund 2).

**2. GütbefG.** Lizenz zehn, Fahrerbescheinigung fünf Jahre; vereinbar mit VO 1072/2009 Art 4 Abs 2 („bis zu zehn Jahren“) und Art 5 Abs 7 („höchstens fünf Jahre“). Art 5 Abs 7: Die Bescheinigung „gilt nur, solange die Bedingungen … erfüllt sind“; der Modulkopf verweist insoweit auf § 7b Abs 3, das genügt. Abgabepflicht richtig vorgereiht (Befund 9). Zehnjahresnachweis: Befund 3; `nachweisNoetig true false = offen` ist vertretbar, obwohl „gelten als Überprüfung“ eher für Ersetzung spricht. Jahrestag: Befund 8.

**3. SchFG.** Befristung Fremder: Minimum richtig (Befund 11). Dauer 6/12/24 Monate richtig; ab dem vierten Anlass `nichtGeregelt` richtig. Zusammenzählen über die Ziffern: trägt der Wortlaut, ist gekennzeichnet. Neuer Zeitraum: Befund 4. Beginn: Befund 12. Die Grenzwerte der Z 1 und 2 sind nicht modelliert und genannt.

**4. Monate.** Ja, falsch und zu bestimmt; `Datum` ist für jede Frist nötig. Bausteine je Frist in Befund 1.

**5. Übergangsrecht.**

| Vorschrift | Ereignis, Stichtag | Stand im PR |
|---|---|---|
| § 120 Abs 1 SeilbG | alte Berechtigungen bleiben | genannt |
| § 121 SeilbG | Fristen nach 13. 3. 2020 gehemmt bis 30. 4. 2020, per Verordnung bis 31. 12. 2021 | genannt, ausgenommen; Verordnung nicht geprüft |
| § 122 Abs 4 Z 1, 2 SeilbG | § 28 Abs 4 seit 2018; § 28 Abs 2, 3 und § 49a Abs 1 bis 7 seit 1. 11. 2024 | Befund 13; für § 28 Abs 4 kein Stichtag (alte Anträge bekämen heutiges Recht) |
| § 4 Abs 3 SeilGV | bestehende Anlagen | Befund 2 |
| § 16 SeilGV | anhängige Verfahren nach altem § 28 | genannt |
| § 26 Abs 12 GütbefG | Lizenz vor 25. 7. 2025 behält Datum | modelliert (Befund 10) |
| § 5 Abs 1a GütbefG | früher fünf Jahre | Befund 3 |
| § 44 SchFG | alte Schifferausweise gelten bis Ablauf, keine Verlängerung | genannt |
| § 156 Abs 4 SchFG | §§ 125, 126 gelten sinngemäß für alte Ausweise | genannt |
| § 129 Abs 4 SchFG alt | Anlässe vor 17. 1. 2022 | als Annahme genannt (Befund 4) |

**6. Rechtsprechung.** VwGH, VfGH, LVwG, Justiz je mit Norm (Rechtssätze und `--entscheidungstexte`) und getrennt mit Suchworten abgefragt. VwGH: nichts Einschlägiges, wie angegeben (zu § 28 SeilbG nur Ra 2018/03/0118, Parteistellung). VfGH und Justiz: nichts. LVwG: Befund 5.

**7. Zwölf Fragen.** Verständlich; die Vorbehalte stehen meist dabei.
- `frage_seilbahn_einstellung`: an der Monatsgrenze kann „nein“ falsch sein (Befund 1), sagt dann zu Unrecht, dass zugewartet werden durfte.
- `frage_seilbahn_generalrevision`: als Frage nach der Grundfrist richtig und mit Vorbehalt; die Funktion dahinter führt in Fällen des § 4 SeilGV zu falschem Zuwarten (Befund 2).
- `frage_befaehigung_neubeginn`: Befund 4.
- `frage_schifferausweis_fremde`: Befund 11.
- `frage_fahrerbescheinigung_abgelaufen`: Befund 1 und 8 (zu streng, keine unrechtmäßige Erlaubnis).
- `frage_seilbahn_verlaengerung_spaet`: richtig, Satz 3 fehlt (Befund 12).
- Die übrigen sechs: in Ordnung. Keine Antwort sagt ausdrücklich, jemand dürfe fahren oder betreiben.

**8. Form.** Keine unzulässigen Umkehrschlüsse gefunden; offene Fälle sind `offen`, `nichtGeregelt`, `nachAblauf` oder `datumUnbekannt`. Stille Voreinstellung `.offen` bei `verursacht` und `neubeginn` ist unschädlich. Tote Annahme: Befund 13. Die trivialen Sätze sind als „ausgewiesen“ gekennzeichnet. Tatbestand: Anlass nach § 125 Abs 2 und ‚zeitlich begrenzte Betriebseinstellung‘ sind vorausgesetzt und genannt. Namen: in ihren Namensräumen eindeutig; `einstellungsFolge` gibt es auch in `AerzteG` (anderer Namensraum). Doppelte Bausteine: keine neuen.

**9. Werkzeuge.**
- `verify/test_gesetze.py`: OK (58 Tests), keine Meldung.
- `verify/test_ris.py`: OK (89). `verify/hash_gate.py`: Rückgabe 0, keine Ausgabe.
- `tools/stellen.py --streng`: 0 Fehler, 0 Warnungen.
- `tools/hinweise.py`: 0 Fehler, keine Hinweise zu den geänderten Dateien.
- `verify/kernlogik.py`: 0 harte Verstöße; die 2 Warnungen betreffen andere Gesetze.
- `tools/module_erzeugen.py --pruefen`: OK.
- `tools/zitate.py --offline` auf den vier neuen Lean-Dateien: OK, aber in drei davon fehlen Dokumente im Zwischenspeicher (7, 5, 3) und sind so nicht geprüft. Die Wortlautzitate habe ich gegen die abgerufenen Texte gelesen, ohne Abweichung.
- Lokale Pfade in Berichten und geänderten Dateien: keine gefunden.
- `FRAGEN_GRUPPE` ergänzt; `THEMA_GESETZ` fehlt (Befund 7). `site/befunde.md`: kein Vorwurf an den Gesetzgeber, für Laien knapp verständlich; zu § 125 an Befund 4 anpassen. `stand/`: Befund 6.

## Definitionen, die eine Mutation brauchen

Alle neuen: `verlaengerungsAntrag`, `einstellungsFolge`, `entscheidungSpaetVerlaengert`, `generalrevisionGrundfrist`, `imBefristungszeitraum`, `lizenzStand`, `nachweisFaellig`, `nachweisNoetig`, `schifferausweisFremde`, `stufe`, `schritt`, `nummerMitNeubeginn`, `nummerOhneNeubeginn`, `aussetzungDauer`.

Vermutete Lücken (durch Lesen, nicht ausgeführt):
- `lizenzStand`, Zweig `vorNovelle`: Kein Beispiel hat `t < m`; das Streichen von `m ≤ t` dürfte überleben. Beispiel ergänzen.
- `entscheidungSpaetVerlaengert`: `antrag = .nachAblauf` hat kein Beispiel.
- `nachweisNoetig false true` hat kein Beispiel.

## Nicht geprüft

- Kein Bau, kein Gate, keine Mutation, keine Axiomprüfung; die Beweise sind nur gelesen.
- Webseite nicht gebaut.
- ErlRV 1161 BlgNR 27. GP nicht selbst abgerufen.
- Verordnung nach § 121 Abs 3 SeilbG nicht gesucht.
- LVwG-Treffer zu Gemeinschaftslizenz und Fahrerbescheinigung nur an der Liste angesehen (überwiegend Strafsachen), LVwG-Treffer zu §§ 27, 28 SeilbG nicht im Volltext gelesen.
- Frühere Fassungen des § 5 Abs 1a nur zu zwei Stichtagen; wann die Regel eingeführt wurde, nicht.
- Unionsrecht außer Art 4 und 5 VO 1072/2009 (Grundfassung) nicht.
