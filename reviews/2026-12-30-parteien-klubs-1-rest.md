# Review: Parteienförderung Burgenland und Steiermark (30. 12. 2026)

Geprüft: `BgldParteienfoerderung/Foerderung.lean`, `StmkParteienfoerderung/Foerderung.lean`, `Fragen/ParteienLaender.lean` (unter `AustrianLawLean/`), nur gegen die Gesetzestexte (ohne RIS, ohne Build).

## Befunde Klasse 1 (falsches Ergebnis für eine Person)

1. **Stmk `parteiJahresanteil`: § 13 wird nicht angewandt.** § 13: „Die sich aus den Berechnungen nach § 3 Abs. 4 und 5 sowie § 6 Abs. 2 und 3 ergebenden Förderbeträge sind auf volle 100 Euro-Beträge auf- bzw. abzurunden.“
   Das Ergebnis ist der Anteil nach § 3 Abs 4, bleibt aber ungerundet. `parteiJahresanteil 1270 100001 3 3000 10000` liefert 38 600 381 Cent (386 003,81 Euro) statt 386 000 Euro. Geht der Stimmanteil nicht auf, kommt `offen`, obwohl § 13 das Ergebnis festlegt (außer in der genauen Mitte). `aufHundertEuro` ist nirgends angeschlossen. Der Befund „Das Gesetz rundet dort nicht“ trifft für den Förderbetrag nicht zu.
2. **Bgld `Spendenart` / `spendeEinhaltung`: § 5 Abs 3 fehlt ohne Hinweis.** „Abweichend von Abs. 2 sind von der jeweiligen politischen Partei zuordenbaren Mandataren und Mitgliedern pro Person und Kalenderjahr Spenden in der Höhe von insgesamt 1 000 Euro zulässig.“
   Eine Mitgliedsspende von 500 Euro ergibt im Modell (`.gewoehnlich`) `ueberschritten 40000`. Auch „Nicht modelliert“ nennt Abs 3 nicht.
3. **Bgld `hoechstsummeCent`, `aussenHoechstCent`, `spendenHoechstCent`: valorisierte Beträge sind fest verdrahtet.** § 11 valorisiert „die sich aus § 2 Abs. 1, § 4 Abs. 1 erster Satz und § 5 Abs. 2 ergebenden Beträge“.
   `grenzeEingehalten` und `spendeEinhaltung` melden deshalb nach einer Anpassung Überschreitungen, die keine sind. Der Kopf („Geltungsbeginn“) behauptet, alle Funktionen rechneten mit einem vom Aufrufer genannten Betrag (`hoechstsummeCent`). Das stimmt nicht: Es ist eine Konstante.
4. **Fragen `frage_bgld_hoechstsumme`: Das glatte „Nein“ ist nicht gedeckt.** Erstens ist die Höchstsumme nach § 11 angepasst (siehe 3). Zweitens: § 4 Abs 1: „Ausgaben eines Wahlwerbers für auf seine Person abgestimmte Wahlwerbung bis zu einem Betrag in der Höhe von 5 000 Euro außer Betracht bleiben.“
   Enthalten die 310 000 Euro mindestens 10 000 Euro solcher Ausgaben, kann die Grenze eingehalten sein. Die Antwort nennt nur die anteilige Anrechnung.
5. **Stmk `januarBetragCent`: Ausnahme für den 31. Jänner 2026 fehlt an der Funktion.** § 17 Abs 9: „Abweichend von § 12 Abs. 1 erster Satz ist der in § 3 Abs. 1 in der Fassung der Novelle LGBl. Nr. 3/2026 festgelegte Multiplikator in Höhe von 12,70 Euro der Auszahlung zum 31. Jänner 2026 zu Grunde zulegen.“
   Die Funktion halbiert für jedes Jahr den Vorjahresbetrag. Docstring und „Nicht modelliert“ nennen die Ausnahme nicht; der Kopf erwähnt § 17 Abs 9 nur beim Multiplikator.

## Befunde Klasse 2 (Regel falsch oder fehlend, noch ohne falsches Ergebnis)

6. **Bgld § 5 Abs 4 fehlt ohne Hinweis:** „Ortsübliche Sachzuwendungen … sind von Abs. 1 und 2 nicht umfasst.“ Der Parameter `summe` sagt nicht, dass sie abzuziehen sind.
7. **Bgld `spendenHoechstCent .beides`:** `offen` auch für 1 Euro (Beispiel `spendeEinhaltung .beides 100`). Bis 100 Euro ist jede Spende nach § 5 Abs 2 bei jeder Lesart zulässig.
8. **Bgld `.neuAntretend`:** Die Bedingung „im Jahr der Landtagswahl und in dem davorliegenden Jahr“ (§ 5 Abs 2) ist weder Eingabe noch am Docstring als Annahme genannt.
9. **§ 4 Abs 1 Bgld, § 15a Abs 1 Stmk:** Die Zusammenrechnung („gilt die Höchstsumme für die zusammengerechneten Ausgaben dieser Parteien“) und die Einrechnung der Wahlwerber (Bgld auch der Personenkomitees) sind weder modelliert noch unter „Nicht modelliert“ als Pflicht des Aufrufers genannt.
10. **Stmk `ausnahmeCent`:** von keiner Funktion gelesen. Die Lesart „das Modell zieht sie vorher ab“ steht nicht im Code: Abgezogen wird nirgends, `grenzeEingehalten` und `busse` erwarten die bereinigte Summe. Ein Gegenstück zu `personenAnrechenbarCent` fehlt.
11. **Stmk `parteiJahresanteil`:** Widersprüchliche Eingaben liefern eine Zahl, etwa `parteien = 0` mit Stimmen (50 000 Euro Sockel für eine Partei, die es nach der Eingabe nicht gibt), statt `unmoeglich`.
12. **Fragen `frage_stmk_busse`:** „von der nächsten Förderung abgezogen“ gilt nicht immer. § 17a Abs 2: „Besteht kein Anspruch auf eine solche Parteienförderung, ist die Geldbuße gleichzeitig mit ihrer Feststellung zur Gänze zur Zahlung an das Land bzw. an die Stadt Graz vorzuschreiben.“ Die Frage sagt nicht, dass die Partei einen Anspruch hat.

