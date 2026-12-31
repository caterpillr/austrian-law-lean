# Semantische Prüfung: Tiroler Sozialbetreuungsberufe, §§ 9 und 12 bis 34 der Ausbildungsverordnung (31. Dezember 2026)

**Gegenstand:** `TirSBBAV/Pruefungen.lean`, `TirSBBAV/Abschluss.lean`, `TirSBBAV/Aufschulung.lean`, die geänderten Zeilen in
`TirSBBAV/Ausbildung.lean` und die neuen Fragen in `Fragen/SozialbetreuungsberufeTirol.lean`.

**Vorgehen:** Zuerst nur Normtext (TSBB-AV §§ 9, 12 bis 34; TSBBG §§ 31 bis 33, 48, 52 bis 54) und die Fragen ohne Antworten
gelesen, eigene Antworten und Grenztage notiert, dann die Module verglichen. Ältere Fassungen (§§ 9, 22, 23, 31, 32 der
Verordnung, §§ 48, 52 des Gesetzes) aus dem Zwischenspeicher. Keine neue RIS-Abfrage, die Rechtsprechungssuche ist nicht
wiederholt. Der Build wurde nicht laufen gelassen.

**Ergebnis:** Kein Fund der Klasse 1. Die Zahlen, Fristen und Schwellen stimmen mit dem Normtext überein. Es bleiben falsche
oder zu weite Aussagen in Köpfen und Befunden und kleinere Unschärfen.

## Grenztage (eigene Rechnung gegen Modell)

| Stelle | Fall | eigenes Ergebnis | Modell |
|---|---|---|---|
| § 9 Abs 4 | lit d ab 1. März 2026, letzter Tag 28. Februar / 1. März 2027 | ja / nein | ja / offen (Fund 9) |
| § 12 Abs 4 | Theorie ab 1. September 2026, Praktikum 31. Oktober / 1. November | nein / ja | gleich |
| § 13 Abs 4 | Prüfung 30. Juni 2026, Bekanntgabe 16. / 17. Juni | ja / nein | gleich |
| § 16 Abs 1 | 10 / 11 von 30 Stunden | keine / Dispensprüfung | gleich |
| § 19 Abs 1 | Prüfung 1. Juni 2026, Wiederholung 14. / 15. / 16. Juni | nein / zweifelhaft / ja | gleich |
| § 20 Abs 1 | Grund fällt am 1. Juni 2026 weg, 29. / 30. Juni | ja / nein | gleich |
| § 20 Abs 1 | Grund fällt am 2. Mai 2026 weg, Ende Samstag 30. Mai | bis 30. Mai ja, 1. Juni offen | entspricht dem Muster des Moduls |
| § 22 Abs 5 | Prüfung 1. Juni 2026 | erste bis 27. Juli, zweite bis 24. August | gleich |
| § 23 Abs 3 | Ende 30. Juni 2026 | Klausur ab 19. Mai, mündlich 16. oder 17. bis 30. Juni | 19. Mai; 16. und 30. Juni offen |
| § 27 Abs 4 | Prüfung 1. Juni 2026 | bis 1. Juni 2076 | entsprechend |
| § 31 Abs 4 | Abschluss 1. Juni 2026 | 15. Juni ja, 16. Juni nein | gleich |

Die Lücke zwischen § 24 und § 21 (`luecke_vier_teilpruefungen`) ist nach dem Wortlaut echt: Zwei Gegenstände nach § 19 Abs 3
und zwei nach § 20 Abs 2 sind nach § 24 Abs 1 und 2 zu viele, erreichen aber weder § 21 Abs 1 lit a (drei) noch lit b (mehr
als drei). Dasselbe gilt für 1 und 3 sowie 2 und 3.

## Klasse 2 (falsche Aussage)

1. **`Aufschulung.lean`, Geltungsbeginn (Zeile 19 bis 21):** „Deshalb rechnet `stundenUebersicht` mit dem Beginn des
   Lehrgangs.“ Das folgt nicht. Die Funktion liest den Beginn nur gegen 20. August 2016 und 23. August 2019 und gibt kein
   Ziel (BA oder BB) aus; die Änderung des § 52 Abs 2 im Mai 2025 wirkt nirgends auf sie.
   **Vorschlag:** Satz ersetzen durch: Die frühere Fassung des § 52 Abs 2 (LTI40026083) nennt im Einleitungssatz BB, in
   lit a aber den Lehrgang BA; an den Stundenzahlen ändert das nichts. Die Daten in `stundenUebersicht` sind die
   Inkrafttreten der Fassungen des § 32 der Verordnung.
