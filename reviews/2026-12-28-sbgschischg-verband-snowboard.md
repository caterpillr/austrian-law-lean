# Review: Salzburger Schischulgesetz, Verband, Snowboardschule, Kontrollen, Übergang

Inoffiziell, keine Rechtsauskunft. Gegenprüfung eines KI-Agenten: zuerst eigene Antworten aus dem Gesetzestext, dann Vergleich mit dem Modell. Nichts gebaut, nichts am Code geändert, kein RIS-Abruf. Kurzform: `SbgSSchG/` = `AustrianLawLean/SbgSSchG/`.

**Zahl je Klasse: K1 2 · K2 4 · K3 7.** Alle acht Fragen in `Fragen/SchischulVerbandSalzburg.lean` gehen wie meine eigenen Antworten aus.

## K1: falsches Ergebnis

**K1-1 Beschlagnahme ohne frische Tat** (`SbgSSchG/Kontrolle.lean`, `beschlagnahme`). § 32 Abs 4 Z 4: „von Personen, die auf frischer Tat … betreten werden“; beschlagnahmt werden „verwertbare Sachen“. Beides ist keine Eingabe. `beschlagnahme ⟨2026,1,1⟩ .ohneBewilligung {… erschwert := ja} false true 100 = some ja`, auch wenn niemand auf frischer Tat betreten wurde; `sicherheitZulaessig` mit `frischeTat = false` sagt `nein`. Vorschlag: Parameter `frischeTat` und `verwertbar`, Beispiele dazu.

**K1-2 Übergang gerechnet, bevor er galt** (`SbgSSchG/Uebergang.lean`, `snowboardUebergang`). § 37 Abs 1 Satz 2: „§ 36 Abs 4a in der Fassung desselben Gesetzes tritt mit 1. Dezember 1999 in Kraft.“ (§ 3a Abs 3 der Novelle 1998 ebenfalls erst 1. 12. 1999, § 36 Abs 4.) `snowboardUebergang ⟨1999,1,1⟩ true false true = some false` sagt „durfte nicht weitermachen“ für eine Zeit, für die § 36 Abs 4a noch nicht galt. Vorschlag: vor dem 1. 12. 1999 `none` (die alte Fassung des § 3a habe ich nicht gelesen) und den Geltungsbeginn im Kopf nennen.

## K2: irreführend

**K2-1 Name der Snowboardschule unvollständig** (`SbgSSchG/Snowboard.lean`, `snowboardBezeichnung`). § 15b Abs 1 Satz 2: „Als weitere Bestimmungen über den Namen und Standort … gelten die §§ 10 und 11 sinngemäß.“ `snowboardBezeichnung true true = true` auch ohne Standort und Name des Leiters (§ 10 Abs 1). Satz 2 hat weder `@key` noch `@nicht-modelliert`. Vorschlag: `funktion`, `standort`, `leiter`, `unterscheidbar` aus `Bezeichnung` mitverlangen.

**K2-2 Bedingte Bewilligung ohne Personenkreis** (`Uebergang.lean`, `bedingteBewilligungTraegt`). § 36 Abs 4a Satz 2: „Ab 1. Dezember 2000 sind **diese Personen** befugt …“. Wer nie nach 1998 außerhalb einer Schischule unterrichtet hat, bekommt mit `bedingteBewilligung = true` trotzdem `some ja`. Vorschlag: `vorherErteilt` als Eingabe (ob auch Ausbildung und Prüfung bis 2000 nötig sind, als Lesart offen), `@key …/abs4a/satz2`.

**K2-3 Filiale: Befund sagt mehr als Text und Satz** (`Snowboard.lean`, `## Befunde`, `filiale_ohne_beeintraechtigung`). „Für die Filiale gibt es keine Prüfung des Schischulwesens“: § 10 Abs 5 Satz 3 erklärt § 9 Abs 2 nur „mit Ausnahme des dritten Satzes“ für anwendbar. Damit gelten die Anhörung und Auflagen, Bedingungen oder Befristung „zur Aufrechterhaltung eines geordneten … Schischulwesens“. Außerdem steht „am Standort“ nicht in § 10 Abs 3. Der Satz prüft nur Beispiele einer Funktion ohne diese Eingabe. Vorschlag: Befund auf „keine Versagung wegen Beeinträchtigung als eigene Voraussetzung in Abs 5“ kürzen, Auflagen nennen, Satz umbenennen.

**K2-4 Offene Zeitregel als `Bool`** (`Snowboard.lean`, `SnowboardBewerber.zeitregel`). `fruehesterAbschluss` gibt 2027 `offen`, `zeitregel : Bool` zwingt zu ja oder nein: Der Fall der Frage 4 lässt sich in `snowboardErteilung` nicht als `offen` ausdrücken (AGENTS.md: keine stille Projektion). Zudem verlangt der Doc-Kommentar auch die Überprüfung nach zehn Jahren (§ 7 Abs 5 Satz 3), obwohl § 15a Abs 2 Z 2 eine Abweichung „Zu § 7 Abs 5“ ohne diesen Satz ist. Ob er sinngemäß bleibt, ist offen und nicht benannt. Vorschlag: `Wertung`, aus `fruehesterAbschluss` berechnet; die Lesart nennen.

## K3: kleiner

