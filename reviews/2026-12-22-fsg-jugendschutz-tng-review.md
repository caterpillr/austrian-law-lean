# Review PR #1257: Ausgehzeiten (Grenzminute), FSG § 30a Abs 4 in Kalendertagen, TNG 2011 gegenüber FAGG und § 3 KSchG

Zweiter Leser. Nur gelesen, nichts geändert, nichts gebaut (kein Gate, keine Mutation, kein `lake`). Normtexte am 22. 12. 2026 im RIS bzw. CELLAR abgerufen. Inoffiziell, keine Rechtsauskunft.

**Zahl je Klasse:** K1: 0 · K2: 2 · K3: 4 · K4: 6

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### 1. FSG: Zwei veröffentlichte Antworten auf dieselbe Frage widersprechen einander
`AustrianLawLean/Fragen/Vormerkungen.lean:15–19` (`frage_zweites_delikt`), `AustrianLawLean/FSG/VormerksystemAllaussagen.lean:20`, gegen `AustrianLawLean/FSG/VormerksystemFenster.lean:80` (`binnenW`) und `Fragen/VormerkungenTage.lean`.

- Die alte Frage lautet „genau 24 Monate später (am selben Tag des Monats)“, das ist der Jahrestag. Antwort dort: **Ja**. Das neue Modul sagt für genau diesen Tag **offen** (`binnenW_offen_gdw`).
- Die alte Antwort sagt, beim 1. 1. 2024 und 31. 1. 2026 sei „tagesgenau nicht entschieden“ und „sicher ist nur: bis 23 Monate ja, ab 25 Monaten nein“. Nach dem neuen Modul ist der 31. 1. 2026 ein klares **Nein** (nach dem Jahrestag 1. 1. 2026, in beiden Lesarten).
- `VormerksystemAllaussagen.lean:20` sagt dasselbe wie die alte Antwort („bei genau 24 Monaten und abweichendem Tag im Monat nicht entschieden“).
- `frage_drittes_delikt` („bis 36 Monate nach dem ersten“) ist am Rand ebenso großzügiger.

Das Grundmodul ist als Monatsraster gekennzeichnet, sein Rechenergebnis ist also kein versteckter Fehler. Die beiden Prosasätze zum abweichenden Tag sind aber nach dem neuen Modul falsch.

Normtext § 30a Abs 4 FSG (`NOR40277414`): „… treten nur dann ein, wenn die die jeweiligen Rechtsfolgen auslösenden Delikte innerhalb von zwei Jahren begangen wurden. Wurde innerhalb dieses zweijährigen Zeitraumes ein zweites Vormerkdelikt begangen, so verlängert sich der Zeitraum auf drei Jahre.“

**Vorschlag:** Das Grundmodul auf Kalendertage umstellen (`Register.fruehere : List Datum`, `NeuesDelikt.datum`, `dritteImFenster`/`zweiteImFenster` als `Wertung` bzw. mit `binnenW`, `Folge` mit offenem Ausgang), statt nur den Unterschied zu beweisen. Betroffen: `VormerksystemAllaussagen`, `Fragen/Vormerkungen`, `Faelle/Verkehrskontrolle`. Dazu eine Zeile in `CORRECTIONS.md`. Mindestlösung in diesem PR: die zwei Prosasätze und die Antwort auf „genau 24 Monate, selber Tag“ angleichen (siehe auch Befund 6), ebenfalls mit `CORRECTIONS.md`.

### 2. Jugendschutz: Die Zuordnung „verbotene Formulierung → Grenzminute an beiden Enden verboten“ trägt der Wortlaut nicht
`AustrianLawLean/Jugendschutz/AusgehzeitenGrenzminute.lean:22–26, 65–75, 184–188`; `Fragen/JugendschutzGrenzminute.lean:14–18`; `site/befunde.md:575`.

