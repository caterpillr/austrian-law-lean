# Gegenprüfung: PThG 2024, Ausbildung, Übergang, Berufsliste

Stand 25. Dezember 2026. Geprüft: `PsychThG/Eintragung.lean`, `PsychThG/Ausbildung.lean`, `PsychThG/AusbildungUebergang.lean` und
`Fragen/PsychotherapieAusbildung.lean`. Zuerst wurden Gesetzestext (Zwischenspeicher), Fragen und Signaturen gelesen und eigene
Antworten und Grenztage notiert, danach das Modell. Kein RIS-Abruf, kein Bau; die Gegenbeispiele sind aus den Definitionen gelesen.
§§ 23, 11, 12, 15 und 19 wurden nicht gelesen. Die Wortlaut-Zitate der drei Modulköpfe stehen in den Texten. Keine Rechtsauskunft.

Die Frageantworten beginnen mit Ja, Nein oder Offen und stimmen mit dem Wortlaut überein. Die Endtage 30. September 2030 und 2038,
1. Oktober 2030 und 1. März 2039, die vier Antritte, die Stundenverhältnisse und die Fünf-Jahres-Grenze des § 25 Abs 3 ebenso.

## Klasse 1: falsches Ergebnis

**1. § 61 Abs 3 wird am Beginn statt an der Aufnahme gemessen.** `AusbildungUebergang.lean`, `fachspezifikumBis`, `Ausbildung`,
`Erfasst.aufnahmeUnzulaessig`.
§ 61 Abs 3: Personen dürfen „nur bis längstens 1. Oktober 2030 neu aufgenommen werden“. Vom Beginn der Ausbildung sagt der Absatz
nichts.
Fall: Aufnahme am 30. September 2030, erste Lehrveranstaltung am 15. Oktober 2030. Modell: `aufnahmeUnzulaessig`. Nach dem Wortlaut
ist die Aufnahme rechtzeitig, und § 60 Abs 4 Z 2 gibt Zeit bis 30. September 2038.
Vorschlag: Feld `fachspezifikumAufnahme : Option Datum`; die Sperre prüft dieses Feld mit `neuaufnahmeZulaessig`, § 60 Abs 4 weiter
den Beginn. Fehlt die Aufnahme und liegt der Beginn nach dem 1. Oktober 2030, `nichtGeregelt`.

**2. Eine Bestellung „läuft“, bevor es sie gibt.** `Ausbildung.lean`, `bestellungLaeuft`.
§ 18 Abs 4 Z 1: bestellt „auf die Dauer von fünf Jahren“.
Fall: `bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2026, 1, 1⟩ = .ja`.
Vorschlag: `if Datum.lt tag bestellt then .nein` voranstellen, mit Beispiel.

## Klasse 2: Widerspruch oder unehrlicher Typ

**3. Funktionen mit Tag ohne `none` vor dem Inkrafttreten.** `Ausbildung.lean`, `bestellungLaeuft`, `vorsitzBestellbar`.
Der Kopf sagt: „Funktionen mit Tag geben vorher `none`“; § 18 gilt erst seit 1. Oktober 2026. Beide antworten für jeden Tag.
Vorschlag: `Option` wie bei den übrigen, oder den Satz im Kopf auf die Funktionen mit Prüfungstag einschränken und die zwei nennen.

**4. Drei Monate: sicheres „nein“, wenn der letzte Tag auf ein Wochenende fällt.** `Eintragung.lean`, `nichtAelterAlsDreiMonate`.
Fall: Zeugnis vom 2. Oktober 2026, der dritte Monat endet am Samstag, 2. Jänner 2027; Antrag am Montag, 4. Jänner 2027: `false`.
Der Kopf nennt die Gegenlesart (Verschiebung), das Ergebnis entscheidet sie trotzdem. AGENTS.md: Höchstfristen weder still
verschieben noch still unverschoben lassen.
Vorschlag: Ergebnis `Wertung`; `.ja` bis `d` plus drei Monate, `.offen` bis zum nächsten Werktag (Fristende-Baustein aus
`Grundlagen/Fristende.lean`), danach `.nein`.

## Klasse 3: fehlende Prüfung

**5. Unmögliche Lagen erhalten „bis 2038“.** `AusbildungUebergang.lean`, `fachspezifikumBis`.
Fall: Propädeutikum abgeschlossen am 1. Jänner 2031, Fachspezifikum begonnen 2029: `.bis ⟨2038, 9, 30⟩`. Nach § 60 Abs 1 endet der
Abschluss des alten Propädeutikums am 30. September 2030, und § 60 Abs 5 Z 2 verlangt ihn vor dem Fachspezifikum.
Vorschlag: In Z 2 zusätzlich `Datum.le p propaedeutikumBis && Datum.le p f` verlangen, sonst `nichtGeregelt`.

