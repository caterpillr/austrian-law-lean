# Review: Tiroler Bergsportführergesetz, Fortbildung, Befugnisumfang, Ausflugsverkehr, Strafen (30. 12. 2026)

Keine Rechtsauskunft. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Gesetzestext, frühere Fassungen und
Fragen ohne Antworten, dann der Diff. Geprüft durch Lesen; Gate und Build nicht ausgeführt, RIS nicht abgerufen.

## Ergebnis

Ein Fund der Klasse 1, drei der Klasse 2, sechs Kleinigkeiten. Die Antworten der sechs Fragen und die Grenztage (vier Jahre, 65,
drei Jahre Anwärter, drei Jahre Disziplinar, Fassungsgrenzen) stimmen mit den eigenen Antworten überein, unter den genannten Lesarten.

## Funde

1. **Klasse 1 · `TirBSFG/Befugnisse.lean`, `bergwandern` (Winter, `.weg`).** Im Winter wird `hoechstensRot` nicht gelesen.
   `bergwandern ⟨2027,1,15⟩ .winter (.weg false true) .ja = .erfasst`, derselbe Weg im Sommer `.nichtErfasst`. § 15 Abs 1 Satz 2
   („Im Winter dürfen nur …“) schränkt Satz 1 ein und erweitert ihn nicht: Auch im Winter gilt die Grenze „rot“ (lit a kommt hinzu).
   Richtig: erfasst nur bei `rot && m` und Lawinenwertung. `sommer_winter_unterschied` (dritte Zeile, `.weg false true` = `.offen`)
   muss `.nichtErfasst` ergeben. Bei `.gletscher true` (lit c) prüfen, ob Satz 1 ebenso gilt, und die Lesart nennen.
2. **Klasse 2 · `TirBSFG/Strafen.lean`, `disziplinarZulaessig`.** § 35 Abs 1 trifft nur „Mitglieder des Tiroler
   Bergsportführerverbandes“; die Mitgliedschaft ist keine Eingabe. Für ein Nichtmitglied mit Verstoß liefert das Modell `some true`.
3. **Klasse 2 · ebenda.** § 35 Abs 9 Satz 2: Erkenntnis nur nach mündlicher Verhandlung und auf Grund ihres Ergebnisses. Weder Eingabe
   noch Annahme noch unter „Nicht modelliert“ ausdrücklich (nur „Verfahren“ bei Abs 2 bis 5, 7, 8), trotzdem heißt das Ergebnis
   „zulässig“. Als Eingabe führen oder die Funktion enger benennen.
4. **Klasse 2 · `TirBSFG/Befugnisse.lean`, Kopf Annahme 5.** „das Modell führt sie als Eingabe `gemeldet`“: Eine solche Eingabe gibt es
   nicht (`bergfuehrerAnwaerter` hat vier Parameter, keiner für die Meldung). Die Meldung nach § 14 Abs 2 Satz 2 ist nicht modelliert;
   Satz berichtigen und unter „Nicht modelliert“ führen.
5. **Klasse 3 · `TirBSFG/Befugnis.lean`, Kopf „Nicht modelliert“.** Veraltet: „§ 37 und § 36a: Strafbarkeit … nicht modelliert“,
   „Disziplinarstrafe, § 35, nicht modelliert“ und „§ 35 …, nicht die modellierten Paragraphen“ widersprechen dem neuen `Strafen.lean`.
6. **Klasse 3 · `TirBSFG/Fortbildung.lean`, `zaehlt`.** Die Veranstaltung wird nicht gelesen (Scheinparameter, AGENTS.md 3.2), und
   `pflicht` ruft `zaehlt` nicht auf. `ersatz_allgemein` beweist nur die Definition; im Docstring so ausweisen.