Wortlaut im RIS:
- Tirol § 13 (`LTI40042152`): „… dürfen sich Kinder in der Zeit **zwischen** 23 Uhr und 5 Uhr und Jugendliche bis zum vollendeten 16. Lebensjahr in der Zeit zwischen 1 Uhr und 5 Uhr … nicht aufhalten.“
- Kärnten § 8 Abs 1: „für Kinder in der Zeit **von** 23.00 Uhr **bis** 5.00 Uhr … verboten“; ebenso Vorarlberg § 12 („von 23.00 Uhr bis 5.00 Uhr“) und Salzburg § 24 („in der Zeit von 21:00 Uhr bis 05:00 Uhr“).
- Wien § 8: „nur in der Zeit von 5 Uhr bis 23 Uhr … erlaubt“; Oberösterreich § 5: „von 5.00 bis 22.00 Uhr“.

Probleme:
1. Ob ein Verbot oder eine Erlaubnis formuliert ist, sagt nichts darüber, ob die Endpunkte dazugehören. Gerade Tirols „zwischen“ spricht eher dafür, dass 23:00 und 5:00 **nicht** in der Sperrzeit liegen. Das ist das Gegenteil der Zuordnung, und auf Tirol beruhen beide hervorgehobenen Ergebnisse (`wien_tirol_grenzminute`, `ooe_nicht_strenger_als_tirol`).
2. `Grenzminute` setzt Anfang und Ende immer gleich. Die naheliegende halboffene Lesart (Sperre ab 23:00 bis vor 5:00) fehlt. Unter ihr ist 5:00 erlaubt, und „Oberösterreich ist um 5:00 nicht mehr strenger als Tirol“ entfällt.

Die Zuordnung ist als Lesart gekennzeichnet; „die die Formulierung des Landes nahelegt“ ist aber zu stark.

**Vorschlag:** Zuordnung offen lassen (Anfang und Ende als getrennte Parameter oder nur „beide einheitlichen Lesarten und eine gemischte“), den Satz „nach der Formulierung zerfällt …“ als „wenn man die Endpunkte je Land verschieden liest“ formulieren, Tirols „zwischen“ ausdrücklich nennen.

## K3: fehlende Prüfung

### 3. TNG/KSchG: „mindestens 273 Tage“ und `gesamtende` hängen an einer offenen Lesart des § 9
`TNG/Abgrenzung.lean:63 ff, 270, 404`; `site/befunde.md:577`.

§ 9 Abs 2 TNG (`NOR40126622`): „… Nach dem Ablauf von einem Jahr und 14 Tagen ab dem in § 8 Abs. 2 genannten Zeitpunkt kann das Rücktrittsrecht jedoch nicht mehr ausgeübt werden.“

Fehlt auch das Rücktrittsformular (der wahrscheinliche Fall, wenn nichts übergeben wird), gibt `TNG.Ruecktritt.fristende` `offen`: `kumulativ` 3 Monate + 14 Tage, `getrennt` 1 Jahr + 14 Tage. Unter `getrennt` ist die KSchG-Frist gar nicht länger. Beispiel Abschluss 1. 3. 2027: KSchG-Tagesmodell (379 Tage) 14. 3. 2028, TNG `getrennt` 15. 3. 2028 (Kalender: beide 15. 3.). Die Lesart `kumulativ` ist genannt, die Bedingung nicht. `endeFuerVertrag` und `gesamtende` nehmen `tngEnde : Nat`; ein offenes TNG-Ende lässt sich nicht eingeben.

**Vorschlag:** In Kopf und `site/befunde.md` ergänzen: „gilt für 273 Tage nur unter `kumulativ`; fehlt auch das Formular, kann die TNG-Frist nach der anderen Lesart so lang sein wie die KSchG-Frist.“ Besser `gesamtende` mit beiden TNG-Enden rechnen.

### 4. FSG: §§ 41 und 43 nicht gelesen, obwohl sie die Fragen entscheiden
`FSG/VormerksystemFenster.lean:46–47, 224`; `Fragen/VormerkungenTage.lean` (Kopf).

