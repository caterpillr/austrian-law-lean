# Semantisches Review vom 25. Dezember 2026: Schiunterricht und Schischulbetrieb in Salzburg und Kärnten (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/SbgSSchG/{Befugnis,Betrieb,Erloeschen,Strafen}.lean`, `AustrianLawLean/KtnSSchG/{Befugnis,Betrieb,Erloeschen,Strafen}.lean`,
die Änderungen an den beiden `Schischulbewilligung.lean` und `AustrianLawLean/Fragen/SchischulenBetrieb.lean`.

## Prüfumfang

* Zuerst Gesetzestext, Fragentexte und Signaturen gelesen und Antworten, Grenztage und abweichende Fälle notiert, dann mit dem Modell
  verglichen.
* Zusätzlich aus dem RIS gelesen: §§ 5, 14, 15a, 15b SSchG und § 12 K-SSchG.
* Gegenproben in Lean mit `#eval` für 1.1, 1.2, 2.1 und 2.2 bestätigt. Kein Bau des Projekts.
* Prüfblatt, Stichprobe „ohne Wirkung“: § 5 und § 14 SSchG zutreffend (§ 14 Abs 1 und 2 steht in `inZ4`). § 12 K-SSchG ist nicht ganz
  ohne Wirkung (Abs 2 und 3 wirken über § 15 Abs 3 lit d und § 13 Abs 1 lit d), beides ist aber als Eingabe erfasst.
* Rechtsprechung wiederholt: ‚SchischulG Krnt‘ bei Lvwg (1 Treffer, KUVS-1926/8/2013, wie zitiert) und ‚SchischulG Slbg‘ bei Lvwg
  (3 Treffer zu § 9 Abs 2, § 8, §§ 28 und 32 Abs 4; keiner zu den modellierten Regeln).
* `python3 tools/stellen.py --streng`: keine Meldung zu diesen Dateien (sie tragen keine Stellen-Tags). Die Fehler des Laufs betreffen
  andere Module (fehlende Texte im Zwischenspeicher).
* Satznamen: keine Doppel im Projekt.

**Funde: Klasse 1: 2, Klasse 2: 3, Klasse 3: 5, Klasse 4: 5.**

## Klasse 1: Falsches rechtliches Ergebnis

**1.1 Nachfolger bei Ausscheiden im November: eine bewilligte Verlängerung ergibt trotzdem `nein`**
`KtnSSchG/Betrieb.lean`, `verlaengertBis`, `bestellungRechtzeitig`.
§ 7 Abs 4 K-SSchG: Die Landesregierung darf die Monatsfrist „bis zum Beginn der folgenden Schisaison (1. Dezember) verlängern“.
Für jedes Ausscheiden im November liefert `verlaengertBis` `none`, laut Docstring, weil nicht sicher ist, welcher 1. Dezember gemeint
ist. `bestellungRechtzeitig` macht aus diesem „unbekannt“ ein `nein`:
`bestellungRechtzeitig ⟨2026,11,15⟩ ⟨2027,3,1⟩ .ja = some .nein`. Liest man den 1. Dezember 2027, ist die Bestellung mit
Verlängerung rechtzeitig.
Vorschlag: Im Zweig `none` nach dem Monatsende bis zum 1. Dezember des Folgejahres `und verlaengert offen` zurückgeben (also `offen`
bei `ja` oder `offen`, `nein` bei `nein`), mit diesem Fall als Beispiel.

**1.2 Eine beschränkte Schischulbewilligung erlaubt jeden Schiunterricht**
`SbgSSchG/Befugnis.lean`, `Grundlage.schischulbewilligung`, `befugnis`.
§ 8 Abs 4 SSchG: Die Bewilligung kann „beschränkt für die Erteilung des Schiunterrichtes im Rennschilauf oder in den besonderen
Schilaufarten (§ 2 Abs. 1) oder für die Erteilung des Schiunterrichtes für Kinder oder für Personen mit Behinderung erteilt werden“
(auch § 10 Abs 1 nennt den „beschränkten Bewilligungsumfang“).
`befugnis` antwortet für `.schi` bei jeder Schischulbewilligung `ja`, etwa auch für eine reine Kinder-Schischule, die Erwachsene
unterrichtet. Weder Eingabe noch „Nicht modelliert“ erwähnen den Umfang.
Vorschlag: Parameter `imUmfang` (oder `beschraenkt` und `vomUmfangErfasst`) an der Bewilligung, mit `nein`-Beispiel.

