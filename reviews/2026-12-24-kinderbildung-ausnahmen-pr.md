# Prüfung vor dem PR: Ausnahmen der Kinderbildungsgesetze (Kärnten, Tirol, Vorarlberg)

Geprüft: `KKBBG/Besuchsausnahmen`, `KKBBG/GruppenAusnahmen`, `TKBG/Besuchsausnahmen`, `TKBG/GruppenAusnahmen`,
`VbgKBBG/Besuchsausnahmen`, die geänderten Köpfe der Grundmodule und die beiden `Fragen`-Dateien. Vorgehen: zuerst
Gesetzestext, Fragen und Signaturen, eigene Antworten und Grenztage, dann Vergleich mit dem Modell. Nicht gebaut; die
Gegenbeispiele sind aus den Definitionen abgelesen.

## Ergebnis

Ein Fund der Klasse 1 (Antworttext der Kärntner Frage zur Doppelzählung). Die Grenztage (Ende Februar, Ende Mai, 1. April,
1. Mai, sechs Wochen, zwei Monate, vier Wochen, vierzehn Tage, 35 Urlaubstage, Fassungswechsel 2027) stimmen mit der eigenen
Rechnung überein; freie Fristenden sind in allen drei Ländern gleich als `offen` geführt.

## Klasse 1: falsches Ergebnis

### 1. Kärnten: „Eine Genehmigung nach Abs 4 bleibt möglich“ bei fünf Kindern mit Behinderung

`AustrianLawLean/Fragen/KinderbildungAusnahmen.lean`, `frage_kaernten_doppelt`. § 1 Abs 2 lit j K-KBBG: „Inklusionsgruppen:
Gruppen in Kindergärten, in die drei bis maximal fünf Kinder mit Behinderung aufgenommen werden“. § 10 Abs 4 letzter Satz:
„Bei Inklusionsgruppen nach § 1 Abs. 2 lit. j ist eine Überschreitung der Kinderzahl unzulässig.“ Die Gruppe der Frage ist
also eine Inklusionsgruppe, eine Erhöhung nach Abs 4 ist ausgeschlossen. Die Antwort sagt das Gegenteil.

Dieselbe Wurzel: `Antrag4.inklusionsgruppe` ist ein freies Feld ohne die Begriffsbestimmung; Kopf und Feldkommentar von
`KKBBG/GruppenAusnahmen` nennen die Schwelle von drei Kindern nicht. Das Prüfblatt führt bei § 1 nur Abs 2 lit b.

Vorschlag: Antwort „Nein. … Eine Erhöhung nach Abs 4 scheidet aus, weil die Gruppe mit fünf Kindern mit Behinderung eine
Inklusionsgruppe ist (§ 1 Abs 2 lit j); Abs 5 (27 Kinder) hat eigene Voraussetzungen.“ Begriffsbestimmung in Kopf und
Feldkommentar zitieren, § 1 im Stand mit `GruppenAusnahmen` verknüpfen.

## Klasse 2: Widerspruch oder zu weit

### 2. Tirol: `offen` trotz rechtzeitiger Versagung

`AustrianLawLean/TKBG/Besuchsausnahmen.lean`, `ausnahmeStand`. Wird die Anzeige erst nach Ende Februar vollständig oder
langt sie an einem `offen`-Tag ein, ist das Ergebnis `offen`, ohne `versagung` anzusehen. Beispiel:
`ausnahmeStand ⟨2027, ⟨2027,2,1⟩, some ⟨2027,3,15⟩⟩ (some ⟨2027,4,1⟩) …` ergibt `offen`. Beide Lesarten führen aber zu
keiner Ausnahme (zurückzuweisen oder wirksam versagt). LVwG-2022/17/1410-2 hat in genau dieser Lage (Sprachstandsnachweis
nach eingeräumter Frist) die Versagung bestätigt. Regel „Feststehend schlägt offen“ (AGENTS.md).

Vorschlag: in beiden `offen`-Zweigen bei einem innerhalb der sechs Wochen erlassenen Bescheid `.versagt` liefern, mit Satz.

## Klasse 3: fehlende Prüfung

### 3. Vorarlberg: `hoechststrafe` ohne Tattag

`AustrianLawLean/VbgKBBG/Besuchsausnahmen.lean`, `hoechststrafe`. 440 Euro kommen für jede Tatzeit, auch vor dem
Inkrafttreten am 1. Jänner 2023. Kärnten und Tirol prüfen den Tattag. Vorschlag: `tattag` als Parameter, vor `inKraft` offen.

### 4. Kärnten: unmögliche Eingaben geben noch `ja` oder `false`

`AustrianLawLean/KKBBG/GruppenAusnahmen.lean`.
`belegungZulaessig 2026 none ⟨.alterserweitertKleinkinder, 10, 0, 3, 3, 0, 0⟩` ergibt `ja`: drei Kinder mit Behinderung unter
drei bei null Kindern mit Behinderung insgesamt. `Belegung.widerspruechlich` vergleicht die Teilgruppen mit Behinderung nicht
mit `mitBehinderung` (auch nicht die Teilgruppen ohne Behinderung mit `kinder - mitBehinderung`). `mit27Zulaessig 3 5 = true`
(mehr Kinder mit Behinderung als Kinder). `hauptferienZulaessig true 24 10 11 = false` (mehr anwesend als aufgenommen) sieht
wie „nicht zulässig“ aus. Vorschlag: die Vergleiche ergänzen; die beiden `Bool`-Funktionen als `Wertung` oder `Option`.

