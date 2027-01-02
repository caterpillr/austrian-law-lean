# Zweitreview bezuege-laender-buergermeister (p0101-8)

Vorgehen: Antworten zuerst aus dem Gesetzestext, dann Module. Kein Bau, kein RIS-Aufruf, keine Codeänderung.
Alle 8 Fragen decken sich mit dem Text (36/42 v.H.; 80 v.H.; höchstens 6 Monate; 10,59 v.H.; 35/45 v.H.; 114 Monate; 732; 9,80 v.H.).
Geprüft ohne Fund: Stufen NÖ § 15 Abs 1 und OÖ § 2 Abs 2, Tabelle § 10 Abs 1a (alle 30 Werte), Tabelle § 15 Abs 4, Deckel § 15 Abs 5,
§ 17 Abs 3, § 14 Abs 2; die Sätze sind nicht leer. Die Nacharbeit zum ersten Review ist umgesetzt.

Zählung: Klasse 1: 0; Klasse 2: 5; Klasse 3: 3.

## Klasse 2

1. **`NOeLGBezG/Bezug.lean:71-82`** (auch `Pension.lean:76`, `Fragen` `frage_noe_bezug_stufe`).
   Text: § 22 Abs 2 mit § 13 Abs 2 Z 1: nach Erklärung „verringern sich die ihm nach den §§ 3, 4 und 5 gebührenden Bezüge und
   Sonderzahlungen auf zehn Elftel“ (für den Bürgermeister sinngemäß).
   Modell: nirgends genannt; `Pension.lean` nennt § 13 nur als „eigene Sätze“, § 22 Abs 2 gar nicht. `bezugProzent`, `bezugCent`,
   die Frage („Ja“, 36 v.H.) und die Grundlagen für Fortzahlung und Beitrag gelten ohne Vorbehalt.
   Fix: in `## Nicht modelliert`, im Docstring von `bezugCent` und in der Antwort: „ohne Erklärung nach § 22 Abs 2 (sonst zehn Elftel)“.
2. **`NOeLGBezG/Pension.lean:48`** (`anrechnungsbetrag`, Z. 160).
   Text: § 26 Abs 4 Satz 2: „Für jeden bis zum 31. Dezember 2010 in der Funktion als Landes- oder Gemeindeorgan zurückgelegten
   Kalendermonat hat das Land oder die Gemeinde einen Anrechnungsbetrag … bis zum 30. Juni 2012 … zu leisten.“
   Modell: „§ 11 … gilt seit 1. Jänner 2011; davor gibt `anrechnungsbetrag` `none`“, Satz 2 fehlt; der Leser schließt, für frühere Monate sei nichts geschuldet.
   Fix: ein Satz im Geltungsbeginn und unter „Nicht modelliert“.
3. **`NOeLGBezG/Bezug.lean:233-238`** (`fortzahlung`, Parameter `keineGeldleistung`).
   Text: § 6 Abs 2 Z 1 nennt neue Funktionen „nach § 3 Abs. 1“ und vergleichbare; § 6 Abs 1a Satz 3: „Dies gilt in gleicher Weise“
   (Abzug, nicht Wegfall), „wenn … Funktionen nach dem 6. Abschnitt dieses Gesetzes neuerlich ausgeübt werden“.
   Modell: „kein Anspruch auf Geldleistungen aus neuer Funktion …“, `nein` gibt `nichtAnwendbar`. Wer als früherer Bürgermeister
   Gemeinderat wird (so im zitierten LVwG-Fall), verliert nach dieser Beschreibung alles statt nur den Abzug.
   Fix: „neue Funktion nach § 3 Abs 1 oder vergleichbare; Bezüge aus Funktionen des 6. Abschnitts gehören in `abzugCent`“.