2. **`Abschluss.lean`, Geltungsbeginn (Zeile 24):** „Für frühere Tage antworten die datierten Funktionen mit `offen`.“
   `klausurNichtZuFrueh` und `aufbewahrungspflicht` sind datiert, liefern `Bool` und prüfen den Geltungsbeginn nicht:
   `klausurNichtZuFrueh ⟨2009,5,19⟩ ⟨2009,6,30⟩ = true`.
   **Vorschlag:** „die datierten Funktionen mit dreiwertigem Ergebnis“ und die zwei Ausnahmen nennen, oder beide auf
   `Wertung` mit `inKraft` umstellen.
3. **`Abschluss.lean`, Befund „Beste Noten nach Wiederholung“ (Zeile 33) und `beste_note_nach_wiederholung` (Zeile 213):** Der
   Befund nennt zwei Gründe (Wiederholung nach § 25 Abs 2 oder Teilprüfung nach § 19 Abs 3), der Satz beweist nur den ersten
   (`stufeZulaessig s true false`).
   **Vorschlag:** `(w t : Bool) (hwt : (w || t) = true) (h : stufeZulaessig s w t = true)`.

## Klasse 3

4. **`nichtantretenHauptpruefung` (`Abschluss.lean` Zeile 232):** § 28 Abs 2 sagt „nicht bestanden“; das Ergebnis heißt
   `Nichtantreten.nichtGenuegend` (die Note des § 20 Abs 3), das Beispiel hält `.nichtGenuegend` fest.
   **Vorschlag:** eigener Ergebnistyp (`nachholen`, `nichtBestanden`, `offen`) oder `Erfolg.nichtBestanden`.
5. **Übergangsbestimmung fehlt (Köpfe von `Pruefungen.lean` und `Abschluss.lean`):** Art II Abs 2 LGBl. Nr. 43/2025 (im RIS
   beim Gesetzeskopf der Verordnung unter ‚Beachte‘): Auf beim Inkrafttreten noch nicht abgeschlossene Ausbildungen zum
   Fach-Sozialbetreuer BB ist die Verordnung in der Fassung LGBl. Nr. 107/2019 weiter anzuwenden. „§ 9 gilt in der Fassung
   seit 31. Mai 2025“ und dasselbe zu §§ 22, 23 stimmt für diese Lehrgänge nicht. An den hier gerechneten Zahlen ändert sich
   nach den Vorfassungen LTI40029160, LTI40029173 und LTI40029174 nichts.
   **Vorschlag:** einen Satz dazu in beide Abschnitte; ob `Ausbildung.lean` (Fach BB) betroffen ist, gesondert prüfen.
6. **Frage `frage_tir_auszeichnung_nach_wiederholung`:** ‚nach einer Wiederholung einer Teilprüfung‘ lässt sich auch als
   Wiederholung der schriftlichen oder mündlichen Diplomprüfung (§ 23 Abs 4) lesen. Diese nennt § 26 Abs 2 nicht; dort gäbe
   die Antwort ‚Nein‘ nicht (das Modell selbst: `stufeZulaessig .ausgezeichnet false false = true`).
   **Vorschlag:** ‚einer zusätzlichen Teilprüfung in einem Ausbildungsgegenstand‘ fragen und in der Antwort sagen, dass
   § 26 Abs 2 die Wiederholung der Diplomprüfung selbst nicht nennt. Dass sie die besten Stufen nicht ausschließt, ist ein
   Umkehrschluss und im Modell als solcher nicht ausgewiesen.
7. **`angerechneteNoten` (`Pruefungen.lean` Zeile 181):** § 9 Abs 6 Satz 4 rechnet positiv absolvierte Einzelprüfungen
   **und Praktika** an; die Funktion nimmt nur `List Note`, der `@key` beansprucht den ganzen Satz.
   **Vorschlag:** zweite Liste `List Praktikumsnote`, gefiltert mit `Praktikumsnote.positiv`.

## Klasse 4

8. **Unmögliche Stundenzahlen:** `ausbildungWiederholen` mit `versaeumteUE := 1, gesamtUE := 0` (oder mehr versäumt als
   gesamt) gibt `.wiederholen`; `dispensNach16` fängt denselben Fall mit `offen` ab. **Vorschlag:** in `grundNachLitF`
   ebenso `offen`.
9. **§ 9 Abs 4:** Mit `beginn` als erstem und `letzterTag` als letztem Tag der Unterbrechung sind 1. März 2026 bis
   1. März 2027 ein Jahr und ein Tag. `offen` ist eher zu weit; wenn es bleibt, die Lesart (Beginn als Ereignistag) nennen.