## Klasse 2: Sachliche Widersprüche

**2.1 Snowboard: Wer noch in Ausbildung ist, darf abseits der Piste, der geprüfte Anwärter nicht**
`SbgSSchG/Betrieb.lean`, `lehrkraft`.
§ 12 Abs 1 Z 2 SSchG: „im Bereich markierter Pisten auch Snowboardlehrer-Anwärter“. Der Satz über Personen in Ausbildung zum Anwärter
sagt zur Piste nichts. Das Modell liest daraus `ja`:
`lehrkraft ⟨2026,1,1⟩ .snowboard .inAusbildung false false false true .ja = some .ja` (`nahePiste = false`), während
`.snowboardAnwaerter` dort `nein` ergibt.
Vorschlag: bei `.inAusbildung`, `.snowboard` und `!nahePiste` höchstens `offen`, mit Beispiel.

**2.2 Docstring von `befugnis` sagt `offen`, die Funktion sagt `ja` oder `nein`**
`SbgSSchG/Befugnis.lean`, `befugnis`: „Die Snowboardschulbewilligung genügt nicht für Schiunterricht allein (§ 15a Abs 1 verlangt
dafür die Befugnis als Schilehrer; hier nicht geprüft, `offen`).“ Der Zweig ist `ofBool schi` und gibt nie `offen`.
§ 15a Abs 1 SSchG: Die Bewilligung schließt den Schiunterricht ein, „wenn der Inhaber der Snowboardschulbewilligung befugt ist,
Schiunterricht zu erteilen“.
Vorschlag: Docstring: „Für Schiunterricht zählt sie nur, wenn der Inhaber als Schilehrer befugt ist (§ 15a Abs 1; Eingabe
`schiBefugt`).“

**2.3 „Ohne Stellvertreter nie“, bewiesen ist `offen`**
`SbgSSchG/Erloeschen.lean`, Docstring von `sbg_fortbetrieb_grenze`. Der Satz selbst beweist
`fortbetriebZulaessig ⟨2026,1,1⟩ true false 0 0 = some .offen`, ebenso sagt es der Docstring der Funktion.
Vorschlag: „ohne Stellvertreter offen“.

## Klasse 3: Unvollständig oder überzogen

**3.1 `befugnis` übergeht behördliche Untersagungen**
`SbgSSchG/Befugnis.lean`, `befugnis`. § 21 Abs 4 und § 33 Abs 2 SSchG erlauben, die Tätigkeit als Lehrkraft zu untersagen; § 33 Abs 1
Z 2 bestraft Unterricht „trotz behördlicher Untersagung“. Auch ein Bewilligungsinhaber oder Ausgenommener mit Verbot erhält `ja`;
`lehrkraft` führt die Eingabe `untersagt`, `befugnis` nicht.
Vorschlag: Eingabe `untersagt` oder ein Satz unter „Nicht modelliert“ und im Docstring.

**3.2 Fortbetrieb: der Verweis auf die Gewerbeordnung fehlt**
`SbgSSchG/Erloeschen.lean`, `fortbetriebZulaessig`. § 15 Abs 2 SSchG: „Hierauf finden die gewerberechtlichen Vorschriften über die
Fortbetriebsrechte (§§ 41 ff der Gewerbeordnung 1994) sinngemäß mit der Maßgabe Anwendung, daß …“. Die übernommenen Voraussetzungen
sind weder Eingabe noch unter „Nicht modelliert“ genannt.
Vorschlag: dort ausweisen.

**3.3 `tourFuehren`: notwendige Bedingung als hinreichende**
`KtnSSchG/Betrieb.lean`, `tourFuehren`. § 8 Abs 3 K-SSchG: „darf nur Personen übertragen werden, die die Schiführerprüfung
nachweisen“. Mit Prüfung liefert die Funktion `some true`, auch wenn etwa § 10 Abs 3 die Verwendung verbietet; anders als bei
`lehrkraft` sagt der Docstring das nicht.
Vorschlag: im Docstring „prüft nur die Schiführerprüfung“ oder Name und Ergebnis als „Voraussetzung erfüllt“.

