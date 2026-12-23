# Gegenlesen: Nachtrag Hundehaltung NÖ und Anfragen GOG-NR (23. 12. 2026)

## Gegenstand

`AustrianLawLean/NOeHHG/Nachweise.lean` (neu), `AustrianLawLean/GOGNR/Anfragen.lean` (§ 92 Abs 1 Satz 3 und 4),
`AustrianLawLean/NOeHHG/Fuehren.lean`, `AustrianLawLean/Fragen/HundefuehrenNoe.lean`,
`AustrianLawLean/Fragen/NationalratAnfragen.lean` und das Prüfblatt zum Paket. Geprüft durch Lesen gegen den
RIS-Text; kein Lean-Lauf.

## Eigene Antworten vor dem Lesen der Module (nur Normtexte)

* **a)** Allgemeine Sachkunde nicht nochmals (§ 4 Abs 2), auch beim Listenhund. Dort zusätzlich die erweiterte
  Sachkunde mit diesem Hund, mit Erleichterungen nach §§ 8 Abs 2, 3 („kann“) und 9 („nicht erforderlich“).
* **b)** Drei Monate, letzter Tag 30. 11. 2026. § 3 Abs 3 erfasst nur Tatsachen nach Abs 1 Z 1, nicht Zucht oder
  Abrichtung allein.
* **c)** 1,5 Mio. auf eigenen Namen genügt, wenn je Hund 725 000 Euro für Personen- und Sachschäden gedeckt und die
  Versicherung aufrecht ist. Alter Listenhund 2024: altes Recht (§ 13 Abs 7).
* **d)** Zulässig, wenn der Klub des Erstunterzeichners sein Verlangen noch hat (§ 92 Abs 1 Satz 3); fünf
  Unterschriften, vor Eingang in die Tagesordnung, Einlangen binnen zwei Monaten.
* **e)** § 13 Abs 10: 31. 5. und 1. 6. 2023 nicht „nach dem 1. Juni“, 2. 6. 2023 schon; der Text spricht vom Bescheid,
  nicht von der Rechtskraft. 24. 6. 2026 plus sechs Monate: 24. 12. 2026, nach § 33 Abs 2 AVG 28. 12. 2026.
  Versicherung: 1. 6. 2025 (Sonntag) noch altes Recht, 2. 6. offen, 3. 6. neues Recht.

## Funde

1. **Klasse 2: § 5 der Sachkundeverordnung fehlt.** `NOeHHG.Nachweise.stunden` (Zeile 214). Nach § 5 Abs 1 und 2 der
   NÖ Hundehalte-Sachkundeverordnung 2023 (`LNO40067185`) gelten als Nachweis der allgemeinen Sachkunde auch
   Veterinärstudium, Assistenz- und Therapiebegleithundeausbildung, Diensthundeführerausbildung,
   Begleithundeprüfungen, Jagdhundeprüfung, Rettungshundeprüfungen und gleichwertige Ausbildungen.
   Gegenbeispiel: Wer die BH-Prüfung hat, bekommt `stunden ⟨2026,12,23⟩ false false false = some ⟨3,0⟩`. Der
   Abschnitt `## Nicht modelliert` führt §§ 4 und 5 als „Bestätigungen“; § 5 ist keine Bestätigungsregel. Das
   Prüfblatt ordnet ihn ebenso falsch als „Katalog/Personen/Vordruck“ ein.

2. **Klasse 2: Die Ausnahmen des § 7 fehlen in allen neuen Funktionen.** `pflichten`, `stunden`,
   `versicherungGenuegt`, `strafbarOhneVersicherung`. § 7 (`LNO40062826`): „Die Bestimmungen der §§ 2 bis 6 finden
   keine Anwendung“ (Jagd-, Assistenz-, Therapiebegleit-, Diensthunde, Hirtenhunde u. a.). Gegenbeispiele für einen
   verwendeten Jagdhund: `stunden … true false false = some ⟨3,10⟩`, unversichert `some .nein`,
   `strafbarOhneVersicherung false true = true`. Weder Eingabe noch Annahme noch `## Nicht modelliert` nennt § 7
   (`Gefaehrlichkeit` führt ihn als Parameter `ausgenommen`). Das Prüfblatt sagt zu § 7 „keine Wirkung“; das ist
   falsch.

