# Review: Fischerei in fünf Ländern (zweite Prüfung)

Unabhängige semantische Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, gegen den zwischengespeicherten RIS-Text.
Keine RIS-Abfragen, kein Lean-Build. Keine Rechtsauskunft.

Klassen: 1 falsches Rechtsergebnis, 2 irreführende oder unbewiesene Aussage, 3 Lücke oder unklar, 4 Wortlaut.

## Fischerei

Zahlen, Grenzen und Fristrahmen der Versagung (ein, drei, sechs Jahre; lit a bis e; § 18 Abs 2), die Altersgrenzen mit offenem
Geburtstag und § 14 Abs 1 Satz 3 Vorarlberg stimmen mit den gelesenen Texten; das offene Fristende ist als Lesart mit Gegenlesart
genannt. Die Fragen beginnen mit Ja, Nein oder Offen und sind von ihren Sätzen getragen. Kein Fund der Klassen 1 bis 3.

### F1 (Klasse 4): Kärnten, „an diesem Tag offen“

`site/befunde.md`, Eintrag „Fischen ist Landessache“: `KtnFischG.litABVerweigernW` gibt am 14. Geburtstag nur ohne Zustimmung
`offen`; mit Zustimmung ist es dort `nein` und `offen` am 10. Geburtstag (`litABVerweigernW_offen_gdw`). Vorschlag: „am
maßgeblichen Geburtstag (Kärnten ohne Zustimmung am 14., mit Zustimmung am 10.)“.

### F2 (Klasse 4): Beispiel als Beleg einer allgemeinen Aussage

`TirFischG/Versagung.lean`, Befund „Nach der Einziehung beginnt die Frist neu“, und `site/befunde.md`: belegt mit
`beispiel_einziehung`, einem Zahlenbeispiel. Vorschlag: „zum Beispiel“ schreiben oder auf `Versagungsfall.beginn` mit
`laeuft_erstes_jahr` verweisen.

### F3 (Klasse 4): Kleinigkeiten

* `TirFischG/Versagung.lean`, `litB_dauernd` entfaltet `litB` und ist nicht als ausgewiesen gekennzeichnet.
* `TirFischG/Fischkarte.lean`: zwei überflüssige Leerzeilen vor `end`.

## Erledigung

| Fund | Was geschah |
|---|---|
| F1 | In `site/befunde.md` ergänzt, welcher Geburtstag in Kärnten mit und ohne Zustimmung offen ist. |
| F2 | Im Kopf von `TirFischG/Versagung.lean` „zum Beispiel“ ergänzt. |
| F3 | `litB_dauernd` als ausgewiesen gekennzeichnet; Leerzeilen entfernt. |
