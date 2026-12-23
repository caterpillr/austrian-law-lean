# Bericht: Fristen der Fahrprüfung (FSG §§ 10, 11, 13), 23. 12. 2026

Branch `fsg-fristen`, erster Teil von Issue #986. Kein Mensch hat die rechtliche Richtigkeit geprüft. Der zweite Teil (Prüfungsfahrzeug nach § 7 FSG-PV) folgt in einem eigenen PR.

**Hinweis:** § 41b (dort 297 Tage), die Altfassungen und der Feststellungsantrag sind durch `reviews/2026-12-23-pr1292-maintainer.md` überholt.

## Die Fristen

| Norm | Definition | Art | Freier letzter Tag |
|---|---|---|---|
| § 10 Abs 4 Z 1: Antrag binnen 18 Monaten | `ohneGutachtenWiedererteilung` | Handlung, materiell (VwGH 2000/11/0081) | rückt (Art 5 EuFrÜb, Folgerung), Karfreitag `offen` |
| § 13 Abs 1 Satz 4: Antrag binnen zwei Wochen | `feststellungsantragRechtzeitig` | Handlung, Einordnung nicht entschieden | rückt; 24. 12. und Karfreitag `offen` |
| § 10 Abs 2: Ausbildung höchstens 18 Monate alt | `zulassungPraxis` | zwei Lesarten | bis zum nächsten Werktag `offen` |
| § 11 Abs 6 Satz 2: Theorie 18 Monate | `theorieGiltNoch` | zwei Lesarten | bis zum nächsten Werktag `offen` |
| § 11 Abs 6 Satz 1 und 3: Sperren | `wiederholungErlaubt`, `taeuschungWiederholungErlaubt` | Zeitablauf | rückt nicht |
| § 13 Abs 2: vorläufiger Führerschein vier Wochen | `vorlaeufigGilt` | Zeitablauf, „kann nicht verlängert werden“ | rückt nicht, unverändert |

## Zusätzlich gefunden

* **§ 11 Abs 6 gilt erst seit 1. 9. 2026 in dieser Fassung.** Davor waren es zwei Wochen statt zwölf Tagen und nach einer Täuschung neun Monate statt 18. Eine Übergangsregel fehlt in § 43 Abs 36.
* **Theorie vor dem 1. 10. 2006:** zwölf Monate statt 18.
* **Feststellungsantrag:** Die zwei Wochen gelten seit 11. 1. 2008.
* **§ 41b FSG:** Materiellrechtliche Fristen, die nach dem 13. 3. 2020 abliefen, konnten bis 31. 5. 2020 gehemmt sein, durch Verordnung bis längstens 31. 12. 2020. Ob die Beschränkungen im Einzelfall im Weg standen, ist nicht Eingabe: `offen`, höchstens 297 Tage lang.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine der bestehenden Antworten in `Fragen/Fahrpruefung` und `Fragen/Lenkberechtigung` geht anders aus. Die Antwort zur Zulassung nennt jetzt den Vorbehalt für freie letzte Tage.
* Neu ist `frage_wiedererteilung_wochenende`: Antrag am Montag, 13. 1. 2025, nach dem Ende am Sonntag genügt.

## Gesucht

Entscheidungstexte des VwGH und der Landesverwaltungsgerichte, Suchworte und Trefferzahlen im Kopf von `FSG/Pruefung`. Die Texte sind nach Stichworten durchsucht, nicht ganz gelesen. Zur Verschiebung einer dieser Fristen nichts gefunden.

## Prüfungen

* Bau der geänderten Module und aller Module, die sie direkt einbinden (`--wfail`): grün.
* Mutation der elf geänderten Definitionen: 109 gültige Mutanten, 108 getötet. Der letzte ist gleichwertig: In `fristVerschiebungOffen` ergibt ein Ende am Karfreitag bis zum nächsten Werktag `offen`, gleich ob die Notifikation `ja` oder `offen` ist.
* `check_sources.sh --ohne-tests` und die Selbsttests `verify/test_*.py`: ohne Fehler.
* `zitate_gate.py`: endet örtlich mit einer Meldung zu `BVG/Gleichheit`, das dieser PR nicht ändert.
* Nicht gelaufen: Gate, voller Build, Link-Check der Webseite.
