# Review: Straßengesetze NÖ, Burgenland, Salzburg (Anrainer)

Inoffiziell, keine Rechtsauskunft.

Geprüft: `AustrianLawLean/{NOeStrG,BgldStrG,SbgStrG}/Anrainer.lean`, `AustrianLawLean/Fragen/StrassenAnrainerOst.lean` gegen die gespeicherten Gesamttexte. Nicht gebaut, nichts abgerufen, Rechtssatzzitate nicht nachgeprüft (kein Zwischenspeicher gefunden). Die Antworten der Fragen standen beim Auslesen neben den Fragen, der Vergleich war also nicht blind. Am Gesetzestext gemessen stimmen ihre Ergebnisse; Einschränkungen unter 5 und 8 bis 10.

## Klasse 1
1. `BgldStrG/Anrainer.lean:237-245` (`schadenersatz`, `schaden_braucht_wesentliche_beeintraechtigung`): ohne wesentliche Beeinträchtigung sicher `nein`, "auch nicht bei Verschulden".
   § 34 Abs 6: "Wird durch solche Einwirkungen die ortsübliche Benützung des nachbarlichen Grundes wesentlich beeinträchtigt, hat der Nachbar Anspruch auf Schadenersatz ... nur dann, wenn ...". Für unwesentliche Beeinträchtigungen nennt der Satz keine Rechtsfolge; die Verschuldenshaftung nach allgemeinem Recht schließt er nicht ausdrücklich aus.
   Fix: in diesem Fall `offen` (oder eigener Ausgang "§ 34 Abs 6 regelt nichts"), Satz und Modultabelle anpassen; soll die Sperrwirkung eine Lesart sein, als solche nennen.

## Klasse 2
2. `SbgStrG/Anrainer.lean:71-73` (`antragRechtzeitig`): die Unterbrechung 2020 fehlt. § 16 Abs 2 ist eine Antragsfrist vor der Behörde; § 2 Abs 1 Z 1 COVID-19-VwBG rechnet 22. 3. bis 30. 4. 2020 nicht ein (im Repo z. B. `LandesVergabe/Nachpruefung.lean:72`). Kenntnis 1. 12. 2019, Antrag 15. 6. 2020: Modell `nein`, mit 40 zusätzlichen Tagen rechtzeitig.
   Fix: berührt die Frist diesen Zeitraum, zwischen beiden Enden `offen` (oder rechnen), mit Grenzbeispiel wie in `BglGVG/Verfahren.lean`.
3. `NOeStrG/Anrainer.lean:73,95-104` (`letzteWidersetzung`): nur die letzte Widersetzung ist Eingabe; liegt sie nach dem Stichtag oder nach Ablauf von 30 Jahren, gehen frühere verloren. Benützung seit 1996, Widersetzungen 2010 und 2027: am 1. 6. 2026 gibt das Modell `ja`, 2028 `offen`; beides müsste `nein` sein (§ 7 Abs 1 "mindestens dreißig Jahre lang", Unterbrechung 2010).
   Fix: `widersetzungen : List Datum` wie `vorkehrungen` im Burgenland.

## Klasse 3
4. `BgldStrG/Anrainer.lean:94-104`: ein 20-Jahres-Fenster, das ganz vor dem 1. 10. 2005 endet, wird nach neuem Recht sicher bejaht, auch wenn danach abgesperrt wurde (seit 1980, Absperrung 2006: `ja`). § 42 Abs 5 erhält nur "nach der alten Rechtslage gewidmete" Straßen; das alte Recht kennt das Modell nicht. Dass spätere Vorkehrungen die Widmung nicht aufheben, steht nicht unter `## Lesarten`, und NÖ gibt im Parallelfall `offen`.
   Fix: Fenster vor 1. 10. 2005 mit späterer Vorkehrung `offen`; die Lesart unter `## Lesarten` nennen.
5. `BgldStrG/Anrainer.lean:358-383` und `Fragen/StrassenAnrainerOst.lean:65-72`: die Zustimmung ist keine Eingabe. § 41 lit e "sofern keine Zustimmung zur Ausnahme vom Bauverbot vorliegt", § 34 Abs 1 "Die Straßenverwaltung kann Ausnahmen zustimmen"; mit Zustimmung bliebe das Ergebnis `bisEuro 2000`. Die Antwort sagt "wenn keine Zustimmung ... vorliegt", der Satz belegt das nicht.
   Fix: Feld `zustimmungOderAusnahme` (lit d, e, h erster Fall, i erster Fall, j, l) oder am `Tat`-Typ und unter `## Annahmen` sagen, dass jeder Tatbestand den Verstoß ohne Zustimmung voraussetzt.
6. Reine Entfaltungen als Schlüsselsätze in der Modultabelle: `schweigen_gibt_keine_zustimmung` und `wasser_nicht_vergolten` (`NOeStrG/Anrainer.lean:54`; "Schweigen" ist nicht einmal eine Eingabe), `gemeinde_mindestens_ein_drittel` und `vorsatz_nicht_nach_44` (`SbgStrG/Anrainer.lean:55`), `strafrahmen_hoechstens` (`BgldStrG/Anrainer.lean:55`).
   Fix: im Docstring als ausgewiesen kennzeichnen und in der Tabelle durch Grenzsätze ersetzen (z. B. `planungsgebiet_grenzen`, `drei_jahre_grenze`, `zwanzig_jahre_grenze`).
7. `NOeStrG/Anrainer.lean:336-346`: "Das Gesetz sagt dort nichts zur Vergütung". § 14 Abs 4 Satz 2 "Einen nicht behebbaren Schaden hat der Straßenerhalter zu vergüten" hat selbst keine Einschränkung; dass er nur an Satz 1 (Abs 1, Abs 2 Z 1 und 2) anschließt, ist eine Lesart.
   Fix: unter `## Lesarten` mit Gegenlesart nennen, Docstring abschwächen ("nach der Lesart des Modells").

## Klasse 4
8. `Fragen/StrassenAnrainerOst.lean:31,44`: die Fragen nennen das Land (Niederösterreich) nicht. Fix: "in Niederösterreich" ergänzen.
9. Ebd. :20-23: "ab dem 10. 5. 2026" setzt den Beginn 10. 5. 1996 voraus, die Frage sagt nur "seit 1996". Fix: Tag in die Frage.
10. Ebd. :57: "nicht bloß vorübergehend und unerheblich" ist missverständlich. Fix: "weder bloß vorübergehend noch unerheblich".
11. `SbgStrG/Anrainer.lean:122`: `zulassungPflicht` gibt für unberührte Arbeiten `ja`, obwohl sie keiner Zulassung bedürfen. Fix: `massnahmeZulaessig`.

## Erledigung

* 1 behoben: ohne wesentliche Beeinträchtigung `offen` (`schaden_ohne_beeintraechtigung_offen`).
* 2 behoben: berührt die Frist den Zeitraum 22. März bis 30. April 2020, ist ein späterer Antrag `offen`.
* 3 behoben: Liste der Widersetzungen (`fristbeginn`), Beispiel mit 2010 und 2027.
* 4 behoben: ein vor dem 1. Oktober 2005 beendeter Zeitraum mit späterer Absperrung ist `offen`; Lesart im Kopf.
* 5 behoben im Text: Die Tat ist als Verstoß vorausgesetzt (Docstring von `Tat`, Antwort nennt die Annahme).
* 6 behoben: reine Entfaltungen als „Ausgewiesen“ gekennzeichnet und aus der Modultabelle genommen.
* 7 bis 11 behoben.
