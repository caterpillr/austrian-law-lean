# Semantische Gegenprüfung: Teuerungszuschüsse (KliBG, WHKZG, Gebührenbremse)

Geprüft: `KliBG/Anspruch.lean`, `KliBG/Hoehe.lean`, `WHKZG/Zuschuss.lean`, `GebBremseG/Zuschuss.lean`, `Fragen/Teuerungszuschuesse.lean` gegen die RIS-Texte KliBG, WHKZG und Gebührenbremse (Fassung 23. Dezember 2026). Nichts gebaut.

## Befunde

1. **Klasse 1** – `GebBremseG` `rest_bei_gleicher_volkszahl`, Befund, `frage_gebuehrenbremse_rest`: Die „sechs Euro“ entstehen nur durch das selbst gewählte Abrunden auf ganze Euro (in Cent wären es sechs Cent, mit `Rat` null). § 2 Satz 1 („richten sich nach der Volkszahl“) und § 1 („150 Millionen Euro“) ordnen weder Rundung noch Rest an. Die Frage antwortet „Ja“ und sagt „Das Gesetz sagt nicht, wer diesen Rest bekommt“. Ändern: exakt rechnen (`Rat`) oder überall als Artefakt der Modellrundung bezeichnen; Frage streichen.
2. **Klasse 1** – `KliBG.Anspruch` `hauptwohnsitzErfuellt`, `nachweis_ersetzt_tage`, Befund 2: § 2 Abs 1 sagt „an zumindest 183 Tagen … gemeldet waren oder für diese Meldung ein entsprechender Nachweis gemäß §19a … vorliegt“. Der Nachweis ersetzt „diese Meldung“; dass er auch die 183 Tage ersetzt („0 gemeldeten Tagen“), steht dort nicht. Ändern: 183 Tage auch für den Nachweis verlangen oder die Lesart offen ausweisen und nicht als Befund führen (Inhalt des § 19a MeldeG: offen, nicht in den Quellen).
3. **Klasse 1** – `WHKZG` Befund 3: „Mit § 4a kommen 675 Millionen Euro hinzu“. § 4a Abs 1: „weiteren einmaligen Zweckzuschuss in Höhe von 225 Millionen Euro“. Richtig: 225 Millionen kommen hinzu, zusammen 675.
4. **Klasse 1** – `WHKZG` Annahme (2): „Die Länder erhalten die Zuschüsse nach § 3 Abs 1 spätestens 14 Tage nach Inkrafttreten“. Für § 4a gilt § 4a Abs 3 („im Juni 2023 überwiesen“); Abs 4 verweist nicht auf § 3 Abs 1. Auf den Zuschuss nach § 1 beschränken.
5. **Klasse 2** – `KliBG.Hoehe` Befund `behindert_nicht_halbiert`, `frage_klimabonus_minderjaehrig_halbiert`: „Ausnahme ist nur die Mobilitätseinschränkung nach § 3 Abs 3“ stellt für den Sockelbetrag die Lesart als Gesetz dar; die Frage erwähnt keine Lesart. „erhalten den Regionalausgleich gemäß § 4 Abs. 1 Z 4. Dabei ist Abs. 2 nicht anzuwenden“ (§ 3 Abs 3) lässt auch die enge Lesart zu (217,50 statt 290 Euro). Lesart in Frage und Befundtitel nennen, den Unterschied an einem Satz zeigen.
6. **Klasse 2** – `GebBremseG` Lesart „Ausweispflicht“: Begründet mit „Die Länder“, lässt aber den Rest weg: „die durch **diese Richtlinien** gesenkten Gebühren“ (§ 2 Satz 3), und die Richtlinien machen „die Länder (ohne Wien)“ (Satz 2). Das spricht gegen die gewählte Lesart. Offen lassen oder das Gegenargument nennen.
7. **Klasse 2** – `GebBremseG` Befund 1 „Das Gesetz legt die Länderanteile nicht fest“: § 2 Satz 1 legt sie durch Verweis fest („nach der Volkszahl, die für die Verteilung der Ertragsanteile für das Jahr 2023 heranzuziehen ist“). Richtig: Es nennt keine Zahlen.
8. **Klasse 2** – `KliBG.Anspruch` Befund 3: „für jeden Anspruch bis 2024 rechtzeitig … für keinen mehr“; `geltendmachung_2027` prüft nur 2024. Allsatz beweisen oder auf 2024 beschränken.
9. **Klasse 2** – `KliBG.Anspruch`, Kommentar vor dem Haft-Beispiel: „Haft schließt nur den Anspruch aus, wenn die Person sonst die Voraussetzungen erfüllt“ ist falsch; § 2 Abs 1 Satz 2 schließt ohne diese Bedingung aus. Satz streichen.
10. **Klasse 2** – `KliBG.Hoehe` Befund 2 „Je höher die Kategorie, desto höher der Betrag“: `kategorie_monoton` zeigt nur ≤ und nur für nicht mobilitätseingeschränkte Erwachsene; nach § 3 Abs 3 wirkt die Kategorie bei Mobilitätseinschränkung gar nicht. Einschränken.
11. **Klasse 2** – Abschnitte „Rechtsprechung“: `KliBG.Hoehe` verweist für §§ 3, 4 auf `Anspruch.lean` (dort nur Abfrage „KliBG §2“ mit Suchwort), `GebBremseG` auf `WHKZG` (dort keine Abfrage zur Gebührenbremse genannt). Die tatsächliche Abfrage nennen oder „nicht abgefragt“.
12. **Klasse 2** – `WHKZG` Lesart „jeweiligen Zuschusses“: „Gemeint ist …“ und „hier nicht entschieden“ widersprechen sich. Stützendes Argument fehlt: § 4a Abs 4 wendet „§ 1 Abs. 3, § 2, …“ an, § 1 Abs 4 nicht.
13. **Klasse 2** – Entfaltungen der Definition als Befund geführt: `zulaessig_beide_noetig` (`&&`), `wien_ohne_richtlinien` (`l != .wien`), `nachweis_ersetzt_tage` (`||`). Als ausgewiesene Beispiele kennzeichnen, nicht als Befunde.
14. **Klasse 3** – `KliBG.Anspruch` `anspruch`, Feld `aufenthaltsrecht`: § 2 Abs 4 ist eine Auszahlungsbedingung („wird der Klimabonus nur dann ausbezahlt“), das Modell macht daraus unmarkiert eine Anspruchsvoraussetzung. Für EWR-Bürger, Schweizer und begünstigte Drittstaatsangehörige genügt, dass „keine aufenthaltsbeendende Maßnahme aufrecht ist“; das ist nicht „Aufenthalt rechtmäßig“, und das Zitat lässt diese Alternative weg. Lesart nennen, Feld und Docstring anpassen.
15. **Klasse 3** – `KliBG.Anspruch` `geltendmachungMoeglich`: ergibt `true` auch für 2021 (§ 2 Abs 2: erstmals 2022) und ohne „sofern die Anspruchsvoraussetzungen … vorlagen“ (§ 9a Abs 1) und „nicht ausgezahlten“ (Abs 3). Ergänzen oder als reine Fristprüfung benennen; Grenze 2021/2022.
16. **Klasse 3** – `KliBG.Hoehe` `Empfaenger.kategorie`: § 4 Abs 2 (Wohnsitzwechsel, „die überwiegenden Kalendertage“) fehlt im Modell und unter „Nicht modelliert“.
17. **Klasse 3** – `KliBG`: § 6 Abs 2 (Klimabonus 2024 ist bei Einkommen von „mehr als 66.612 Euro“ der Bemessungsgrundlage hinzuzurechnen) fehlt auch unter „Nicht modelliert“, ebenso § 6 Abs 1 und 4.
18. **Klasse 4** – `WHKZG` Befund 2: „rund 96,6 Millionen … Die Zahlen sind genau … nicht gerundet“; die genannten Zahlen sind gerundet. 96 588 000 und 14 931 000 nennen.
19. **Klasse 4** – `WHKZG` „Nicht modelliert“: § 4 Abs 2 ist weder Steuer- noch Pfändungsfreiheit (Einkommensanrechnung); „nicht anrechenbar“ und „Rang“ stehen nicht in § 4 Abs 4.
20. **Klasse 4** – `KliBG.Anspruch` Lesart: Zur Haft über den Jahreswechsel ist der Text nicht offen („im Kalenderjahr … an mehr als 183 Tagen“). `KliBG.Hoehe` Kopf: „der letzte Auszahlungsjahr“ sollte „das letzte Anspruchsjahr“ heißen; Annahme (1) sollte nennen, dass § 3 Abs 1 Satz 2 den (aufgehobenen) Abs 4 für 2024 ausschließt.
21. **Klasse 4** – `Fragen`: `frage_klimabonus_kategorie2` setzt „nicht mobilitätseingeschränkt“, `frage_klimabonus_182_tage` („mit 183 Tagen entsteht der Anspruch“) die übrigen Voraussetzungen ungenannt voraus.