7. **Klasse 3 · ebenda, Annahme 1 (vier Jahre ab letzter Teilnahme).** Feste Lesart mit `.versaeumt`, ohne Satz, der den Unterschied zur
   Gegenlesart an einem Beispiel zeigt (AGENTS.md „Offene Lesarten“). Dasselbe bei `bergwandern`, Gletscher im Winter (Annahme 2: lit c
   verdrängt lit b); `frage_winter_gletscher` antwortet ohne diesen Vorbehalt.
8. **Klasse 3 · `TirBSFG/Befugnisse.lean`, `befugnisNachAbs5Noetig`.** Kein Stichtag, obwohl der Kopf § 25a „davor `nichtGeregelt`“ nennt
   (vor 3. 7. 2021 stand die Ausnahme in Abs 4).
9. **Klasse 3 · `TirBSFG/Strafen.lean`, `disziplin_verjaehrt_ab_tag_nach_drei_jahren`.** Der Name ist allgemein, bewiesen ist ein Datumspaar
   (15. 6. 2023 / 16. 6. 2026). Allgemein über `tat` beweisen oder als Grenzbeispiel benennen.
10. **Klasse 3 · Arbeitsdatei `UEBERSICHT.md` (geplante Zeile `site/betraege.md`).** Nennt `TirBSFG.Strafen.strafe_grenze`; der Satz heißt
    `tirbsfg_strafe_grenze`. Die dort geplanten Zeilen für `site/` stehen noch nicht im Diff.

## Geprüft ohne Fund

* §§ 13, 25, 25j: Ersatzveranstaltungen, Altersbefreiung nur Berg- und Schiführer und Sportkletterlehrer, Verhinderung.
* §§ 9, 17, 22, 25c: Entzug ab dem dritten Versäumnis, nicht für Bergwanderführer. §§ 2a, 14 Abs 3, 25a Abs 1 und 5, 25d, 37 lit a.
* Frühere Fassungen §§ 13, 14, 25, 25a, 35, 37: passen zu den Fassungsgrenzen.
* `PRUEFBLATT.md`, Stichproben „keine Wirkung“: §§ 5 bis 7, § 25k, § 38 nachgelesen; die Einstufung trägt für die modellierten Fragen.
  § 16 verweist tatsächlich nicht auf § 4 Abs 4.
* Rechtsprechung: Die Zählung in `INDEX.md` (Vwgh 5, Lvwg 13 + 1, Vfgh 0, Justiz 0) und die Liste (keine Entscheidung zu §§ 2a, 25,
  25a, 25d, 25j, 35) passen zum Prüfblatt; die Wortlaute von Ra 2016/10/0061 L02 bis L04 stimmen mit den gespeicherten Rechtssätzen.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 Winter ohne Schwierigkeitsgrenze (`bergwandern`) | behoben: im Winter rot und mittelschwierig nötig, Lesart im Kopf, Sätze angepasst |
| 2 Mitgliedschaft (`disziplinarZulaessig`) | behoben: Eingabe `mitglied` |
| 3 Mündliche Verhandlung | behoben: Eingabe `verhandelt` |
| 4 `gemeldet` im Kopf | behoben: Kopf sagt, dass die Meldung nicht geprüft wird |
| 5 Veraltete Angaben in `Befugnis.lean` | behoben |
| 6 `zaehlt` ohne Wirkung | gestrichen; die ersetzenden Veranstaltungen stehen bei der Eingabe `letzte` |
| 7 Gegenlesarten ohne Satz | Vier Jahre: `tirbsfg_ohne_teilnahme` zeigt, dass ohne Teilnahme nichts entschieden wird; Gletscher: Frage sagt „nennt das Gesetz“, Lesart im Kopf; kein eigener Satz zur Gegenlesart |
| 8 Stichtag bei § 25a Abs 5 | behoben: `befugnisNachAbs5Noetig` mit Stichtag, `none` davor |
| 9 Satzname | behoben: allgemeiner Satz `disziplin_verjaehrt_nach_drei_jahren` |
| 10 Arbeitsdatei | berichtigt |
