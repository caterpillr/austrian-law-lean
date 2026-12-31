# Review: Sozialunterstützungsverordnung-Wohnen (Salzburg) und Landes-Stromkostenzuschussgesetz (Vorarlberg)

Geprüft gegen die gespeicherten RIS-Texte, ohne neue Abfragen und ohne Build. Antworten und Randfälle wurden zuerst aus dem
Text bestimmt, dann mit dem Modell verglichen. Inoffiziell, keine Rechtsauskunft.
Klassen nach dem Prüfskill: 1 verdrehte Ungleichung oder Rundung, 2 Widerspruch, 3 überzogen oder nicht erfasst, 4 Unschärfe.

## Klasse 1

Keine.

## Klasse 2

1. **Falsche Zahl im Docstring.** `AustrianLawLean/SbgSUVW/Wohnen.lean`, `beispiel_tamsweg_zwei_unvollstaendig`: „40 % Abzug
   von 710 Euro, also 429 Euro“. Der Satz für zwei Personen in Tamsweg ist 715 Euro (§ 1 Abs 2); 40 % Abzug von 710 Euro
   wären 426 Euro. Abhilfe: „715 Euro“.

## Klasse 3

2. **Kind ohne Maßnahme „zählt nicht“.** `Wohnen.lean`, `kindZaehltFestgestellt`, `beispiel_kind_nur_eine_bedingung`.
   § 3 Abs 3 Satz 2 sagt nur, wann ein Kind in voller Erziehung oder in einer Einrichtung *dennoch* als unterstützte Person im
   Haushalt zählt. Die Funktion gibt für ein dauernd zu Hause lebendes, unterstütztes Kind
   (`massnahmeOderEinrichtung = false`, `regelmaessigImHaushalt = true`) `false`; Name und Docstring lesen das als „zählt nicht
   als unterstützte Person“. Abhilfe: Name und Docstring auf die Sonderregel beschränken (etwa
   `kindZaehltNachSonderregelFestgestellt`, „`false` heißt nur: diese Regel greift nicht“), den Beispieltext entsprechend.
3. **§ 4 Abs 2 ändert das Ergebnis und ist keine Ermessensregel.** `Wohnen.lean`, `hoechstWohnungsaufwand`. Beispiel Stadt
   Salzburg: Nach dem Tod des Partners lebt eine Person allein, ein Wohnungswechsel ist wegen Alters unzumutbar. Nach § 4 Abs 2
   bleibt die Bemessung für zwei Personen (780 Euro), die Funktion gibt für eine Person `some 66000`. Die Ausnahme steht nur in
   „Nicht modelliert“ und in der ersten Frage, weder im Docstring noch in den Annahmen. Abhilfe: eine Wertung „Wechsel nicht
   zumutbar“ samt früherer Personenzahl als Eingabe, mindestens aber die Einschränkung im Docstring und in den Annahmen. Das
   Prüfblatt führt § 4 insgesamt als „Ermessen, kein Rechtsanspruch“; das gilt nur für Abs 1.

## Klasse 4

4. `Wohnen.lean`, „Nicht modelliert“ zu `p7/abs1`: „der Text dazu liegt hier nicht vor“. Die früheren Fassungen von § 1
   (`LSB40025972`) und § 7 (`LSB40025973`) liegen im Zwischenspeicher; die Tabelle ab Juli 2022 weicht nur in der Spalte
   Tamsweg ab. Begründung berichtigen (nicht modelliert, nicht „nicht vorhanden“). Die „Fassung“-Zeile nennt außerdem § 7
   (`LSB40026981`) nicht, obwohl `inFassung2023` darauf beruht.
5. `AustrianLawLean/VbgSKZG/Zuschuss.lean`, Annahmen und Docstring `zuschussCent`: „ohne volle Kilowattstunde“ ergibt `none`.
   Gemeint ist „nicht in ganzen Kilowattstunden“ (250,5 kWh enthalten volle Kilowattstunden und ergeben trotzdem `none`).
6. `Zuschuss.lean`, „Befunde“: Dass die frühere Fassung des § 4 (bis 17. Juni 2024) nicht geprüft ist, das Modell aber Verbrauch
   ab April 2023 nach der heutigen rechnet, steht nur unter „Fassung“ und „Geltungsbeginn“. Das Prüfblatt sagt, es stehe als
   Grenze im Befund; dort fehlt es.
7. `Zuschuss.lean`, `beguenstigtFestgestellt`: § 1 Abs 1 spricht von Kosten, die „Haushaltskunden und Haushaltskundinnen“
   entstehen. Das ist weder Eingabe noch Annahme; die Funktion stützt sich allein auf § 3 (natürliche Person, Profil H0, HA, HF).
   In die Annahmen aufnehmen.
8. `AustrianLawLean/Fragen/Sozialunterstuetzung2.lean`, `frage_salzburg_mietzins_ohne_zustimmung`: „Ich habe meine Miete … erhöht“
   passt nicht auf die Mieterin (§ 5: sie vereinbart mit dem Vermieter eine Erhöhung). Der Satz prüft nur `true true true`; die
   Aussage „Eine vertragsgemäße Wertsicherung fällt nicht darunter“ braucht den zweiten Teil
   `mehraufwandAusgeschlossenFestgestellt true false true = false`.
9. Prüfblatt Abschnitt 2: „`geltungAm` gibt nach dem 31.12.2026 `offen`“. Die Funktion gibt `nein` (so auch Abschnitt 5).

## Bestätigt

Die 72 Tabellenwerte des § 1 Abs 2 stimmen mit `LSB40026980` überein. Die Antworten der sechs Fragen (660 Euro, 319 Euro,
kein Mehrbetrag, 7,50 Euro, Verbrauch Mai 2025 nein, 1. Jänner 2027 nein) folgen aus dem Text, mit den Einschränkungen oben.
Abzüge des § 1 Abs 3, Anrechnung nach § 2, Zeitraum des § 4 Abs 1, Weitergabe nach § 4 Abs 3 und Außerkrafttreten nach
§ 8 Abs 3 stimmen. Unter den seit 1. November 2026 kundgemachten Salzburger Landesgesetzblättern (Liste offline) ändert keines
dem Titel nach die Verordnung; LGBl Nr 124/2026 (Richtsätze 2027) betrifft die Eingaben nach dem SUG, nicht die Tabelle.
Drei nicht modellierte Stellen nachgelesen: SUV-Wohnen § 4 (siehe 3.), § 6 (Übergang MSV-W, ohne Folge für die Rechnung),
L-SKZG § 6 (Verhältnis Land und Lieferant, ohne Folge für den Zuschuss).

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Docstring: 715 Euro. |
| 2 | Umbenannt in `kindInErziehungZaehltFestgestellt`, auf die Sonderregel beschränkt. |
| 3 | § 4 Abs 2 im Docstring und in den Annahmen als Voraussetzung genannt. |
| 4 | Text berichtigt, § 7 in der Fassungszeile. |
| 5 | „nicht in ganzen Kilowattstunden“. |
| 6 | Befund ergänzt. |
| 7 | Annahme zum Haushaltskunden ergänzt. |
| 8 | Frage aus Sicht der Mieterin, zweite Hälfte des Satzes bewiesen. |
| 9 | Prüfblatt berichtigt. |