- § 43 Abs 36: In der Fassung BGBl. I Nr. 18/2026 treten „§ 30a Abs. 1 und 3“ mit 1. September 2026 in Kraft. **Abs 4 wurde nicht geändert**; die Beschränkung der Beispiele auf Delikte nach dem 1. 9. 2026 ist dafür nicht nötig.
- § 41 Abs 10: „Die Verlängerung des Zeitraumes auf drei Jahre bei Begehung eines zweiten Vormerkdeliktes gilt erst für Delikte, die ab dem 1. März 2011 begangen wurden. …“
- § 43 Abs 14: „Bestrafungen aufgrund von Delikten, die vor dem 1. Juli 2005 begangen wurden, aber nach dem 1. Juli 2005 rechtskräftig werden, sind im Rahmen des Vormerksystems nicht zu berücksichtigen.“

Kein gezeigtes Ergebnis hängt daran. `z14W` gibt aber für jedes gültige Datum, also auch vor dem 1. 3. 2011, die Verlängerung (der Kopf sagt: keine Aussage über die zeitliche Geltung).

**Vorschlag:** Beide Sätze zitieren, Stichtag 1. 3. 2011 als Annahme oder Eingabe mit Grenztagen (28. 2./1. 3. 2011); „nicht gelesen“ streichen.

### 5. Jugendschutz: `lesartFassung` ist für sechs Länder durch keinen Satz gesichert
`Jugendschutz/AusgehzeitenGrenzminute.lean:186, 206`.
`fassung_standard_gleich_gdw` und `ooe_strenger_als_standard_fassung` gelten für jede Zuordnung. Festgenagelt sind nur Wien, Tirol und (über die Beweise) Oberösterreich. Kärnten, Salzburg, Vorarlberg, Burgenland, Niederösterreich und Steiermark können vertauscht werden, ohne dass etwas bricht (aus dem Text geschlossen, nicht mutiert).
**Vorschlag:** Ein Beispiel `lesartFassung l = …` für alle neun Länder.

### 6. FSG: Die allgemeinen Zählregeln zum Jahrestag sind nicht angeführt
`FSG/VormerksystemFenster.lean:17–21`.
§ 902 Abs 2 ABGB (`NOR12018626`): „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist beginnt …“. § 32 Abs 2 AVG (`NOR12063019`) ebenso („enden mit dem Ablauf desjenigen Tages …“).
Beide schließen den Jahrestag ein (`bisJahrestag`). Das Modul nennt § 902 nur für die Klemmregel, § 32 AVG gar nicht; für `vorJahrestag` gibt es keine angeführte Grundlage. „offen“ ist vertretbar (ein Deliktszeitraum ist keine Frist im Sinn dieser Regeln, eine Entscheidung fand sich nicht), dann muss das Gegenargument aber dastehen.

## K4: Text

### 7. Grenzminuten-Frage: Theorem zeigt nicht „Offen“, Frage ist spitzfindig, Ausnahmen fehlen
`Fragen/JugendschutzGrenzminute.lean:14–18`. Antwort „Offen“, der Satz beweist nur Wien `true`, Tirol `false` in einer Zuordnung. „Um genau 23:00 Uhr“ hilft Eltern kaum. Heimweg und wichtiger bzw. rechtfertigender Grund (Tirol § 13, Wien § 8 Abs 2) stehen nur im Modulkopf, nicht in der Antwort.
**Vorschlag:** Satz über beide Lesarten je Land; Antwort: „Verlass dich nicht auf die Minute, sei vor 23 Uhr daheim; mit Begleitung oder Grund gelten Ausnahmen.“

### 8. Satzname doppelt
`frage_dreizehn_um_2230` steht in `Fragen/JugendschutzAusgehzeiten.lean:17` und `Fragen/JugendschutzGrenzminute.lean:22` (verschiedene Namensräume). CONTRIBUTING: „Satznamen sind im ganzen Projekt eindeutig.“ **Vorschlag:** `frage_grenzminute_um_2230`.

### 9. Verbraucherfrage zur Frist ohne sicheren Weg
`Fragen/Teilzeitnutzung.lean:102–108`. „Offen“ mit dem Datum 15. 6. 2029 kann ein zweites Recht erwarten lassen. **Vorschlag:** „Sicher ist nur der 15. September 2028; bis dahin absenden. Ob danach noch etwas geht, ist offen.“ Auch „vor Verschiebung über freie Tage“ erwähnen.

