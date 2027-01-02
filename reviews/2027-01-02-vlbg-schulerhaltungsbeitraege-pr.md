# Semantische Prüfung: Vorarlberger Schulerhaltungsgesetz, Schulerhaltungsbeiträge (§§ 20 bis 22)

Keine Rechtsauskunft. Stand der Prüfung: 2. Jänner 2027.

Geprüft: `AustrianLawLean/VlbgSchulerhaltungsG/Beitraege.lean`, `AustrianLawLean/VlbgSchulerhaltungsG/Verfahren.lean`,
`AustrianLawLean/Fragen/VlbgSchulerhaltung.lean` gegen die Gesamtfassung (Gesetzesnummer 20000206, §§ 1 bis 3, 9, 11 bis 14,
16 bis 41) und die früheren Fassungen von § 20 (`LVB40036088`) und § 22 (`LVB40002973`). Es wurde nicht gebaut; die Aussagen
über Ergebnisse folgen aus dem Lesen der Definitionen.

## Ergebnis

Kein Fund der Klassen 1, 2 oder 3. Vier kleine Unschärfen (Klasse 4).

Die Antworten der fünf Fragen entsprechen dem Wortlaut. Nachgerechnet: die Fristenden (28. Februar 2027 Sonntag, 29. Februar
2028 Dienstag, 15. März 2027 Montag, sechs Wochen ab 15. Februar 2027 am Ostermontag), die Kopfquote, zwei Drittel durch 15
Jahresraten (Nenner 45) und die Beispiele an den Randjahren.

## Funde

| Nr | Klasse | Stelle | Quelle | Befund | Vorschlag |
|---|---|---|---|---|---|
| 1 | 4 | `Verfahren.einwendungenRechtzeitig` und Kopf, Abschnitt „Geltungsbeginn“ | § 22 Abs 3 | Der Kopf sagt, eine verspätete Einwendung, deren Frist die Zeit vom 22. März bis 30. April 2020 berührt, sei `offen`. Bei Zustellung am 21. Februar 2020 endet der Monat am Samstag, 21. März; in der verschobenen Lesart, die das Modul selbst rechnet, am Montag, 23. März. Die Frist berührt damit das Fenster, die Bedingung `Datum.le ⟨2020, 2, 22⟩ zustellung` erfasst sie aber nicht: Am 24. März 2020 ergibt sich `nein` statt `offen`. | Untergrenze auf den 21. Februar 2020 setzen und ein Beispiel für diesen Tag ergänzen. |
| 2 | 4 | `Beitraege.konkludente_zustimmung_genuegt_nicht`, `muendliche_vereinbarung_ohne_wirkung`, `schulerhalter_zahlt_keinen_beitrag` | § 20 Abs 5 bis 7 | Die Sätze entfalten nur die Definition, sind aber nicht so gekennzeichnet; der erste steht zudem im Abschnitt „Befunde“. | Im Docstring als ausgewiesen kennzeichnen (entfaltet die Definition). |
| 3 | 4 | Kopf `Beitraege`, „Befunde“, zweiter Punkt | § 20 Abs 7 | „Gibt es eine rechtsgültige schriftliche Vereinbarung, rechnet §§ 21 und 22 nicht“ ist kein vollständiger Satz. | „… richten sich die Beiträge nach ihr, nicht nach §§ 21 und 22; eine mündliche ändert nichts.“ |
| 4 | 4 | Kopf `Verfahren`, `@nicht-modelliert 20000206/p22/abs5` | § 22 Abs 5 | Als Grund steht „keine Frist und keine Rechenregel“. Satz 2 hat aber eine eigene Rechtsfolge: Zahlungsaufforderung oder schriftliche Einigung gelten als Rückstandsausweis. | Grund um diese Rechtsfolge ergänzen (bewusst nicht modelliert, Vollstreckung). |

## Weitere Prüfschritte

* Verordnungen zum Gesetz und neuere Kundmachungen mit Bezug zur Schulerhaltung: nichts gefunden.
* Als ohne Wirkung eingestufte Abschnitte nachgelesen: §§ 12 bis 16 (Aufwand und Einnahmen sind Eingaben), § 11 (ganztägige
  Schule, keine Beitragsregel), §§ 23 bis 28c (keine Beitragsregel für Gemeinden). Einstufung bestätigt.
* § 20 bis 31. August 2021 weicht nur bei der Zustimmung (ohne ‚bescheidmäßig erteilter‘) ab; § 22 Abs 1 und 2 der Fassung
  2014 bis 2018 lauten wie heute. Beides deckt sich mit den Modulköpfen.
* Nicht nachprüfbar: Der Text der Entscheidung LVwG-339-1/2020-R9 lag bei dieser Prüfung nicht vor. Wortlaut des Rechtssatzes,
  Zulassung der Revision und die Aussage zur früheren Zahlung sind hier nicht bestätigt.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | Fenster für Zustellungen beginnt am 21. Februar 2020. |
| 2 | Die drei Sätze sind als ausgewiesen gekennzeichnet. |
| 3 | Satz im Kopf berichtigt. |
| 4 | Begründung nennt den Rückstandsausweis. |

## Nachtrag der Schlussprüfung

| Klasse | Fund | Was getan wurde |
|---|---|---|
| 1 | `zustimmungGenuegt`: Die Novelle LGBl. Nr. 2/2022 wurde am 18. Jänner 2022 kundgemacht und gilt rückwirkend ab 1. September 2021. Eine in dieser Zeit ohne Bescheid erteilte Zustimmung ergab `nein`. | Vom 1. September 2021 bis 18. Jänner 2022 `offen`; Beispiele an den Grenzen. |
| 2 | Befund auf der Webseite schrieb dem Rechtssatz eine Zahlungspraxis der Gemeinde zu; er betrifft die Praxis der Behörde. | Berichtigt. |
