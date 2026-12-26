# Review: Steiermärkisches Leichenbestattungsgesetz 2010, Gräber, Totenbeschau und Strafen

Gegenstand: `StmkLBG/Grab.lean`, `StmkLBG/Totenbeschau.lean`, `StmkLBG/Strafen.lean` und die steirischen Fragen in
`Fragen/BestattungGrabStmkKtn.lean`. Geprüft gegen die gespeicherten RIS-Texte (Fassung 25. Dezember 2026) nach
`.agents/skills/semantische-pruefung/SKILL.md`; die Antworten und Grenztage wurden vor dem Lesen der Modelle überlegt.

Klassen: 1 = falsches Rechtsergebnis, 2 = Widerspruch oder unehrlicher Ergebnistyp, 3 = fehlende Prüfung, 4 = Text.

## Klasse 1

### 1.1 `obduktionZulaessig`: in der öffentlichen Krankenanstalt „zulässig“ ohne Zustimmung und ohne Anlass

§ 12 Abs 2 Satz 2 StLBG sagt nur, dass sein Zustimmungserfordernis für Obduktionen in öffentlichen Krankenanstalten
nicht gilt. Er erlaubt sie damit nicht. `obduktionZulaessig … false true false false` liefert trotzdem `some true`
(auch als Beispiel festgehalten). § 25 Abs 1 und 2 KAKuG (`NOR40112684`, Grundsatzbestimmung) verlangt dort eine
behördliche Anordnung, ein öffentliches oder wissenschaftliches Interesse oder sonst die Zustimmung (des Verstorbenen
bzw. der nächsten Angehörigen).

Vorschlag: Ergebnistyp `Wertung`; `oeffentlicheAnstalt` ohne Verfügung, Zustimmung und Anordnung ergibt `.offen`
(das StLBG regelt den Fall nicht). Beispiel und Docstring anpassen, Verweis auf das Krankenanstaltenrecht.

### 1.2 `entfernungZulaessig`, `lageAenderungZulaessig`: Verbot bei Verdacht ohne Ende

§ 6 Abs 2 bindet „bis zur Durchführung der behördlichen Erhebungen“. Die Funktionen kennen nur `verdacht`. Sind die
Erhebungen abgeschlossen, die Totenbeschau aber noch nicht durchgeführt, gilt wieder Abs 1 (Zustimmung, keine Zweifel,
unzweckmäßig). Das Modell antwortet dennoch `nein`.

Vorschlag: Parameter `erhebungenDurchgefuehrt` (Abs 2 nur bei `verdacht && !erhebungenDurchgefuehrt`), dazu ein
Beispiel und angepasster Docstring von `verdacht_nur_notfall_stmk`.

## Klasse 2

### 2.1 `aufbahrungZulaessig`: „Ja“ aus bloß notwendigen Bedingungen

§ 18: außerhalb der Halle „ausnahmsweise und nur mit Zustimmung …, wenn“. `.haus false`, `.andererOrt` und
`.sterbehausAbschied` über zwölf Stunden geben `.ja`, sobald die notwendigen Bedingungen erfüllt sind. „Ausnahmsweise“
wird laut Kopf nicht gerechnet. An den anderen Stellen (`privatstaette`, `enterdigung`) sagt das Modul in derselben Lage
`moeglich`.

Vorschlag: zusätzliche Wertung `ausnahme` (Voreinstellung `.offen`) in die Konjunktion nehmen, Beispiele anpassen.

### 2.2 `vergrabenVerstreuenZulaessig`: genehmigte Anlage genügt

§ 24 Abs 5: „nur in dafür genehmigten Bestattungsanlagen zulässig“. Die Funktion gibt für `genehmigteAnlage = true`
`some true`. Die Anlage ist notwendig, nicht hinreichend (etwa § 17 Abs 1, Wille der verstorbenen Person).

Vorschlag: `some .nein` ohne Anlage, sonst `.offen` (oder Name und Ergebnistyp, die nur die Ortsvoraussetzung nennen).

## Klasse 3

### 3.1 `uebertragungGenehmigt`, `verwahrungEndet`: Ereignis vor dem Gesetz

Beide prüfen nur den Stichtag gegen `inKraft`. Eine Anzeige oder Auflassung von 2009 (altes Gesetz von 1992) wird mit
dem Gesetz 2010 beantwortet. Vorschlag: auch `anzeige` bzw. `auflassung` vor dem 17. September 2010 ergibt `none`
(oder `.offen` mit Lesart im Kopf).

## Klasse 4