## Ohne Befund

- Zitate aus §§ 2, 3, 4, 9a KliBG, §§ 1, 2, 4a WHKZG und §§ 1 bis 3 Gebührenbremse stimmen im Wortlaut (Auslassung in § 2 Abs 4: siehe 14).
- Grenzen 182/183, Haft 183/184, Jahre 2024/2025, Frist 2027/2028, Geburtsjahre 2006/2007.
- 145 Euro; 0/33/66/100 Prozent; 50 Prozent auf beide Bestandteile; 100 Prozent bei Mobilitätseinschränkung; 192,85 / 240,70 / 290 / 96,425 Euro.
- Länderanteile (Summe 100 000), 450 und 225 Millionen, Wien 96 588 000 und 48 294 000, Burgenland 14 931 000, 5-Prozent-Grenze inklusive.
- `anteil_monoton` hält, was sein Name sagt. Die Antworten der übrigen Fragen (Ja/Nein) passen zu Satz und Text (Vorbehalte: 5, 21).

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Rundungsrest entfernt: Anteile als Bruch (`anteilZaehler` über der Summe der Volkszahlen), Satz `anteile_summe_ganz`, Frage ersetzt |
| 2 | Ergebnis `.offen` bei Nachweis mit weniger als 183 Tagen (`nachweis_offen`); § 19a MeldeG im RIS gelesen (Hauptwohnsitzbestätigung für Obdachlose) |
| 3 | Befund auf 225 Millionen hinzu, zusammen 675 Millionen |
| 4 | Annahme zur Überweisung auf § 1 beschränkt, § 4a Abs 3 genannt |
| 5 | Enge Lesart als `auszahlung2024Eng`, Satz `lesarten_behindert_minderjaehrig`; Frage nennt die Lesart |
| 6 | Ausweispflicht als offen beschrieben, nicht modelliert |
| 7 | Befund neu: Das Gesetz nennt keine Zahlen |
| 8 | Allsatz `geltendmachung_bis_2027` für die Anspruchsjahre 2022 bis 2024 |
| 9 | Kommentar gestrichen |
| 10 | Befund und Satz auf Erwachsene ohne Mobilitätseinschränkung beschränkt |
| 11 | Abschnitte Rechtsprechung nennen die tatsächlichen Abfragen (Volltext, 23. Dezember 2026) und VfGH G55/2024 |
| 12 | Lesart mit Argument aus § 4a Abs 4 und Satz `kappung_lesarten` |
| 13 | Aus den Befunden genommen; `zulaessig_beide_noetig` als ausgewiesen gekennzeichnet |
| 14 | § 2 Abs 4 vollständig zitiert, Feld `aufenthaltNachAbs4`, Lesart zur Auszahlungsbedingung genannt |
| 15 | `geltendmachungFristgerecht` mit unterer Grenze 2022, als reine Fristprüfung beschrieben |
| 16 | § 4 Abs 2 unter „Nicht modelliert“ |
| 17 | § 6 und § 7 unter „Nicht modelliert“ |
| 18 | Genaue Beträge genannt |
| 19 | § 4 Abs 1 bis 4 nach dem Wortlaut beschrieben |
| 20 | Lesart zur Haft gestrichen, ‚letzte Anspruchsjahr‘, Annahme zu § 3 Abs 1 Satz 2 |
| 21 | Fragen nennen die Voraussetzungen |
