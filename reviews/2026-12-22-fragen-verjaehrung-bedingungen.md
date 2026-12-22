# Gegenprüfung: Fragen Lebensmittel, Mutterschutz, WaldBegriff (Verjährung, Bedingungen)

Stand 22. 12. 2026. Geprüft: die vier geänderten Antworten gegen Normtexte, Modulköpfe, Definitionen und
RIS-Rechtssätze (`MuttSchG §10`, `MuttSchG §12`, Justiz, je die ersten zehn). Lean nicht neu gebaut.
Keine verdrehten Ungleichungen. Nichts geändert.

## Bestätigt

* `frage_mindeststrafe_alttat`: 15. 6. 2024 ist ein Samstag, letzter Tag 17. 6. 2024. Bei 905 Tagen Ende am
  Montag, 7. 12. 2026; bei 906 rechnerisch 8. 12. (Feiertag), also 9. 12. Die Sätze belegen beide Seiten.
* `frage_strafverfuegung_nach_einem_jahr`: Ende Donnerstag, 9. 12. 2027; 10. 12. verjährt; mit früherer Handlung nicht. Alle drei belegt.
* `frage_entlassung`: Zitat aus § 10 Abs 2 wörtlich richtig; Analogie und Lesart sind gekennzeichnet.
* `frage_schmaler_streifen`: § 4 Abs 1 Z 2 samt Satz 2 richtig wiedergegeben; beide Ausgänge belegt.

## Funde

### Klasse 2: ärztliche Bestätigung fehlt (`AustrianLawLean/Fragen/Mutterschutz.lean`, `frage_entlassung`)

Die Antwort lässt die bloße Mitteilung genügen und sagt, bei der Kündigung gelte § 10 Abs 2 unmittelbar.
OGH RS0111397 (9ObA303/98v u. a.): Die Bekanntgabe umfasst den Nachweis durch ärztliche Bestätigung; beide
Schritte sind kumulativ Voraussetzung des Kündigungsschutzes nach § 10 Abs 2, müssen aber nicht gleichzeitig
gesetzt werden. Gegenbeispiel: Mitteilung am zweiten Tag, Bestätigung wird nie vorgelegt: kein Schutz, obwohl
die Antwort ihn zusagt. Vorschlag: den Nachweis nennen (§ 10 Abs 2 Satz 3: „durch eine Bestätigung des Arztes“,
oder Geburtsurkunde); für die Entlassung als Analogie kennzeichnen.

### Klasse 3: Verfolgungshandlung ohne Tatbezug (`AustrianLawLean/Fragen/Lebensmittel.lean`, `frage_strafverfuegung_nach_einem_jahr`)

„eine Verfolgungshandlung gegen die Person“ genügt nicht: Sie muss die Person als Beschuldigten wegen dieser Tat
betreffen und die Tat ausreichend konkretisieren (§ 32 Abs 2 VStG; `VStG/Verjaehrung.lean`, „Nicht modelliert“,
§ 44a VStG). Gegenbeispiel: Ladung am 1. 3. 2027 wegen eines anderen Vorwurfs: Am 10. 12. 2027 bleibt es bei
der Verjährung. Vorschlag: „wegen dieser Tat gegen Sie als Beschuldigte“.

### Klasse 4

1. `frage_entlassung`: „`nachgemeldet` steht für die so verstandene rechtzeitige Mitteilung“ weicht vom
   Docstring des Feldes `Verfahren.nachgemeldet` und vom Kopf von `MSchG/Entlassungsschutz.lean` ab („binnen fünf
   Arbeitstagen“). Kein Satz modelliert die Nachholung. Entweder dort nachziehen oder in der Antwort sagen, dass das
   Modell die Nachholung nicht prüft. Für die Analogie zur Nachholung spricht auch RS0121663 (dort zu § 10a).
2. `frage_entlassung`: Die schriftliche Bekanntgabe ist schon mit der Aufgabe zur Post innerhalb der Frist
   rechtzeitig (§ 10 Abs 2 Satz 2); das fehlt.
3. `frage_entlassung` (schon vor der Änderung): RS0070716 wird nur für „ohne Kenntnis“ zitiert; sein zweiter Satz
   („Die Fristbestimmung des § 10 MuttSchG findet im Fall einer Entlassung keine Anwendung“) steht gegen die
   Fünftagefrist. Die Spannung steht im Modulkopf, dort ist gerade dieser Satz mit „[…]“ ausgelassen.
4. `frage_mindeststrafe_alttat`: Die Frist ist nur gewahrt, wenn das Straferkenntnis innerhalb der Frist zugestellt
   oder verkündet wird (VwGH Ro 2022/02/0026); „am 9. Dezember 2026 entscheidet die Behörde“ reicht bei Zustellung
   am 10. 12. und 906 Tagen nicht.
5. `frage_mindeststrafe_alttat`: Die Bedingung „rechtzeitige Verfolgungshandlung“ hat im Satz keine Gegenseite
   (leere Liste mit 906 Tagen ergibt `verfolgungsverjaehrt`; Vorschlag: als fünftes Konjunkt).
6. `frage_schmaler_streifen`: „wenigstens 3 m“ gilt vorbehaltlich einer nach § 4 Abs 1a für bestimmte Baumarten
   festgelegten anderen Höhe (Eingabe `mindesthoehe`); ein Halbsatz genügt.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| Klasse 2, Bestätigung | In `frage_entlassung` ergänzt (§ 10 Abs 2 Satz 3, RS0111397, für die Entlassung als Analogie). |
| Klasse 3, Tatbezug | „wegen dieser Tat gegen die Person als Beschuldigte“ (§ 32 Abs 2 VStG). |
| 4.1 `nachgemeldet` | Antwort sagt jetzt, dass Nachweis und Nachholung nicht modelliert sind und das Feld die Mitteilung binnen fünf Arbeitstagen meint. |
| 4.2 Postaufgabe | Ergänzt. |
| 4.3 RS0070716 | Zweiter Satz in der Antwort genannt, mit Verweis auf RS0101984. |
| 4.4 Zustellung | „innerhalb der Frist zugestellt oder verkündet“ ergänzt. |
| 4.5 Gegenseite | Konjunkt mit leerer Handlungsliste ergänzt. |
| 4.6 § 4 Abs 1a | Halbsatz ergänzt. |
