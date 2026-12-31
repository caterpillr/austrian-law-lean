# Unabhängiges Review vor dem PR: Tirol, Sozialbetreuungsberufe (29. 12. 2026)

Geprüft: `TirSBBG/Zulassung.lean`, `TirSBBAV/Ausbildung.lean`, `Fragen/SozialbetreuungsberufeTirol.lean` gegen die Gesetzestexte
20000398 und 20000433 (Stand 29. 12. 2026). Ohne Lean-Lauf. Die eigenen Antworten entstanden vor dem Lesen des Modells; das frühere
Review wurde erst danach gelesen. Rechtsprechung: eine Abfrage (LVwG, Titel des Gesetzes), 0 Treffer.

## Schritt 1: eigene Antworten

18 Jahre für alle Stufen. Fortbildung 16 bzw. 32 Stunden je zwei Jahre. Führen ohne Berechtigung bis 500 €, Lehrgang ohne
Bewilligung bis 5 000 €. Fach A und BA: 1 200 UE, davon mindestens 400 außerhalb der Pflegeassistenz. Strafregisterbescheinigung
vom 30. 11. 2026: rechnerisches Ende 28. 2. 2027, das ist ein Sonntag; ob der 1. 3. noch zählt, ist offen. Gegenfälle zum Alter und
Lehrgang: §§ 47 bis 51 erlauben das Führen ohne den Lehrgang nach §§ 19 bis 22.

## Klasse 1 (falsches Ergebnis)

1. **`darfFuehren`, `Person.ausbildung`: §§ 47 bis 51 fehlen.** Eine Altenfachbetreuerin nach § 47 mit Pflegeassistenz darf die
   Bezeichnung ‚Fach-Sozialbetreuerin A‘ führen („abweichend vom § 8 lit. b in Verbindung mit § 15 Abs. 1“). Das Feld nennt nur
   §§ 19 bis 22, 43 und 44; wer es so ausfüllt, erhält `nein`. Bei § 49 Abs 2 (Diplom BB) braucht es zudem keine Pflegeassistenz.
   Im früheren Review als Klasse 2 gemeldet und offen geblieben. Behebung: neues Pflichtfeld `ueberfuehrt : Bool` („gilt nach §§ 47 bis
   50 als fachlich geeignet oder ist nach § 51 anerkannt“), Bedingung `!(p.ueberfuehrt || (p.ausbildung && p.berufsberechtigung))`;
   `ausbildung` um § 15 Abs 1 lit a Z 2 ergänzen. Die persönliche Eignung bleibt verlangt.

## Klasse 2 (Prosa und Modell weichen ab, Bedingung fehlt)

2. **Vier Scheinfelder in `Person`:** `strafAusgestellt`, `strafVorlage`, `zeugnisAusgestellt`, `zeugnisVorlage` liest keine
   Funktion mehr. Streichen. Im Doc-Kommentar von `darfFuehren` steht außerdem „Untersagung,“ doppelt.
3. **Versprechen `offen` für frühere Stichtage:** Der Kopf der Fragen sagt, für frühere Stichtage antworteten die Funktionen `offen`.
   `theorieUE`, `fortbildungStunden`, `hoechstbetragCent`, `nachweisFrist` und die ganze Verordnung haben keinen Stichtag. Der
   Doc-Kommentar von `TirSBBAV.geltungsbeginn` sagt „Davor `offen`“, die Definition wird nirgends verwendet. Kopf auf `altersErfuellt`
   und `darfFuehren` einschränken; „Davor `offen`“ streichen (oder die Definition streichen). Ebenso „Alle Funktionen mit einem
   Stichtag“ im Gesetzesmodul: `nachweisFrist` prüft keinen Geltungsbeginn.
4. **Diplom BB, 600 Stunden:** Der Befund sagt, das Modell lese sie als Praktikum des Schwerpunkts BB. Keine Definition enthält sie.
   ‚Schlussteil zu allen Unterpunkten dieses Punkts‘ ist eine Gliederungsmarke des Abrufs zu § 4 Abs 3 lit c; „dieses Punkts“ ist
   lit c, A und BA haben eigene 600 Stunden. Es ist nichts offen. Behebung: `def diplomPraxisBB : List Nat := [600]` mit Satz
   `summe diplomPraxisBB = praxisStunden .diplomAufbau`; „Lesart“, „offen“ und den RIS-Vermerk im Befund streichen, ebenso in PR.md
   unter „Offen“.
5. **`nachweisFrist`, Ende am Wochenende:** Ausstellung 27. 11. 2026, Ende Samstag, 27. 2. 2027, Vorlage Montag, 1. 3.: das Modell
   sagt `nein`. Ob § 33 Abs 2 AVG auf das Höchstalter eines Nachweises passt, sagt der Text nicht; an dem Tag hängt eine Handlung,
   also `offen` (AGENTS.md, „Fristen: Rahmen, Beginn, Richtung“). Behebung: zusätzlich `offen`, wenn die Vorlage nicht nach
   `fristendeAvg33 ende` (`Grundlagen/Fristende`) liegt; die drei vorhandenen Sätze bleiben richtig. Befund entsprechend ergänzen.
