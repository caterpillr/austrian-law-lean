# Gegenlesung: Landes-Heimrecht (K-HG, THPG, WWPG)

Inoffiziell, keine Rechtsauskunft.

Dritte, unabhängige Lesung durch einen KI-Agenten (Claude) ohne Kenntnis der früheren Reviews: Wortlaut der zwölf Bestimmungen
gegen die neuen Module, nach `.agents/skills/semantische-pruefung/SKILL.md`, ohne Build. Ergebnis: keine Klasse 1, drei
Klasse 2, sieben Klasse 3.

## Klasse 2

1. **`KtnHG.Anwendungsbereich.kleinheim` (§ 16 Abs 2a K-HG):** Der Nebensatz ‚die nicht überwiegend der Betreuung und Hilfe
   bedürfen und nicht Angehörige … sind‘ kann die gezählten Personen beschreiben. Das Modell zählte alle und lehnte bei einem
   einzigen Angehörigen fest ab (vier Untergebrachte, davon die Mutter des Bewilligungswerbers).
2. **`Fragen.frage_thpg_drei`:** ‚Gilt für uns das THPG? Nein‘ geht zu weit; § 2 Abs 1 THPG begrenzt nur das erste Hauptstück.
3. **`WrWWPG.Anzeige.betriebDarf` (§ 22 Abs 7 WWPG):** Die Erklärung vor Ablauf der Frist ist ein eigener Grund der Erlaubnis;
   dass eine Untersagung vorgeht, stand fest im Code, ohne als Lesart genannt zu sein.

## Klasse 3

1. `verlaengerungZulaessig`: ‚vor ihrem Ablauf‘ kann den Antrag oder die Verlängerung meinen; eine kürzere neue Frist galt als
   Verlängerung.
2. `merkmaleErfuellt`: `nein` heißt nur, dass ohne Auflagen keine Erteilungspflicht folgt.
3. `Heimrecht.Rueckfrist.rechtzeitig`: Der Samstag zählt rückwärts als Werktag, ohne dass das Modul es sagte.
4. `Betrieb.nichtGeregelt`: ‚der Text sagt nichts‘ gilt nur für § 22 Abs 7; Abs 1 verlangt die Anzeige drei Monate vorher.
5. `WrWWPG.Anwendungsbereich.gilt`: ob bei einer angeschlossenen Pflegestation die Station oder das Heim gezählt wird, ist nicht gesagt.
6. Feld `covidErsatz`: Zweck und Dauer der Pandemie (§ 2 Abs 3 Z 6 WWPG) fehlten.
7. `strafbarEinstellung`: Der Hauptfall, gar keine Anzeige, ließ sich nicht eingeben; die Schriftform fehlte.

## Erledigung

Alle Funde sind eingearbeitet.

* Klasse 2.1: `kleinheim` nimmt die Zahl der Personen und die Zahl der Ausgenommenen; wo die Zählweisen auseinandergehen, ist
  die Antwort offen (`kleinheim_zaehlung_offen`).
* Klasse 2.2: Frage und Antwort nennen das erste Hauptstück.
* Klasse 2.3: Erklärung und Untersagung zusammen geben offen (`erklaerung_und_untersagung_offen`, Annahme 4).
* Klasse 3.1: Neuer Eingang `bescheid`; vor Ablauf beantragt und danach gewährt ist offen; `neu` muss nach `alt` liegen.
* Klasse 3.2, 3.4, 3.5, 3.6: Doc-Kommentare und Annahmen ergänzt.
* Klasse 3.3: In `Heimrecht/Rueckfrist` steht jetzt, dass der Samstag rückwärts stehen bleibt (`Grundlagen/Fristende`, Annahme 8).
  Am Ergebnis ändert sich nichts.
* Klasse 3.7: `strafbarEinstellung` nimmt `Option Datum` (`none`: keine schriftliche Anzeige); die Schriftform steht als Annahme
  in `Heimrecht/Rueckfrist`.
