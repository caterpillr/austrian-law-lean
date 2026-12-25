# Semantische Gegenprüfung: Parteienförderung Kärnten, Salzburg, Vorarlberg (Ausbau)

Datum: 25. Dezember 2026. Gegenstand: `KtnPFG/Raten`, `KtnPFG/Wahlwerbung`, `SbgPFG/Verwendung`, `SbgPFG/Fraktionen`,
`VbgPFG/Wahl`, `VbgPFG/Sanktionen`, `Fragen/LandesParteienfoerderungAusbau` und die Kopfänderungen in den drei
`Foerderung`-Modulen. Vorgehen: zuerst Gesetzestexte (geltende und frühere Fassungen), Fragen und Signaturen, eigene Antworten
und Grenztage, dann die Modelle. Es wurde nichts an Lean-Dateien geändert.

Ergebnis: keine verdrehte Ungleichung (Klasse 1). Zwei sachliche Fehler (Klasse 2), sechs Funde der Klasse 3, sechs der Klasse 4.

## Klasse 2: Widerspruch zum Rechtstext

### 2.1 § 2 Abs 2 K-PFG: ein im Wahljahr gestellter Antrag gilt im Modell als nicht im Wahljahr gestellt

`KtnPFG/Raten.lean`, `giltImWahljahr` (Zeile 70) und `ktnWahljahrAntrag_grenze` (Zeile 163).

Satz 2 sagt, der Antrag einer neu vertretenen Partei gelte „auch dann“ als im Wahljahr gestellt, wenn er binnen drei Monaten ab
dem Wahltag einlangt. Er erweitert Satz 1 (Jahr der Antragstellung) und ersetzt ihn nicht. Die Funktion prüft nur die drei Monate.
`giltImWahljahr ⟨2023,3,12⟩ ⟨2023,6,13⟩ = .nein`, und der Satz beweist das, obwohl der 13. Juni 2023 im Wahljahr 2023 liegt. Die
Förderung gebührt dann nach Satz 1 für 2023.

Vorschlag: `.ja`, wenn `einlangen.jahr = wahltag.jahr` (und nicht vor dem Wahltag), sonst die Dreimonatsfrist (wie das `.oder` in
`SbgPFG.Foerderung.rechtzeitig`). Grenzbeispiele über den Jahreswechsel (Wahltag im November).

### 2.2 § 5 Abs 3 K-PFG: die Berichtspflicht traf schon seit 2013 nur Landtagsparteien

`KtnPFG/Wahlwerbung.lean`, Kopf (Zeile 27: „Vor der Novelle traf die Berichtspflicht jede Wahlpartei, seither jede
Landtagspartei“), `berichtspflichtig` (Zeile 124) und `ktnBerichtspflicht_geltungsbeginn` (Zeile 190).

„Jede Wahlpartei“ stand in § 5 Abs 3 und 4 nur in der Fassung `LKT40008425` (bis 31. August 2013). Die Fassung `LKT40008809`, die
vom 1. September 2013 bis 19. Oktober 2026 galt, sagt in Abs 3 „Jede Landtagspartei, die an der Wahlwerbung teilgenommen hat“ und
in Abs 4 „durch eine Landtagspartei“ (mit `ris.py --datum 2013-09-01` nachgesehen). Die Novelle LGBl Nr 65/2026 hat hier Abs 1a
eingefügt, den Adressaten aber nicht geändert. Gegenbeispiel: `berichtspflichtig ⟨2023,3,5⟩ true false = true`, richtig ist `false`.
Da das Modell erst am 1. September 2013 beginnt, gehört die Datumsunterscheidung ganz weg (`teilgenommen && landtagspartei`), samt
Satz, Docstring und Kopfsatz.

## Klasse 3: Überzogene oder unvollständige Aussagen

### 3.1 § 4 Abs 5 K-PFG: das Fristende am Wochenende ist fest entschieden

`KtnPFG/Raten.lean`, `anspruchErlischt` (Zeile 151). Die Funktion vergleicht hart mit dem 31. Dezember des Folgejahres. Fällt er
auf ein Wochenende (31. Dezember 2023, 2028), liefert `anspruchErlischt 2022 (some ⟨2024,1,2⟩) … false = some true`. Ob sich das
Ende auf den nächsten Werktag verschiebt, lässt das Modul bei § 2 Abs 4 und § 5 Abs 3 ausdrücklich offen. Hier braucht es dieselbe
Behandlung (`Wertung`), oder eine begründete Lesart im Kopf.

