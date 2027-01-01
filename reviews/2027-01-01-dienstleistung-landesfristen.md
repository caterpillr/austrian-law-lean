# Review: Fristen der Landesdienstleistungsgesetze Burgenland, Salzburg, Steiermark, Tirol

**Urteil: freigeben mit Nachbesserungen.** Kein falsches Ergebnis (Klasse 1) gefunden; zwei Punkte der Klasse 2 sollten vor dem Einreichen bereinigt werden.
Grundlage: die vier Gesetzestexte (Fassung 1. 1. 2027), eigene Rechnung vor dem Lesen des Codes; kein Build, kein RIS-Abruf.
Klasse 1 = falsches Ergebnis, 2 = falsche Lesart oder fehlende Ausnahme, 3 = Wortlaut und Dokumentation.

Eigene Rechnung, mit dem Modell übereinstimmend: fünfzehnter Werktag nach 1. 2. 2027 = 18. 2. (Samstag zählt) oder 22. 2.; drei Monate ab Antrag 1. 3. 2027 =
1. 6., mit drittem Werktag 4. 6.; ab 5. 3. = 5. 6. (Samstag, verschoben 7. 6.), mit drittem Werktag 9. 6. oder 10. 6.; vier Wochen ab 26. 2. 2027 = 30. 3.,
ab 2. 1. 2027 = 1. 2., ab 24. 11. 2029 = 27. 12. Die Antworten der acht Fragen stimmen, ausgenommen Salzburg (Fund 1).

## Funde

| # | Kl. | Stelle | Fund |
|---|---|---|---|
| 1 | 2 | `SbgLDLG.dritterWerktag`, `ausserhalb_abs2_offen`, `frage_slbg_beginn` | `offen` für nicht reglementierte Dienstleistungen ist zu vorsichtig. § 1 Abs 1 erfasst mit dem ganzen Gesetz alle Dienstleistungen, § 2 richtet den Ansprechpartner „für den Anwendungsbereich dieses Gesetzes“ ein; § 1 Abs 2 erstreckt den 2. Abschnitt zusätzlich auf die Berufsanerkennung (auch abhängig Beschäftigte). Richtig wäre `ja`. Die Antwort begründet nur mit Abs 2 und übergeht Abs 1. Wer bei `offen` bleibt, sollte Abs 1 nennen und sagen, was dafür spricht. |
| 2 | 2 | `LandesDLG.Fristen.beginnFrist` | Der dritte Werktag wird nur ab `einlangen` gezählt, nie ab einer Mängelbehebung, die selbst beim Ansprechpartner eingebracht wird. Antrag 1. 3., Verbesserung dort 1. 4. 2027, Bescheid 5. 7.: Modell `nein` und Fiktion `ja`; zählt man „nach der Einbringung“ auch für die Verbesserung, endet die Frist erst am 6. oder 7. 7. Die Lesart ist nirgends genannt. Nennen oder in diesem Fall `offen`. |
| 3 | 3 | `frage_bgld_entscheidungsfrist`, `frage_tirol_entscheidungsfrist` | „Bescheid vom 4. Juni“ ist das Datum der Ausfertigung; maßgeblich ist die Erlassung (Zustellung), so auch der Parameter `e`. Besser „am 4. Juni zugestellt“. |
| 4 | 3 | `site/beitraege/befunde/APneu.md` | „Dreimonatsfrist … gilt nur, soweit …“ ohne „wenn nichts anderes bestimmt ist“; Salzburg wird unbedingt zum dritten Werktag gezählt, während das Modul `offen` führt (hängt an Fund 1). |
| 5 | 3 | Module Bgld, Sbg, Tir, „Nicht modelliert“ | Dass der Anwendungsbereich (§ 1) vorausgesetzt wird, steht nur im Steiermark-Modul. |
| 6 | 3 | Prüfblatt | Bgld § 2 Abs 4 und Stmk § 5 Abs 4: der Werktagssatz ist Satz 3 bzw. der letzte, nicht Satz 2. Tir § 3 nennt eine Funktion `beginn`, die es nicht gibt. Slbg § 1 „Abs 2 begrenzt“ widerspricht dem Modul und Fund 1. Bgld § 1 „no effect“ trifft nur unter der Annahme aus Fund 5. |

## Prüfblatt, Stichprobe „no effect“

Nachgelesen bzw. nach Fristwörtern durchsucht: Slbg §§ 4 bis 9 und 11 bis 16, Stmk §§ 12 bis 17, Tir §§ 18 und 20: Die Behauptung stimmt (keine Frist in Tagen;
die Empfangsbestätigungen nennen nur Fristen). Bgld § 9 Abs 1 Z 1 verweist auf § 8 Abs 2 und 3, rechnet selbst keine Frist.

## Offene Punkte der früheren Reviews

Behoben: `vorgesehen` in `entscheidung`; Bescheid vor dem Antrag (`none`); 24. Dezember (`begehren` über `fristendeAvg33`, 27. 12. 2029); Eilausnahme in `frage_stmk_massnahme`
(Annahme genannt); `wartefristGewahrt` statt „zulässig“; Stichtag `none`; Steiermark-Antworten und veraltete Kommentare; Bedingungen in den Fragen.
Verschiebung der Behördenfrist bleibt `offen`, jetzt als Lesart genannt. Salzburg: das frühere `nein` ist weg, die Lesart selbst bleibt (Fund 1).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | `offen` bleibt: § 1 Abs 2 lässt beide Lesarten zu, eine offene Lesart entscheidet das Modell nicht. Antwort von `frage_slbg_beginn` nennt nun auch Abs 1. |
| 2 | `LandesDLG.Fristen.dreiMonateLesarten` rechnet den dritten Werktag auch nach dem mängelfreien Einlangen; Unterschied ist `offen`; Lesart im Dateikopf, Beispiel ergänzt. |
| 3 | Beide Fragen stellen auf die Zustellung ab; `e` im Dateikopf als Tag der Erlassung benannt. |
| 4 | Befundtext ergänzt. |
| 5 | Vorausgesetzter Anwendungsbereich unter „Nicht modelliert“ in den drei Modulen. |
| 6 | Prüfblatt berichtigt. |