### 5. Tirol: Genehmigungsfiktion ohne Höhe der Überschreitung

`AustrianLawLean/TKBG/GruppenAusnahmen.lean`, `anzeigeStand`; `frage_tirol_schweigen`. `Anzeige` kennt weder Gruppenart noch
Zahl, Schweigen ergibt `genehmigt` auch für fünf zusätzliche Krippenkinder. Der Kopf schließt die Fiktion bei Formen ohne
Überschreitung aus, weil sie „für eine nach Abs 4 zulässige Art“ gelte; für ein Mehr über das Höchstmaß ist das ebenso
ungeklärt. Vorschlag: Art und Zahl aufnehmen und über `hoechstUeberschreitung` `offen` liefern, oder die Grenze in Kopf und
Antwort nennen.

### 6. Kärnten: Strafrahmen vor September 2024 nicht belegt

`AustrianLawLean/KKBBG/Besuchsausnahmen.lean`, `strafrahmen`, Befund „Keine Strafhöhe für lit j“. `keinBesuch` gibt 110 bis
440 Euro ab 1. Jänner 2023. Im Zwischenspeicher liegen nur die Fassungen ab 1. September 2024 (LKT40019751, LKT40021379); der
Reader hat die Fassungsliste zu § 57 nicht gelesen. Auch „lit j lautete bis 31. August 2024 ‚(entfällt)‘“ ist damit nicht
nachprüfbar. Vorschlag: die frühere Fassung mit Dokumentnummer nennen, sonst vor dem 1. September 2024 `none`.

## Klasse 4: Text

7. `VbgKBBG/Besuchsausnahmen` (`antragRechtzeitig`) und `KKBBG/Besuchsausnahmen` (`anzeige24Rechtzeitig`): Die Lesart sagt
   nicht, ob das Einlangen zählt oder der Postlauf nach § 33 Abs 3 AVG nicht einzurechnen ist. Ein am 29. Mai 2026 aufgegebener,
   am 3. Juni eingelangter Antrag ergibt `nein`. Vorschlag: „Eingabe ist der Tag des Einlangens (Lesart)“.
8. `TKBG/Besuchsausnahmen`, Lesart „Ende Februar“: Das LVwG nennt die Frist materiell-rechtlich; dann ist § 33 Abs 2 AVG
   nicht ohne Weiteres der Grund der Verschiebung (Art 5 EuFrÜb kommt in Betracht). Ein Satz dazu.
9. `Fragen/Kinderbildung`: Die zwei berührten Antworten (Tirol 21 Kinder, Kärnten 22 Kinder) beginnen mit „Nach der
   Grundregel Nein“ statt mit Ja, Nein oder Offen.

## Stichproben

Aus dem Prüfblatt, „kein Einfluss“: K-KBBG § 16a und § 51c, TKBG § 18 nachgelesen; die Einordnung stimmt. Abfrage LVwG
„Kindergarten UND Besuchspflicht“ wiederholt: 20 Treffer; LVwG-2021/32/2114-1, 2021/27/1335-1, 2021/27/1657-5 und
2022/17/1410-2 tragen, was der Kopf von `TKBG/Besuchsausnahmen` ihnen zuschreibt.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Antwort zu `frage_kaernten_doppelt` berichtigt: Inklusionsgruppe, keine Erhöhung nach Abs 4; nur 27 Plätze nach Abs 5. |
| 2 | `ausnahmeStand` gibt `versagt`, wenn bei offener Rechtzeitigkeit innerhalb der Frist versagt wurde; Beispiel ergänzt. |
| 3 | `hoechststrafe` (Vorarlberg) hat den Tag der Tat; davor `none`. |
| 4 | Widerspruchsprüfung erweitert; `mit27Zulaessig` und `hauptferienZulaessig` geben bei unmöglichen Zahlen `none`. |
| 5 | `Anzeige` führt Gruppenart und Zahl; über der Grenze des Abs 4 `offen`. |
| 6 | Die Fassung vom 1. Jänner 2023 (LKT40017042) wurde abgefragt: lit j ‚(entfällt)‘, lit i 110 bis 440 Euro. Fundstelle im Kopf ergänzt. |
| 7, 8 | Lesarten in den Docstrings genannt. |
| 9 | Beide Antworten beginnen mit Nein. |

## Nachtrag aus der Schlussdurchsicht

* **Klasse 1, von beiden Reviews übersehen:** `strafrahmen` gab für § 57 Abs 1 lit j K-KBBG `none`, der Befund nannte die
  Übertretung ohne Strafrahmen. § 10 Abs 2 VStG setzt für Übertretungen ohne besondere Strafe Geldstrafe bis zu 218 Euro oder
  Freiheitsstrafe bis zu zwei Wochen fest (NOR40095487, im RIS gelesen). Modell, Satz, Befund und Webseitentext sind berichtigt.
* **Klasse 4:** Im Docstring von `TMSG.Kuerzung.erloeschen_grenze` standen die Grenzen um einen Tag verschoben (richtig: 41 nein,
  42 offen, 43 ja); der Satz selbst war richtig.