### 3.2 § 4 Abs 5 K-PFG: der Kopf nennt eine Eingabe, die es nicht gibt

`KtnPFG/Raten.lean`, Zeile 41 f.: „das Jahr der Überprüfung ist eine Eingabe“. `anspruchErlischt` hat nur Förderjahr,
Erfüllungstag, Stand und Beanstandungen. Für welches Jahr der Anspruch erlischt, sagt das Ergebnis nicht.

### 3.3 §§ 1a bis 1c PFG Vorarlberg: der Anwendungsbereich fehlt

`VbgPFG/Sanktionen.lean`, `berichtRechtzeitig` (Zeile 75), `beginnZulaessig` (86), `standorteZulaessig` (90). Nach § 1 Abs 1 lit a
gelten die Beschränkungen des 1a. Abschnitts nur, „soweit“ die Parteien Förderungen erhalten oder in der kommenden Periode in
Anspruch nehmen. `VbgPFG/Foerderung` führt das als Eingabe `erfasst`. Die neuen Funktionen nicht, und ihr Kopf nennt auch keine
Annahme: Eine nicht erfasste Partei bekommt `beginnZulaessig = some false`.

### 3.4 § 13 Abs 2 Salzburg: Ausschlussfrist als „Verfahren“ weggelassen

`SbgPFG/Verwendung.lean`, `beitragsberechtigt` (Zeile 189) und `SbgPFG/Foerderung.lean`, „Nicht modelliert“ (Zeile 80). § 13 Abs 2
verlangt den Antrag auf den Wahlwerbungskostenbeitrag „bei sonstigem Anspruchsverlust“ binnen drei Monaten ab dem Wahltag. Das
ist eine Frist mit Rechtsfolge und keine bloße Verfahrensregel. Im Modell ist eine Partei auch bei verspätetem Antrag berechtigt.
Vorschlag: Fristfunktion wie bei den anderen Dreimonatsfristen.

### 3.5 § 9 Abs 2 Salzburg: der Befund sagt mehr als der Satz und widerspricht ihm

`SbgPFG/Fraktionen.lean`, Zeile 48: „Drei Monate und ein Tag nach dem Wahltag verschieben den Beginn“. Beim Wahltag 23. April 2028
ist drei Monate und ein Tag der 24. Juli, und genau dort beweist `sbgBeginn_spaeter_antrag` `none` (offen, weil der 23. ein Sonntag
ist). Verschoben wird erst beim 25. Juli.

### 3.6 Vorarlberg: undatierte Funktionen neben datierten

`VbgPFG/Sanktionen.lean`: `mitgliedsbeitragNennen` (Zeile 106), `spendeAusweisen`, `unternehmenAnfuehren`, `agenturAnfuehren`,
`prueferZulaessig`, `rechenschaftsFrist` (125), `litBGrund`, `litCGrund` (161) und `zuVerrechnen` antworten ohne Stichtag. Der Kopf
sagt aber, die Fassung gelte seit 1. Jänner 2023, und § 14 Abs 3 wendet auf den Bericht für 2022 das alte Recht an. Auch die
dreimonatige Höchstnachfrist in lit c gibt es erst seit 2023. Entweder Stichtag oder Berichtsjahr als Eingabe (`none` davor), oder
die Annahme je Docstring nennen.

## Klasse 4: Kleinere Unschärfen

1. `SbgPFG/Fraktionen.lean`, Zeile 71: Der Docstring von `beginnMonat` sagt, `none` gelte bei einem Wahltag vor dem 13. Juni 2018.
   Der Code prüft die `sitzung` (für die Wahl im April 2018 liefert er ein Ergebnis).
2. `VbgPFG/Foerderung.lean`, Zeile 65 f.: „§ 12 Abs 1 lit d und e …, die nicht modelliert sind“ ist überholt. lit e und der Deckel
   von lit d stehen jetzt in `VbgPFG/Sanktionen.lean`.
3. `SbgPFG/Foerderung.lean`, Zeilen 9 und 38: Der Kopf nennt § 16 als `LSB40030174` und die Aussetzung der Wertsicherung nur für
   2026. `SbgPFG/Verwendung` führt richtig `LSB40032182` mit Abs 11 (2027 und 2028).
4. `VbgPFG/Wahl.lean`, `abrechnung` (Zeile 108): § 5 Abs 4 Satz 2 verlangt die Rückzahlung auch bei weiter geförderten Parteien,
   wenn eine Verrechnung nicht möglich ist. Das ist weder modelliert noch als nicht modelliert genannt.