### 10. Spannung zur Richtlinie: ein Gegenargument fehlt
`TNG/Abgrenzung.lean:99 ff`. Das Formblatt in den Anhängen der Richtlinie (auch Anhang des TNG, § 2 Abs 3) sagt: „Über das Widerrufsrecht hinaus können nationale vertragsrechtliche Bestimmungen dem Verbraucher zusätzliche Rechte verleihen, z. B. das Recht, den Vertrag im Falle einer unterlassenen Information zu beenden.“ Das gehört neben Art 1 Abs 2 lit a in die Spannung.

### 11. Dritte-Delikt-Frage: rechtskräftige Bestrafung fehlt
`Fragen/VormerkungenTage.lean:33–36`. § 7 Abs 3 Z 14: „… rechtskräftig bestraft wird und bereits zwei oder mehrere zu berücksichtigende Eintragungen (§ 30a Abs. 4) vorgemerkt sind“. Die Antwort nennt nur Vormerkung und Berücksichtigung.

### 12. `site/befunde.md` für Laien schwer
Zeilen 575–577: „Monotonie“, „ausgewiesen“, „Monatsraster“, „`12 n`“, „Lesart `kumulativ`“, „Tagesmodell“. **Vorschlag:** in Alltagssprache („außer wenn genau 24 oder 36 Monate dazwischenliegen“).

## Antworten

**1. Jugendschutz.** Wortlaut aller neun Länder gelesen: „von … bis“ in Wien, Burgenland, NÖ, OÖ (bis 24.00), Steiermark (erlaubt) sowie Kärnten, Salzburg, Vorarlberg (verboten), „zwischen“ nur in Tirol. Als Lesart gekennzeichnet, am Text aber nicht vertretbar begründet (Befund 2). Rechtsprechung: begrenzt gesucht (LVwG, Entscheidungstexte, Suchwort ‚Ausgehzeit‘: 9 Treffer; VwGH-Rechtssätze ‚Jugendschutzgesetz‘: 6 Treffer); nach Normzeilen keine zur Grenzminute, Texte nicht gelesen. Allaussagen: Monotonie und „verboten erlaubt nie mehr“ sind Eigenschaften des Modells mit wenig eigenem Rechtsgehalt; `standard_gleichG` und `fassung_standard_gleich_gdw` entfalten die Definition bzw. gelten für jede Zuordnung. Fragen: Befund 7.

**2. FSG.** Fenster 2 und 3 Jahre nachgerechnet: 15. 1. 2027 → 14./15./16. 1. 2029 ja/offen/nein; 29. 2. 2028 → 28. 2. 2030 offen, 1. 3. nein; Z 14 mit 10./15./20. 1. 2030 ja/offen/nein; richtig im Modell. Beginn beim ersten Delikt: für die **Tatzeit** spricht der Text („begangen“, Abs 1: Eintragung „gilt ab dem Zeitpunkt der Deliktsetzung“), nicht Rechtskraft oder Eintragung. Zählregel: Befund 6. Zwei Antworten: ja, Befund 1; Grundmodul auf Kalendertage umstellen.

**3. Übergangsrecht.** FSG: Abs 4 unverändert durch BGBl. I 18/2026; Stichtage 1. 7. 2005 und 1. 3. 2011 (Befund 4). FAGG § 20 Abs 2: Verträge ab 13. 6. 2014; Abs 5: § 1 in der Fassung BGBl. I 59/2026 für Verträge nach dem 30. 9. 2026 (30. 9. alt, 1. 10. neu); Z 9 selbst und § 3 KSchG sind für die Fragen (November 2026, Juni 2028) einschlägig. TNG § 19 Abs 1 und 2: ab 23. 2. 2011, am 22. 2. 2011 noch TNG 1997. Kein gezeigtes Ergebnis hängt daran. Frühere Fassungen von FAGG und KSchG nicht geprüft (im Modul gesagt).