10. **Zitat nicht wörtlich (`Pruefungen.lean` Zeile 254):** „mehr als ein Drittel“; im Text steht „mehr als einem Drittel“.
11. **§ 32 Abs 3:** Die Modulzahlen sind ein „Mindestausmaß“, die Praxis „zumindest 400 Stunden“; Befund und
    `Umfang ⟨400, 400⟩` sagen das nicht. ‚gleich viel wie die praktische Ausbildung‘ vergleicht Unterrichtseinheiten mit
    Stunden. **Vorschlag:** ‚mindestens‘ ergänzen, den Vergleich streichen.
12. **§ 25 Abs 2 Satz 2** (Fristen der §§ 22 und 23 Abs 5 und 6 sinngemäß für die Wiederholung der Teilprüfungen) ist weder
    gerechnet noch unter ‚Nicht modelliert‘ genannt, der `@key` beansprucht den Absatz. **Vorschlag:** im Doc-Kommentar auf
    `ersteWiederholungRechtzeitig` und `zweiteWiederholungRechtzeitig` verweisen und ein Beispiel dazu.
13. **§ 21 Abs 1 lit c gegen § 18 Abs 2:** Ob ein nicht bestandenes, dann erfolgreich wiederholtes Praktikum noch als eines
    der zwei zählt, ist eine Lesart; `praktikaNichtBestanden` sagt nicht, welche gemeint ist. **Vorschlag:** im Feldkommentar
    nennen.
14. **Höchstfristen:** `ersteWiederholungRechtzeitig` und `nachholungRechtzeitig` prüfen nur die äußerste Grenze. ‚Zum
    ehestmöglichen Termin‘ (§ 20 Abs 1) und die Verhinderung nach § 28 Abs 1 (die Acht-Wochen-Antwort in
    `frage_tir_fachpruefung_wiederholung` gilt ohne sie) bleiben unerwähnt. **Vorschlag:** ein Halbsatz in der Antwort und im
    Doc-Kommentar.
15. **`Abschluss.lean`, Befund zur Lücke:** ‚Neben Teilprüfungen nach § 19 Abs 3 dürfen insgesamt nur drei stehen‘ ist
    missverständlich. **Vorschlag:** ‚Zusammen mit denen nach § 19 Abs 3 sind höchstens drei zulässig‘.

## Ohne Befund

Die übrigen neuen Fragen (Einzelprüfung, Fehlzeiten, Nichtantreten, Aufschulung) stimmen mit den eigenen Antworten überein.
Die Stichtage 23. Juli 2010, 20. August 2016 und 23. August 2019 sowie die Aussagen zu den Vorfassungen der §§ 9, 22, 23, 31
und 32 sind mit den gespeicherten Dokumenten vereinbar. Die übrigen Zitate „…“ finden sich im Normtext (innere
Anführungszeichen als ‚…‘).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Satz im Kopf von `TirSBBAV/Aufschulung.lean` ersetzt: Vorfassung nennt einleitend BB, in lit a BA; Stichtage sind die Fassungen von § 32. |
| 2 | `klausurNichtZuFrueh` und `aufbewahrungspflicht` geben `Wertung` und antworten vor dem 23. Juli 2010 `offen`; Beispiele dazu. |
| 3 | `beste_note_nach_wiederholung` gilt für jede der beiden Wiederholungen. |
| 4 | Eigener Ergebnistyp `Hauptpruefungsfolge` mit `nichtBestanden`. |
| 5 | Art II Abs 2 LGBl. Nr. 43/2025 in den Köpfen von `Pruefungen`, `Abschluss` und `Ausbildung`; dort auch die abweichenden Stunden der Basisversorgung. |
| 6 | Frage auf die zusätzliche Teilprüfung eingegrenzt, Antwort nennt den Unterschied. |
| 7 | `angerechneteLeistungen` nimmt Einzelprüfungen und Praktika. |
| 8 | Unmögliche Stundenzahlen geben `offen`. |
| 9 | Lesart im Doc-Kommentar von `unterbrechungDauerZulaessig` genannt; Ergebnis bleibt `offen`. |
| 10 | Zitatform in `dispens_drittel_grenze` berichtigt. |
| 11 | Mindestausmaß genannt, Vergleich von Einheiten mit Stunden gestrichen. |
| 12 | Sinngemäße Anwendung der §§ 22 und 23 Abs 5 und 6 bei `teilpruefung20Wiederholbar` genannt. |
| 13 | Offene Frage im Feldkommentar `praktikaNichtBestanden` genannt. |
| 14 | „ehestmöglich“ bei `nachholungRechtzeitig` genannt; die Funktion prüft nur die Höchstfrist. |
| 15 | Befund zur Lücke umformuliert. |
