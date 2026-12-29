# Review: Mutterschutz und Karenz der Landesbediensteten (NÖ MSchLG, Oö. VKG)

Geprüft von einem frischen Unteragenten (Sonnet), nur aus Gesetzestext und Modell, ohne Notizen des Autors. Module:
`AustrianLawLean/NoeMSchLG/Mutterschutz.lean`, `AustrianLawLean/OoeVaeKG/Karenz.lean`, Fragen `AustrianLawLean/Fragen/LandesbedienstetenKarenz.lean`.

## Ergebnis Klasse 1 (sieben Funde) und Erledigung

| # | Fund | Erledigung |
|---|---|---|
| 1 | Frage Teilzeit: 40 auf 25 Stunden (15 Stunden) als „Ja“ beantwortet | behoben: Antwort „Nein“, 24 Stunden als Grenze genannt |
| 2 | `gilt_fuer_geburt` Oö: Geburt bis 31. 12. 2000 als `nein`; § 14 Abs 2 schließt nur neu geschaffene Ansprüche aus | behoben: `offen` |
| 3 | NÖ § 15b Z 2 (18. Monat bei Aufschub des Vaters) ohne „oder“ gelesen: `nein` statt `offen` | nicht geändert: der Wortlaut ist zwischen Z 1 und Z 2 nicht eindeutig; bleibt `offen` (Lesart, siehe Dateikopf und Befund) |
| 4 | § 15a Abs 2 NÖ (gemeinsamer Monat verkürzt den Anspruch) und § 3 Abs 2 Oö (gleichzeitige Karenz) nicht berücksichtigt | behoben als Nicht modelliert mit Hinweis, dass die Ergebnisse nur ohne diesen Monat gelten; keine Eingabe ergänzt |
| 5 | derselbe Fehler bei § 3 Abs 2 Oö | wie 4 |
| 6 | Oö `aufschubZulaessig` „Ja“ ohne Vorbehalt der dienstlichen Erfordernisse | behoben: Vorbehalt in der Frage genannt; Grenze für Alleinerziehende und Teilung im Text |
| 7 | NÖ `kuendigungsschutzEnde`: Monatsfrist 30. 6. oder Ereignisfrist 1. 7. 2027 | Lesart offen gelassen und im Befund als offen benannt (nicht entschieden) |

## Klasse 2 und 3

* Schutzfrist: § 4 Abs 2 und 3 (Arbeitsunfähigkeit, 12 Wochen für bestimmte Arbeiten) im Docstring von `beschaeftigungErlaubtAb` als nicht gerechnet genannt.
* Oö Betriebshilfe (§ 2 Abs 3 Satz 2): Die Befund-Aussage zur Verkürzung ist korrigiert; die Betriebshilfe-Fälle stehen unter Nicht modelliert, nicht als Eingaben.
* `teileZulaessig`: Wechsel mit der Mutter und Mindestdauer je Teil nicht geprüft, im Docstring genannt.
* `kuendigungsschutzEnde` Oö: Z 2 und 3 und Abs 2 als nicht geprüft genannt.
* Oö § 1 und § 2 Abs 1 (gemeinsamer Haushalt) unter Nicht modelliert ergänzt.
* NÖ § 15f Abs 3: Wortlaut „von keinem Elternteil“ im Docstring ergänzt.
* NÖ § 15 Abs 2 Z 2 und Abs 5 sowie § 15f Abs 1 und 6 bis 10 unter Nicht modelliert ergänzt.
* Befunde: Der unverständliche Satz zum Aufschub ist ersetzt.
* Beispiele fehlen für `aufschubBis`, `meldefristRechnerisch` und `kuendigungsschutzNachKarenz`: nicht ergänzt (nur Zählweise, kein Satz), im Bericht offen.
* Die Verweisung in NÖ § 4 Abs 1 auf § 12 Abs 1 bleibt als Befund (Verweis ins Leere), kein `site/fehler`-Eintrag.

## Schritt 1 des Unteragenten (nur aus dem Gesetz)

Oö Geburt 1. 3. 2027: Beginn 27. 4. (12 Wochen 25. 5.); Ende 22. Monat 31. 12. 2028, 24. Monat 28. 2. 2029. NÖ: Schutzfrist 26. 4. 2027, Früh 24. 5. 2027; Verkürzung 14 Tage: 10. 5. bzw. 7. 6. 2027. Aufschub: Oö 30. 9. 2028 (19.), 30. 11. 2028 (21.), 31. 8. 2028 (18., Mutter schiebt auf). Teilung: zwei Teile des Vaters zulässig, drei nicht. Die Zahlen stimmen mit den Beispielen im Code überein.