4. **`OoeBMBezG/Bezug.lean:69-81`** (§ 4 Abs 2, laufende Entschädigung für Antragsbezieher).
   Text: § 4 Abs 2 Satz 3: „Für die Gewährung einer laufenden Entschädigung (§ 13) sind § 8 und § 9 Abs. 1 des Pensionsgesetzes 1965 …
   sinngemäß anzuwenden.“ (Satz 2: § 7 mit zwölf statt drei Monaten.)
   Modell: § 4 Abs 2 kommt weder in der Rechnung noch unter „Nicht modelliert“ vor; `funktionsdauerReicht`/`laufendeProzent` gelten scheinbar für alle.
   Fix: § 4 Abs 2 Satz 2 und 3 unter „Nicht modelliert“ nennen.
5. **`OoeBMBezG/Pension.lean:167`** (`beitragGemeindeCent`).
   Text: § 29 Abs 1 Satz 2: „Ein allfälliges Ruhen des Anspruches auf den Amtsbezug hat hiebei außer Betracht zu bleiben.“
   Modell: „25 v.H. desselben Betrages“ wie § 6 Abs 1 („dem ihm gebührenden Amtsbezug“); bei Ruhen ist die Grundlage verschieden.
   Fix: Docstring: Eingabe ist Amtsbezug samt Sonderzahlungen ohne Rücksicht auf ein Ruhen, nicht zwingend die des § 6.

## Klasse 3

6. **`NOeLGBezG/Bezug.lean:32`**: „nach einer Option die Regeln des älteren Gesetzes“ ist zu weit. NÖ Gemeinde-Bezügegesetz § 23/§ 24
   Abs 1 (Zwischenspeicher) betrifft die Ruhe- und Versorgungsregeln (§ 22 Abs 3 Z 2); § 24 Abs 8 spricht von den Bezügen „gemäß den §§ 14 und 15“
   dieses Gesetzes (und verringert sie). Fix: „für Ruhe- und Versorgungsbezüge … ; Bezüge nach diesem Gesetz, nach § 24 Abs 8 allenfalls verringert“.
7. **`OoeBMBezG/Bezug.lean:236-242`** (`einmaligeEntschaedigung`): Die Rundung (5½ Jahre = 6) auch für die Sechsjahres-Voraussetzung
   des § 12 Abs 1 („mindestens sechs Jahre ununterbrochen“) ist eine Lesart (der Verweis auf § 13 Abs 3 steht in Abs 3). Fix: als Lesart nennen.
8. Kleines: `NOeLGBezG/Bezug.lean:57` Karenz „auf 50 v.H.“ ohne „oder weniger“; `:203` `statutProzentFestsetzbar` ohne Stichtag, obwohl § 14
   Abs 1 neu erst ab 2024 gilt (§ 26 Abs 6); `OoeBMBezG/Pension.lean:71` § 19 (PG 1965 sinngemäß) fehlt unter „Nicht modelliert“;
   `OoeBMBezG/Bezug.lean:150` § 4 Abs 1 Satz 2 (Partei-, Interessenvertretungsfunktionen sind kein Beruf) fehlt bei `keinAnderer`.

## Erledigung

1. Ausgewiesen („Nicht modelliert“, `bezugCent`, Antwort der Frage): Beträge gelten ohne Erklärung nach § 22 Abs 2.
2. Ausgewiesen (Geltungsbeginn und „Nicht modelliert“ in `NOeLGBezG/Pension.lean`): § 26 Abs 4 Satz 2.
3. Behoben im Docstring von `fortzahlung`: Funktionen des 6. Abschnitts führen nur zum Abzug.
4. Ausgewiesen („Nicht modelliert“): § 4 Abs 2 Satz 2 und 3.
5. Behoben im Docstring von `beitragGemeindeCent`.
6. Behoben: Option betrifft Ruhe- und Versorgungsbezüge.
7. Als Lesart benannt (`einmaligeEntschaedigung`).
8. Behoben (Karenz „oder weniger“, Stichtag bei `statutProzentFestsetzbar`, § 19, § 4 Abs 1 Satz 2).