3. **Klasse 2: § 9 und § 8 der Verordnung widersprechen einander im Modell.** `theorieKannEntfallen`,
   `praxisKannEntfallen` (Zeilen 266, 271). Mit `gefaehrdungspotential := true, vergleichbar := .nein,
   mitAnderemHund := false, gleichwertig := .ja` ist `entbehrlich = .ja`, aber `theorieKannEntfallen = .nein` und
   `praxisKannEntfallen = .nein`. Ist die Ausbildung nach § 9 gar nicht erforderlich, kann jeder Teil entfallen.

4. **Klasse 3: `strafbarOhneVersicherung` (Zeile 370) übergeht § 13 Abs 7.** Für einen alten Listenhund ist bis
   1. 6. 2025 die Versicherung nach § 4 Abs 5 alter Fassung verlangt, und ein Verstoß steht in § 10 Abs 1 Z 18, nicht
   in Z 7. Die Funktion kennt weder den alten Listenhund noch den Tag, auch nicht den Geltungsbeginn. Ihr Eingang
   `versichertAusreichend : Bool` ist nicht mit `versicherungGenuegt` (`Option Wertung`) verbunden.

5. **Klasse 3: `meldung_unerheblich` ist ein `rfl`-Satz als Schlüsselsatz.** Er entfaltet nur die Definition (der
   zweite Parameter wird nicht gelesen), steht aber als „Rechtsprechungssatz“, im Befund und in der Modultabelle.
   AGENTS.md verlangt, solche Sätze als ausgewiesen zu kennzeichnen und nicht als Schlüsselsatz oder im Befund zu
   führen. Das Zitat aus LVwG-S-1455/001-2026 selbst stimmt mit dem Rechtssatz überein.

6. **Klasse 3: § 13 Abs 5 fehlt bei `stunden`.** Alte Hunde außerhalb der §§ 2 und 3 sind nicht zu melden. Die
   Funktion hat keine Eingabe dafür und gibt für einen seit 2020 gehaltenen solchen Hund `some ⟨3,0⟩` als „noch zu
   absolvieren“. Ob § 10 Abs 1 Z 5 trotzdem Sachkunde verlangt, ist eine Frage des Wortlauts; das Modell sollte sie
   nennen oder offen lassen.

7. **Klasse 3: Befund „die zehn Stunden mit dem Hund bleiben bei jedem Hund nach § 2 oder § 3“** (Zeile 77 ff.).
   Das widerspricht § 9 der Verordnung und § 13 Abs 8, die das Modul selbst abbildet. `erweiterte_je_hund` beweist nur,
   dass `allgemeineErworben` die erweiterten Stunden nicht ändert.

8. **Klasse 3: `frage_zweiter_biss` nennt die Annahme „ohne angegriffen oder provoziert“ nicht.** Die Frage sagt nur
   „erneut jemanden schwer gebissen“. Bei Angriff oder Provokation liegt keine Tatsache nach § 3 Abs 1 Z 1 vor, und
   das „Nein, drei Monate“ trägt nicht.

9. **Klasse 3: § 13 Abs 10 nach der Rechtskraft ist eine fest verdrahtete Lesart** (`pflichten`, Zeile 142). Der Text
   sagt „nach dem 1. Juni 2023 mittels Bescheid … festgestellt“. Bei einem Bescheid vom 30. 5. 2023, rechtskräftig am
   27. 6. 2023, gehen die Lesarten auseinander. Die Lesart steht nur im Dateikopf, nicht im Doc-Kommentar; es gibt
   keine Eingabe für das Bescheiddatum, kein `.offen` und keinen Satz, der den Unterschied zeigt.

10. **Klasse 4: `frage_haushaltsversicherung`.** Der zweite Satz der Antwort (alter Listenhund erst ab 3. 6. 2025) ist
    im Satz der Frage nicht mitbewiesen (nur `altListenhund = false`).