5. `KtnPFG/Wahlwerbung.lean`, `personenAnrechnung` (Zeile 109): Bei 37 Wahlwerbern mit je mindestens 2 500 Euro hängt die Summe
   nicht davon ab, welche 36 gemeint sind. Das Modell gibt trotzdem `none` (`ktnPersonenwerbung_36`). Die Lücke ist deklariert,
   aber enger als behauptet.
6. `Fragen/LandesParteienfoerderungAusbau.lean`, `ktn_ausscheiden_rate_davor`: Die Antwort behauptet auch, die späteren Raten würden
   nicht gezahlt. Der Satz beweist nur die Rate vom 1. Jänner (der andere Teil steht in `ktnRate_ausscheiden`).

## Geprüft ohne Fund

* Grenzoperatoren: K §§ 4, 5 (Summen, 36 Wahlwerber, Prüfer, 10 000 Euro, Aufrunden), S §§ 6, 7, 11, 12, 14 (500/3 500 offen, ein
  Drittel, 1 %, 10-Cent-Rundung, Staffel), V §§ 1b, 1c, 7, 10b, 12 (21 Tage, 300/50, 3/2, 27/360/370 %, 150/300 Euro, 5/10 %, 10 %).
* Stichtage: S § 5 Abs 2 (11. Juli 2023), S § 4 Abs 2a, Wertsicherungsjahre nach § 16 Abs 7, 10, 11, K Art III LGBl Nr 57/2013,
  V § 14 Abs 4.
* Drei als ohne Rechenregel oder nicht modelliert geführte Bestimmungen neu gelesen: V § 1d und S § 8 ohne Fund, S § 13 siehe 3.4.
* Zitate: `tools/zitate.py` über die sechs neuen Module ohne Beanstandung.
* Rechtsprechung: Das Zitat aus VfGH B 1302/2013 und die Angaben zu LVwG-381-3/2025 (4 340 und 13 020 Euro, Offenlegung an anderer
  Stelle) stimmen mit den Texten überein. Die wiederholte Abfrage ‚Parteienförderungsgesetz Rückzahlung‘ (LVwG,
  Entscheidungstexte) brachte drei Treffer (LVwG-381-2, -381-3, -352-2), nichts Neues.

## Erledigung

Jeder Fund wurde gegen Code und RIS-Text geprüft; alle treffen zu.

| Fund | Erledigung |
|---|---|
| 2.1 | `giltImWahljahr`: ein im Wahljahr einlangender Antrag ist `.ja`, ein in einem früheren Jahr gestellter `.nein`, sonst die Dreimonatsfrist; `ktnWahljahrAntrag_grenze` mit Wahltag im November. |
| 2.2 | Datumsunterscheidung gestrichen; `berichtspflichtig` verlangt Teilnahme und Landtagspartei, vor dem 1. September 2013 `none`; Kopf und Satz berichtigt. |
| 3.1 | `anspruchErlischt` liefert eine `Wertung`; das Ende am freien Tag bleibt offen (Beispiel 31. Dezember 2023). |
| 3.2 | Kopfsatz ersetzt: Das Jahr der Überprüfung rechnet das Modell nicht. |
| 3.3 | Kopf nennt die Annahme, dass die Partei nach § 1 Abs 1 lit a erfasst ist. |
| 3.4 | `beitragsantragRechtzeitig` (§ 13 Abs 2) mit `sbgBeitragsantrag_grenze`; „Nicht modelliert“ berichtigt. |
| 3.5 | Befund an den Satz angeglichen. |
| 3.6 | Die Funktionen haben Stichtag oder Berichtsjahr und geben davor `none`. |
| 4.1 | Docstring berichtigt (erste Sitzung). |
| 4.2 | Kopf berichtigt. |
| 4.3 | Dokumentnummer und Jahre berichtigt. |
| 4.4 | § 5 Abs 4 Satz 2 unter „Nicht modelliert“ bzw. Annahmen genannt. |
| 4.5 | Gezählt werden nur Wahlwerber mit eigenen Ausgaben; `none` erst bei mehr als 36 davon. |
| 4.6 | Frage um die Rate nach dem Wahltag ergänzt. |

Zusätzlich: Die Vermutung im Befund zum Verweis des § 4 Abs 5 S.PartfördG auf „§ 10“ wurde gestrichen.