6. **Begründungen unter „Nicht modelliert“ stimmen nicht:** § 32 (9. Schulstufe, Ausnahme ab 17; Diplom nur nach Fach) und § 33
   Abs 3 (mehr als 20 v. H. versäumt) entscheiden über Aufnahme und Wiederholen. Die §§ 13 bis 26 der Verordnung haben Zahlen und
   Fristen (§§ 13, 19, 20, 21, 22, 23), nicht „keine Stunde und kein Datum“. §§ 36 bis 44 rechnet das Verordnungsmodul nicht, obwohl
   der Text dorthin verweist. §§ 32 bis 34 der Verordnung (Aufschulung) fehlen. § 3 Abs 2 SBBG (nur im Dienstverhältnis) ist nicht
   genannt. Behebung ohne neue Logik: diese Stellen als „noch nicht modelliert“ aufzählen.
7. **`Person.berufsberechtigung`:** Bei Heimhelfern und Fach- bzw. Diplom-BB verlangt der Tätigkeitsbereich keine Pflegeassistenz.
   Das Feld sagt nicht, dass es dann `true` ist. Satz im Doc-Kommentar ergänzen.

## Klasse 3

8. § 59 Abs 1 verweist auf „§§ 5 Abs. 1, 8 Abs. 1 oder 11 Abs. 1“; diese Paragraphen haben keine Absätze. Im Modul nicht erwähnt.
   Hinweis in den Kopf; Fehler-Eintrag erst nach Prüfung der Fassungsgeschichte.
9. Kein Beispiel erreicht `darfFuehren` = `nein` oder `offen`, keines `nichtVertrauenswuerdig`. Ein Modell, das immer `offen` gibt,
   bestünde alle Sätze. Ein `muster` mit je einem Satz für Untersagung, fehlende Ausbildung, Überführung und bejahte Prognose ergänzen.
10. `frage_tir_strafe_fuehren`: Die 5 000 € der Antwort stehen nicht im Satz; Konjunkt ergänzen.

## Klasse 4

11. Kopf Gesetzesmodul: „§ 5 Abs 1“ gibt es nicht. „§ 12 lit b“ (Vertrauenswürdigkeit) steht bei der Anerkennung: streichen. „§ 19
    Abs 3“ (ambulant und stationär, gerechnet) steht bei den Ausbildungsjahren: gemeint sind §§ 20 Abs 1 lit b, 21 Abs 1, 22 Abs 1
    lit b. „§ 59 Abs 1 Satz 2“ gibt es nicht.
12. Kopf Verordnungsmodul: „§ 2 Abs 3 Satz 2“ ist § 2 Abs 1 Satz 2; „§ 3 Abs 2 (Basisversorgung 118 UE“ ist § 3 Abs 1 (118
    Stunden); „werden dort gegen die Stunden des Gesetzes geprüft“ ist „hier“.
13. § 3 Abs 3 und § 4 Abs 3 nennen kein Mindestausmaß: „Praktikumsmindestwerte“, „Mindestpraktika Fach BB“, „Mindestpraktika Diplom
    A und BA“ anpassen; „(siehe Befunde, offen)“ bei `fachPraxisBB` streichen.
14. Fragen: „Sie werden am 1. März 2007 geboren“ → „Sie sind … geboren“. Frist-Frage: statt „weil die Frist in diesem Monat endet“:
    „weil der Februar keinen 30. Tag hat und der 28. 2. 2027 ein Sonntag ist“.

## Ohne Befund

Altersgrenze mit Vortag und Geburtstag, beide Teile des § 13 Abs 1, Stunden der §§ 19 bis 22 und 45, Höchstbeträge, alle
Modulsummen, § 8 der Verordnung, die wörtlichen Zitate der Köpfe. Drei Stellen ‚ohne Wirkung‘ (§ 1, § 61 SBBG, § 1 der Verordnung)
sind es für die gerechneten Ergebnisse.

## Erledigung

Geprüft gegen den Arbeitsstand am 29. 12. 2026, ohne Lean-Build und ohne RIS-Zugriff.

| Fund | Stand | Wo / Grund |
|---|---|---|
| 1 | behoben | Pflichtfeld `Person.ueberfuehrt`, `tir_darfFuehren_ueberfuehrt` |
| 2 | behoben | vier Scheinfelder entfernt, Doppelwort weg |
| 3 | behoben | Kopf der Fragen und des Gesetzesmoduls eingeschränkt; `TirSBBAV.geltungsbeginn` entfernt |
| 4 | behoben | `diplomPraxisBB`, `diplom_praxis_bb_summe`, Befund neu |
| 5 | behoben | `nachweisFrist` mit `fristendeAvg33`, `nachweis_wochenende_offen` |
| 6 | behoben | beide Abschnitte „Nicht modelliert“ |
| 7 | behoben | Docstring `berufsberechtigung` |
| 8 | behoben | Hinweis zu § 59 Abs 1 im Kopf |
| 9 | behoben | `musterPerson`, `tir_darfFuehren_ueberfuehrt` |
| 10 | behoben | `frage_tir_strafe_fuehren` mit 500 000 Cent |
| 11 | teilweise | „§ 12 lit b (Vertrauenswürdigkeit) steht über § 13“ steht noch beim Punkt zur Anerkennung; der Rest ist korrigiert |
| 12 | behoben | Kopf `TirSBBAV/Ausbildung.lean` |
| 13 | behoben | Überschriften der Praktika, „offen“-Verweis entfernt |
| 14 | behoben | beide Fragen |