**3.4 Berufung: Dauer nur in ganzen Monaten**
`SbgSSchG/Erloeschen.lean`, `Grund.berufung`. § 11 Abs 3a SSchG: „nicht länger als zwei Monate“. Zwei Monate und ein Tag lassen sich
nicht eingeben; wer auf 2 rundet, erhält `ermessen` ohne öffentliches Interesse.
Vorschlag: Beginn und Ende als Datum oder Eingabe `laengerAlsZweiMonate`.

**3.5 `ausnahmeErfuellt` hat keinen Geltungsbeginn**
`SbgSSchG/Befugnis.lean`. Der Kopf nennt nur für `befugnis` die Grenze 1. 12. 2018; `ausnahmeErfuellt` nimmt einen Tag, antwortet aber
auch für frühere Tage mit `ja` oder `nein` (die Frage `frage_salzburg_jugend` ruft sie direkt auf).
Vorschlag: `Option Wertung` mit `none` vor der Fassung, oder im Docstring festhalten, dass der Aufrufer den Stichtag prüft.

## Klasse 4: Text

**4.1** `KtnSSchG/Betrieb.lean`, letztes `example`: Der Docstring beginnt mit „Ausscheiden am 1. November 2025 gibt bis 1. Dezember
(Montag)“; dieser Fall kommt nicht vor. Vorschlag: streichen oder als Beispiel ergänzen.

**4.2** `SbgSSchG/Strafen.lean`, Befund „Drei Pflichten des Abschnitts stehen nicht in der Strafliste“: Auch § 10 Abs 5 (Antrag für eine
Filiale) fehlt in Z 4, die nur „§§ 10 Abs 1 bis 3“ nennt. Vorschlag: „Mehrere Pflichten, etwa …“ oder § 10 Abs 5 mit aufzählen
(ohne zu sagen, ob Z 1 greift).

**4.3** `Fragen/SchischulenBetrieb.lean`: „Die Antworten gelten im Modell“ ist Jargon, besser „Die Antworten gelten unter den in den
Modulen genannten Annahmen“. Die Frage zu `frage_kaernten_auslagen` nennt das Land nicht („Er bekommt …“); „in Kärnten“ ergänzen. Die
Antwort zu `frage_salzburg_fiktion` setzt einen vollständigen Antrag voraus, ohne es zu sagen.

**4.4** `KtnSSchG/Erloeschen.lean`, `todErlischt` ist nach dem Stichtag eine Konstante (`some true`) und kein Modell; der Fall einer
juristischen Person (§ 7 Abs 6) ist nicht unterschieden. Vorschlag: im Docstring auf natürliche Personen beschränken und als
ausgewiesen kennzeichnen.

**4.5** `KtnSSchG/Erloeschen.lean`, Feld `Gruende.voraussetzungFehlt`: Der Ausschluss des Eignungsverlusts nach § 13 Abs 2 steht nur bei
`zuruecknahme`, nicht am Feld („persönliche oder sachliche Voraussetzung fehlt“). Vorschlag: am Feld wiederholen.

## Ohne Befund

Grenztage nachgerechnet und wie erwartet: 19. Geburtstag, vier Wochen rückwärts (beide Länder), sechs Wochen und vier Monate,
Genehmigungsfiktion, Ostersonntag 2027, Fortbildung zwei Jahre, 65. Geburtstag, Verzicht, Aussetzen, Gruppengrößen, Strafrahmen und die
Liste in `inZ4`, die Ausnahmen des § 2 Abs 1 K-SSchG und des § 3 Abs 2 SSchG.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | `bestellungRechtzeitig` gibt bei Ausscheiden im November bis 1. Dezember des Folgejahres `offen` (mit Verlängerung); Satz `ktn_nachfolger_november`. |
| 1.2 | Die Schischulbewilligung trägt die Eingabe `imUmfang` (§ 8 Abs 4); Beispiel mit `nein`. |
| 2.1 | Snowboard abseits der Piste in Ausbildung höchstens `offen`; Satz `sbg_ausbildung_abseits_piste`. |
| 2.2, 2.3 | Docstrings berichtigt. |
| 3.1, 3.2 | Unter „Nicht modelliert“ und im Docstring ausgewiesen (Untersagungen, §§ 41 ff GewO). |
| 3.3, 3.4, 3.5 | Docstrings sagen, was geprüft wird (nur die Prüfung; angefangene Monate; Stichtag beim Aufrufer). |
| 4.1 bis 4.5 | Übernommen. |