## Befunde Klasse 3 (Wortlaut)

13. Bgld: Die Modultabelle führt § 3 als modelliert; es gibt dazu keine Definition.
14. Stmk-Kopf: § 15a Fassung LGBl. Nr. 117/2025 „seit 23. Dezember 2025“, aber § 18a Abs 4 lässt § 15a Abs 1 „mit 1. Jänner 2026 in Kraft“ treten.
15. Bgld Befunde: ‚Grenzwert in beide Richtungen‘ sagt nichts Verständliches; gemeint ist: an der Grenze eingehalten, darüber nicht.
16. Bgld `valorisiertRundetCent`: nimmt ganze Cent. Ein Rohwert knapp über 50 Cent (etwa 1 250,4 Cent) darf vorher nicht abgeschnitten werden; das steht nicht dabei.

## Prüfung ohne Modell

- Bgld § 2: 11 Euro × Wahlberechtigte, Anteil nach Stimmen, vier Raten. 100 Cent bei 1 von 3 Stimmen: nicht glatt, keine Rundungsregel. § 3: Begehren bis 15. 12.; bei Versäumnis Nachfrist von acht Wochen.
- Bgld § 4: genau 300 000 / 100 000 Euro zulässig, 1 Cent mehr nicht. Personenwerbung 5 000,01 Euro: 1 Cent zählt.
- Bgld § 5: 100,00 Euro zulässig, 100,01 nicht; Mitglied 1 000 Euro zulässig. § 11: 12,50 → 12 Euro, 12,51 → 13 Euro.
- Stmk § 3 (100 000 Wahlberechtigte, 3 Parteien, 30 %): 386 000 Euro; bei 100 001: 386 003,81, gerundet 386 000. Jahresbetrag unter Sockel: negative Differenz, nicht geregelt.
- Stmk § 12: Jänner = halber Vorjahresbetrag, außer 2026. § 13: 386 049,99 → 386 000; 386 050 offen; 386 050,01 → 386 100.
- Stmk § 15a: genau 1 000 000 / 400 000 Euro zulässig. § 17a: 1 250 000 → Buße 125 000; 1 250 000,01 → Buße 250 000,01 Euro.

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | Behoben: `parteiJahresanteil` rundet den Ergebnisbetrag mit `aufHundertEuro` (§ 13); Beispiel 100 001 Einwohner ergibt 386 000 Euro. Die Funktion steht nach `aufHundertEuro`. |
| 2 | Behoben: `Spendenart.mandatar` (§ 5 Abs 3, fest 1 000 Euro, nicht valorisiert, da § 11 nur Abs 2 nennt). |
| 3 | Behoben: `grenzeEingehaltenMit` und `spendeEinhaltungMit` nehmen die Beträge als Parameter; `grenzeEingehalten` und `spendeEinhaltung` bleiben die Ausgangsbeträge (im Kopf und Docstring benannt). |
| 4 | Behoben: die Frage nennt, dass die Partei alle Ausgaben selbst getätigt hat; die Antwort sagt, dass Ausnahmen für Wahlwerber die Partei nicht betreffen. |
| 5 | Dokumentiert: Docstring und Nicht modelliert nennen die Ausnahme des § 17 Abs 9; `januarBetragCent` gilt dafür nicht. |
| 6 | Dokumentiert: Nicht modelliert nennt § 5 Abs 4 (Sachzuwendungen gehören nicht in die Spendensumme). |
| 7 | Behoben: `spendeEinhaltungMit` ist bis zum Grundbetrag jeder Art eingehalten; Beispiel `beides` 100 Euro ist eingehalten, 200 Euro offen. |
| 8 | Dokumentiert: Annahme am Docstring von `spendenHoechstCent`. |
| 9 | Dokumentiert: Nicht modelliert nennt Zusammenrechnung und Einrechnung der Wahlwerber (Summe vom Aufrufer). |
| 10 | Behoben: `personenAnrechenbarCent` (Stmk, § 15a Abs 1 Satz 4) rechnet den Abzug je Wahlwerber aus. |
| 11 | Behoben: `parteiJahresanteil` ist bei `parteien = 0` unmöglich. |
| 12 | Behoben: die Frage setzt voraus, dass die Partei weiter Förderung bekommt; die Antwort nennt den Fall ohne Anspruch (§ 17a Abs 2). |
| 13 | Behoben: § 3 aus der Modultabelle und aus der Übergabe genommen (Burgenland). |
| 14 | Behoben: Kopf nennt § 18a Abs 4 für den Beginn von § 15a Abs 1 (1. Jänner 2026). |
| 15 | Behoben: Befund mit klarer Wortwahl (an der Grenze eingehalten, darüber nicht). |
| 16 | Dokumentiert: Docstring von `valorisiertRundetCent` sagt, dass Bruchteile eines Cents nicht erfasst sind. |