**K3-1 Zuordnung.** `tools/stellen.py` (offline) meldet für die vier Module 0 Fehler, 12 Warnungen: p15b/abs1/satz2, p29/abs4/satz2–3, p30/abs2/satz1, abs3/satz1 und 3, abs7/satz2–3, p32/abs4/satz1, p35/abs3/satz1 und 3, p36/abs4a/satz2. Außerdem deckt `@key …/p29/abs1` (`lehrkraftMitgliedBis`) auch Beginn und Ende für Schulleiter, die nicht modelliert und nicht als offen genannt sind.

**K3-2 Mögliche Textfehler nicht festgehalten** (AGENTS.md 8a, erst Fassungsgeschichte prüfen). § 29 Abs 1 nennt für das Erlöschen „§ 15 Abs 4 bzw § 15a Abs 4“; § 15 Abs 4 ist heute das amtsärztliche Zeugnis, das Erlöschen steht in Abs 1. § 36 Abs 4a: „nach dem 1. Oktober 1998 2000 Snowboardunterricht“; das Modulzitat lässt „2000“ still weg.

**K3-3 Veraltete Prosa.** `Verband.Sitzung` beschreibt ein Feld `vorsitzendAnwesend`, das es nicht gibt. `Schischulbewilligung.lean`, „Nicht modelliert“, sagt weiter, §§ 15a, 15b und die drei Kalenderjahre würden nicht gerechnet, und zählt „Satz 3 und 4“ (`Snowboard.lean`: 2 und 3, so auch der Text).

**K3-4 Veto** (`Verband.vorstandBeschluss`). § 30 Abs 8: „gegen den übereinstimmenden Willen“. `vorstandBeschluss true 10 2 (some true) 0 1 = nein`, auch wenn beide Gewählten anwesend sind und einer sich enthält. Dann ist nichts „übereinstimmend“: `offen`.

**K3-5 Unmögliche Eingaben, Sammelwertung.** `zulassungDiplom … true 6 100 = some true`; `versammlungBeschlussfaehig` nimmt mehr anwesende Pflichtmitglieder als Anwesende an. `entziehungPflicht` hat eine Unmöglichkeits-Wertung für beide Nachweise, § 36 Abs 6 prüft „den durch lit a oder b geforderten Nachweis“ je für sich.

**K3-6 `sicherheit_nie_ueber_hoechststrafe`** entfaltet nur `betragZulaessig`, ist nicht als ausgewiesen gekennzeichnet und steht als Schlüsselsatz in der Modultabelle.

**K3-7 Frage 1** (`frage_mitgliedschaft_ende`) behauptet für genau vier Wochen auch „am 31. 12. 2026 Mitglied“ (`some true`), während `pflichtmitglied … (.lehrkraft 28) = some offen` (§ 28 Abs 1: „länger als vier Wochen“). Die Antwort „Nein“ für 2027 bleibt richtig. Vorschlag: zweiten Konjunkt streichen oder „länger als vier Wochen“ fragen.

## Prüfblatt

* „keine Wirkung“ nachgelesen: § 28a (Zuordnung der Aufgaben), § 32a (nachträgliche Aufsicht; Abs 5 Einladung der Landesregierung ohne genannte Rechtsfolge), § 33a (statische Verweisung auf VStG und GewO; die §§ VStG sind nicht modelliert). Alle drei bestätigt.
* Rechtsprechung wiederholt an den gespeicherten Seiten: VwGH 21 Einträge zu 8 Geschäftszahlen, LVwG 2 Einträge, 405-10/134/1/6-2017 betrifft eine Auskunft (Normen § 28, § 32 Abs 4), 405-6/178/1/2-2020 betrifft § 8. Bestätigt.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| K1-1 | `beschlagnahme` hat die Eingaben `frischeTat` und `verwertbar`. |
| K1-2 | `snowboardUebergang` gibt vor dem 1. 12. 1999 `none`; Geltungsbeginn im Kopf ergänzt. |
| K2-1 | `snowboardBezeichnung` verlangt Funktion, Standort, Leiter und Unterscheidbarkeit; `none` vor dem 1. 12. 2018; beide Sätze zugeordnet. |
| K2-2 | `bedingteBewilligungTraegt` hat die Eingabe `vorherErteilt`; Satz 2 zugeordnet. |
| K2-3 | Befund neu gefasst (Anhörung, Auflagen nach § 9 Abs 2), Satz heißt `filiale_voraussetzungen`. |
| K2-4 | `zeitregel` ist eine `Wertung`; bei `offen` ist das Ergebnis nur dann entschieden, wenn es von der Zeitregel nicht abhängt. Die Lesart zur Zehnjahresprüfung steht am Feld. |
| K3-1 | Die nicht gerechnete Schulleiter-Hälfte des § 29 Abs 1 steht im Kopf. Die übrigen Satz-Warnungen bleiben (keine eigene Regel zu rechnen). |
| K3-2 | Beide Textstellen stehen als Wortlautfragen in den Köpfen. Keine eigene Fehlerseite (Fassungsgeschichte dazu nicht geprüft). |
| K3-3 | Docstring von `Sitzung` berichtigt. Die veraltete Liste in `Schischulbewilligung.lean` ist nicht Teil dieses Beitrags und bleibt offen. |
| K3-4 | `vorstandBeschluss`: ein einzelnes Nein neben einer Enthaltung ist `offen`. |
| K3-5 | Unmögliche Zahlen geben `none`; die Unmöglichkeit in `entziehungPflicht` ist je Nachweis eine Eingabe. |
| K3-6 | Als ausgewiesen gekennzeichnet, aus der Modultabelle genommen. |
| K3-7 | Die Frage nennt fünf Wochen. |