**6. Voraussetzungen des Propädeutikums nach dessen Ende.** `AusbildungUebergang.lean`, `propaedeutikumVoraussetzungenErfuellt`.
Fall: Tag 1. Jänner 2031, handlungsfähig und studienreif: `some true`, obwohl § 60 Abs 1 und § 61 Abs 1 am 30. September 2030 enden.
Vorschlag: nach `propaedeutikumBis` `some false` (oder `none`), mit Beispielen am 30. September und 1. Oktober 2030.

## Klasse 4: Text

**7. Sätze, die nur entfalten.** `nichts_auf_approbation_anrechenbar` und `sprache_unerheblich` sind `rfl`,
`propaedeutikum_bis_2030` entfaltet die Definition. Nach AGENTS.md im Docstring ausweisen und aus der Zeile `-- Modultabelle:`
nehmen (dort z. B. `vorAbgeschlossenNichtGeregelt`, `niedergelassen_strenger`, `abs2_ersetzt_master_nicht`).

**8. „Die Sprachkenntnisse zählen nicht“ sagt zu viel.** `Eintragung.lean`, `sprache_unerheblich`. § 25 Abs 2 nennt Z 4 nur nicht
unter den Nachweisen; § 22 Abs 1 Z 4 bleibt Voraussetzung der Berechtigung. Vorschlag: „Bei der Wiedereintragung verlangt § 25 Abs 2
keinen neuen Sprachnachweis (Lesart); die Berechtigung setzt die Kenntnisse weiter voraus (`berechtigt`).“

**9. `Pflichten.lean` widerspricht den neuen `@key`.** `PsychThG/Pflichten.lean` führt § 24 Abs 2 bis 5 und § 53 Abs 1 als
`@nicht-modelliert`. Vorschlag: die Zeilen für § 24 Abs 3 bis 5 und § 53 Abs 1 streichen bzw. auf `Eintragung.lean` verweisen.

**10. Humanmedizin.** `Ausbildung.lean`, Feld `Vorbildung.humanmedizin`: „Studium der Humanmedizin“. § 10 Abs 2 Z 1 verlangt
„Bachelor- und Masterstudiums oder Diplomstudiums“; ein Bachelor allein genügt nicht. Docstring so fassen.

**11. Bezugsgröße 1:5 ist eine Lesart.** § 13 Abs 2 Z 3 sagt nicht, wozu das Verhältnis steht; „zu den Behandlungsstunden“ steht nur
in § 14 Abs 2. Im Abschnitt `## Lesarten` von `Ausbildung.lean` nennen.

**12. § 21 Abs 1 und 3.** `weiterbildungVoraussetzungErfuellt true false = true` bildet Abs 3 ab. Abs 1 nennt als Berechtigte nur
Berufsangehörige und Personen in Fachausbildung. Im Docstring sagen, dass nur die Voraussetzung des Abs 3 geprüft ist.

**13. Schreibfehler.** `Eintragung.lean`, Docstring von `wiederaufnahme`: „Die Für diese Funktion stehen“.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Neues Feld `fachspezifikumAufnahme`; die Sperre des § 61 Abs 3 prüft die Aufnahme, ohne Aufnahme und mit Beginn nach dem 1. Oktober 2030 `nichtGeregelt`. Beispiele. |
| 2 | `bestellungLaeuft` gibt vor der Bestellung `nein`. |
| 3 | `bestellungLaeuft` und `vorsitzBestellbar` geben vor dem 1. Oktober 2026 `none`. |
| 4 | `nichtAelterAlsDreiMonate` gibt eine Wertung: zwischen rechnerischem und nach § 33 Abs 2 AVG verschobenem Tag `offen`. |
| 5 | § 60 Abs 4 Z 2 verlangt Propädeutikum bis 30. September 2030 und nicht nach dem Beginn, Beginn bis 30. September 2038, sonst `nichtGeregelt`. |
| 6 | Nach dem 30. September 2030 `some false`, mit Grenzbeispielen. |
| 7 | Die drei Sätze sind als ausgewiesen gekennzeichnet und aus den Modultabellen genommen. |
| 8 | Docstring von `sprache_unerheblich` eingeschränkt. |
| 9 | Die widersprechenden `@nicht-modelliert`-Zeilen in `Pflichten.lean` gestrichen, Verweis auf `Eintragung.lean`. |
| 10, 12 | Docstrings ergänzt. |
| 11 | Als Lesart im Kopf genannt. |
| 13 | Schreibfehler behoben. |