11. **Klasse 4: Befund „Sechs Monate, beim zweiten Mal drei“** nennt nur `monate_wie_nachweisfrist`. Dass nach dem
    Biss nur die Sachkunde verlangt ist, beweist `erneut_biss_nur_sachkunde`.

12. **Klasse 4: „darin wurde nichts gefunden“** (Zeile 69). Von 23 LVwG-Treffern zu § 3 wurden laut Kopf 10 gezeigt.
    Die Aussage gilt nur für die gelesenen.

13. **Klasse 4: Abgrenzungen.** `Fuehren`, `## Nicht modelliert` (Zeile 100), sagt weiter, die Übergangsbestimmungen
    des § 13 seien nicht modelliert; `Nachweise` bildet Abs 7, 8 und 10 ab. Die Straftatbestände zu den neu
    modellierten Pflichten (§ 10 Abs 1 Z 2, 3, 18, 19) sind nicht modelliert und in `Nachweise` nicht genannt.

14. **Klasse 4: §§ 57a, 57b GOG-NR nicht nur Redezeit.** `GOGNR.Anfragen`, `## Nicht modelliert` (Zeile 49), und das
    Prüfblatt nennen sie als Redezeitregeln. § 57b Abs 1 und 5 bestimmt, welche verlangte Debatte aufgerufen wird
    (an Tagen mit Dringlicher nur eine). Ein zulässiges Verlangen heißt also nicht, dass die Debatte stattfindet.

## Ohne Fund

* § 92 Abs 1 Satz 3 und 4 (`debatteMitUnterzeichnern`) und `frage_mitunterzeichnen` stimmen mit dem Text überein; die
  Lesart zu Klublosen ist genannt. Die fehlende Hemmung nach § 107 war schon ausgewiesen.
* Fristenden des § 3 (30. 11. 2026; 24. bis 28. 12. 2026 offen), die Grenztage zu § 13 Abs 10 nach der gewählten
  Lesart und zur Versicherung alter Listenhunde, die Mindestsumme je Hund und `frage_zweiter_hund` passen.
* Prüfblatt-Stichprobe: § 6 (Untersagung, Folge eines Verstoßes) trägt „keine Wirkung“; § 7 nicht (Fund 2); §§ 57a,
  57b nur eingeschränkt (Fund 14). Die wiederholte Abfrage „NÖ HundehalteG §4“, LVwG, gibt wie angegeben 8 Treffer.

## Erledigung

| Fund | Was geschah |
|------|-------------|
| 1 | § 5 der Verordnung als Eingaben `anerkannt` (Abs 1) und `gleichwertig` (Abs 2, Wertung) in `Nachweislage`; bei offener Gleichwertigkeit ist die allgemeine Stundenzahl `none`. |
| 2 | § 7 als Eingabe `ausgenommen` in `pflichten`, `stunden`, `versicherungGenuegt`, `ohneVersicherungZ7`; Satz `ausnahme_keine_pflichten`. |
| 3 | `theorieKannEntfallen` und `praxisKannEntfallen` schließen `entbehrlich` (§ 9) ein; Beispiel ergänzt. |
| 4 | `ohneVersicherungZ7` baut auf `versicherungGenuegt` auf und gibt für alte Listenhunde bis 2. Juni 2025 `none`. |
| 5 | `meldung_unerheblich` als ausgewiesen gekennzeichnet, aus Befunden und Modultabelle genommen. |
| 6 | Eingabe `altOhneListe` in `stunden`: nach § 13 Abs 5 `none`. |
| 7 | Befund nennt nur noch § 4 Abs 2 und die anderen Gründe. |
| 8, 10 | Fragen nennen die Annahmen; der Satz zum alten Listenhund ist mitbewiesen. |
| 9 | Bescheidtag als eigene Eingabe; liegen Bescheid und Rechtskraft auf verschiedenen Seiten des 1. Juni 2023, ist der Zusatz `offen` (`zusatz_offen_dazwischen`). |
| 11, 12, 13, 14 | Köpfe berichtigt. |