**4. TNG gegenüber FAGG.** „Z 9 erfüllt“ ist für Teilzeitnutzung und Tausch als Anwendung vertretbar (Art 2 Abs 1 lit a, d; Art 2 Abs 2 zur Laufzeit). Kleine Abweichung: TNG § 2 Abs 1 Z 5 „Wohn- oder Beherbergungszwecken“, Richtlinie „Übernachtungsunterkunft“. Nutzungsvergünstigung richtig als Wertung, Vermittlung als Annahme ausgewiesen. § 3 KSchG: Abs 1, 2, 3 Z 1 bis 5 und 5 sind über `hatRuecktrittsrecht` erfasst; Urkunde und Fristen (14 Tage bzw. 12 Monate und 14 Tage, Absenden genügt) stimmen. 273 nachgerechnet: 379 − (höchstens 92 + 14) = 273, erreicht am 1. 6. 2028; nur unter `kumulativ` (Befund 3). Vollharmonisierung (Erwägungsgrund 3) und Art 1 Abs 2 sind in der Spannung und auf der Seite erwähnt. Sicherheit für Verbraucher: Befund 9.

**5.** Kein `nein` statt offen im neuen TNG-Modul gefunden (`rl`, `kschgVerdraengt` ohne Voreinstellung). `hotelVerkauf` nutzt die Voreinstellungen von `Geschaeft` (Ausnahmen `false`), im Sachverhalt der Frage benannt bzw. unauffällig. Definitionssätze sind überwiegend ausgewiesen. Namen: Befund 8.

**6.** `Jugendschutz/Ausgehzeiten` und `TNG/Begriffe` ändern nur Verweise: kein `CORRECTIONS.md` nötig. Die neuen Fragen in `Teilzeitnutzung` ebenso nicht. Nötig wird ein Eintrag durch Befund 1. `FRAGEN_GRUPPE` (2 bzw. 6) passt, `THEMA_GESETZ` braucht keine neuen Gesetze. `site/befunde.md`: Befunde 2, 3, 12.

**7.** `verify/test_ris.py`: 89 Tests OK. `verify/hash_gate.py`: ok. `tools/stellen.py --streng`: 0 Fehler, 0 Warnungen. `tools/zitate.py --offline` (geänderte `.lean`): 1 Meldung in `TNG/Begriffe.lean:72` (RS-Zitat, Zeile vom PR nicht geändert; 4 Dokumente ohne Text im Zwischenspeicher, diese Dateien sind damit offline **nicht** geprüft). `tools/hinweise.py`: 0 Fehler. `verify/kernlogik.py`: ok, 0 harte Verstöße. `tools/module_erzeugen.py --pruefen`: OK. `stand/`: die zitierten Dokumentnummern (FAGG §§ 1, 3, 20; KSchG § 3; TNG §§ 1, 4, 8, 9, 19; FSG § 30a) sind vorhanden. Lokale Pfade in den fünf mitgelieferten Berichten: keine gefunden.

## Definitionen für eine Mutation
`abG`, `bisG`, `zeitG`, `erlaubteZeitG`, `lesartFassung` (Befund 5); `mindex`, `binnen`, `binnenW`, `monatsmodell`, `z14W`; `faggAusgenommen`, `unterFagg`, `tngRuecktrittsrecht`, `kschgRecht`, `kschgLage`, `kschgEnde`, `gesamtende`, `endeFuerVertrag`.

## Nicht geprüft
- Kein Build, kein Gate, keine Mutation; dass die Beweise durchgehen, ist nicht geprüft.
- Entscheidungstexte zum Jugendschutz und zum FSG; Rechtsprechung des EuGH; Literatur und Materialien.
- Die Zahlen der Länder außerhalb der Ausgehzeiten; ob die anderen Module der Länder die zitierte Fassung führen.
- `tools/zitate.py` online; die mitgelieferten Berichte inhaltlich (nur auf lokale Pfade durchsucht).
- FAGG § 3 Wortlaut (nur Verweis), TNG §§ 4 bis 6 inhaltlich.