1. Kopf `Grab.lean`, „Nicht modelliert“: nennt „§ 24 Abs 2“, `vermischenZulaessig` rechnet Abs 2 aber
   (`nurLeichenteile`). Abs 2 streichen; § 24 Abs 1 (Urne, Kennzeichnung, verrottbares Material) und die Auflagen nach
   Abs 3 letzter Satz dort nennen.
2. Kopf `Grab.lean`, „Geltungsbeginn“: „die Vorfassung des § 35 mit drei Jahren war am 1. Juni 2025 in Kraft“ ist
   unverständlich. Besser: „galt vom 1. Jänner 2014 bis 26. Februar 2026“.
3. Kopf `Grab.lean`, Befund `halle_seit_2026_keine_fiktion`: „kein Genehmigungsverfahren mehr, nur die Anzeige“ geht
   weiter als § 40 Abs 4 („unbeschadet sonstiger gesetzlicher Erfordernisse“, Obduktionsraum ausgenommen). Ergänzen:
   „nach § 40 Abs 4“.
4. Sätze, die nur eine Definition entfalten, stehen als Befund oder Schlüsselsatz ohne Hinweis: `subsidiaer`,
   `ausserhalb_ohne_bewilligung_offen`, `frist_nicht_im_katalog`, `siedlung_nie_hausaufbahrung`, `kind_ohne_ausschluss`,
   `verdacht_nur_notfall_stmk` (Beweis `rfl`, steht in der Modultabelle). Im Docstring als ausgewiesen kennzeichnen,
   den `rfl`-Satz aus der Modultabelle nehmen.
5. `frage_stmk_fiktion` gibt es auch in `Fragen/LandesVeranstaltungen.lean` und `Fragen/Rettungsdienst3.lean`.
   Umbenennen, etwa `frage_stmk_urnenfiktion`.
6. `frage_stmk_eigengrund`: „Ist … klar, dass …?“ mit Antwort „Offen“ ist schief. Besser: „Wird in der Steiermark
   bestraft, wer … ?“ Zum letzten Satz (Urne) gehört „sofern nicht gerichtlich strafbar“.
7. `frage_stmk_aufbahrung`: Die zwölf Stunden gelten nur für das Belassen im Sterbehaus. „Zu Hause“ ist nur dann das
   Sterbehaus, wenn die Mutter dort gestorben ist; das als Annahme nennen.
8. `Transportart.urneOderGebeine`: Die Ausnahme gilt nur für Gebeine, die frei von organischen Verwesungsprodukten sind;
   am Konstruktor nennen.

## Ohne Befund

Grenzwerte der Erddeckung, 28 Tage der Vertretung, 72 Stunden, Enterdigung, § 8, § 9 mit § 13 Abs 3, § 25 Abs 2,
§ 35 (Übergang auf sieben Jahre), § 41 (Frist, Verlängerung, Zustellung, Aufbahrungshalle), Strafrahmen und
Subsidiarität nach § 22 Abs 1 VStG, Z 8 als `offen`. Stichprobe der als wirkungslos eingestuften §§ 1, 2, 31, 36, 44:
kein Einfluss auf ein Ergebnis. Eine Rechtsprechungsabfrage wiederholt (Lvwg, „Leichenbestattungsgesetz Steiermark“):
ebenfalls kein Treffer. `tools/stellen.py --streng` prüft die Module nicht (keine Stellen-Tags). Kein Build ausgeführt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Obduktion) | umbenannt in `zustimmungserfordernisErfuellt`: sagt nur etwas über § 12 Abs 2 Satz 2; öffentliche Krankenanstalten unter „Nicht modelliert“ |
| 2 (Erhebungen) | Eingabe `erhebungenDurchgefuehrt` in `entfernungZulaessig` und `lageAenderungZulaessig`, mit Beispielen |
| 3 (ausnahmsweise) | eigene Wertung `ausnahme` in `aufbahrungZulaessig` |
| 4 (Verstreuen) | `vergrabenVerstreuenZulaessig`: ohne Anlage `nein`, sonst `offen` |
| 5 (Altfälle) | `uebertragungGenehmigt` und `verwahrungEndet`: `none` für Anzeigen bzw. Auflassungen vor dem Inkrafttreten |
| 6 bis 8 | Kopftexte berichtigt |
| 9 | Entfaltungssätze als ausgewiesen gekennzeichnet; `verdacht_nur_notfall_stmk` aus der Modultabelle entfernt |
| 10 bis 13 | Fragename `frage_stmk_urnenfiktion`, Fragetexte und Konstruktorkommentar berichtigt |
