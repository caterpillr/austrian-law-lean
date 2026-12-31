# Review: K-SGAG §§ 9, 14, 25–27, 34, 34a, 34c (30. 12. 2026)

Keine Rechtsauskunft. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, zuerst nur Gesetzestext, Fragen und
Signaturen, dann das Modell. Nur gelesen, nicht gebaut; keine RIS-Abfragen.

## Ergebnis

Kein Fund der Klasse 1. Die neun Antworten in `Fragen/GluecksspielKaernten.lean` decken sich mit der eigenen Lösung aus dem Text.
Die Grenztage (18. Geburtstag, dritter und fünfter Jahrestag, vier Wochen mit Ostern, Jahresfrist, COVID 2020), die Beträge und die
Wortlautzitate „…“ (gegen `.ris-cache/` abgeglichen) stimmen.

## Klasse 2 (Behauptung in der Prosa)

1. `KrntSpAG/Ausspielbewilligung.lean`, Kopf, Abschnitt „Rechtsprechung“, VwGH Ro 2014/02/0026: „Die Nachweise nach § 9 Abs 2
   lit e müssen vor der Erteilung vorliegen“ steht ohne Vorbehalt da. Das Erkenntnis sagt dies ausdrücklich „mit den in § 9 Abs 3
   K-SGAG vorgesehenen Ausnahmen“: Bei der erstmaligen Erteilung genügen für lit e Z 6 bis 12 Konzepte. Vorschlag: den Vorbehalt
   ergänzen.

## Klasse 3

2. `Massnahmen.Automat.eingezogen` / `Automat.herauszugeben`: § 27 Abs 1 verlangt Automaten, „die nicht eingezogen werden“. Die
   Eingabe fragt, ob schon eingezogen ist, und hat keinen Doc-Kommentar. Gegenbeispiel: nicht geringfügiger Verstoß (§ 26 Abs 1:
   „sind … einzuziehen“), Einziehungsbescheid noch offen, nie bestraft: `⟨false, .nein, none⟩` ergibt `some .ja`
   (herauszugeben). Vorschlag: Eingabe als Wertung „wird oder ist eingezogen“ mit Doc-Kommentar (Voreinstellung keine).
3. `Strafen.geldwaescheStrafeZulaessig`, Parameter `schwer : Bool`: „schwerwiegende, wiederholte oder systematische Verstöße“ ist
   ein unbestimmter Begriff; nach den Modellierungsregeln `Wertung` mit offenem Ausgang (bei `offen`: bis 22 000 Euro `ja`,
   darüber `offen`, über dem höheren Rahmen `nein`).

## Klasse 4

4. `Salon.Besucher.spielsperre` und `spielNichtEntgegen` führen die Selbstsperre nach Abs 15; unter „Nicht modelliert“ steht
   „Abs 15 (Selbstsperre)“. Gemeint ist wohl: nur als Eingabe.
5. `Strafen.abgelaufen`: Bei Abschluss zwischen 22. März und 30. April 2020 kann höchstens der Rest des Zeitraums nicht
   einzurechnen sein, das Modell bleibt 40 Tage `offen` (Abschluss 30. April 2020: höchstens ein Tag). Vorsichtig, nicht falsch.
6. `Massnahmen.vernichtungInFrist`: ein Tag vor der Rechtskraft ergibt `ja`, der Text sagt „nach Rechtskraft … binnen
   Jahresfrist“.
7. `Massnahmen.Lage.selbstaendigErkennbar`: Der unbekannte Aufenthalt braucht keine Frist, wird bei berührtem Frühjahr 2020 aber
   ebenfalls `none`.

## Prüfblatt, Abschnitte „keine Wirkung“

Nachgelesen: §§ 1 und 2 (die Ausnahmen des § 1 Abs 3 gehen in die Eingaben zum Verstoß ein), §§ 16 bis 18 (§ 17 sperrt die Karte
bei Ausschluss und Selbstsperre, das deckt die Eingaben), § 38 (Übergang bis 2014). Bestätigt. Die Übergangsbestimmung zu
LGBl. Nr. 88/2024 (Einzelaufstellung) ist im Kopf als nicht modelliert genannt.

## Außerhalb des Pakets (bestehende Module)

8. `KrntSpAG/Spielautomaten.lean` (Abschnitt „Rechtsprechung“) und `KrntSpAG/Spielerschutz.lean` geben an, VwGH
   Ra 2022/06/0032 und Ro 2018/06/0020 beträfen § 25 Abs 4 K-SGAG und die Beschlagnahme. Die gespeicherten Rechtssätze betreffen
   § 25 Abs 4 eines anderen Gesetzes (Bebauungspläne, Geschoßfläche; K-GplG 1995). Klasse 2, eigene Korrektur; die neuen Module
   („zu §§ 25 bis 27 keine Entscheidung“) sind davon nicht betroffen, das PR sollte dem aber nicht widersprechend daneben stehen.

## Erledigung

- 1: Vorbehalt des § 9 Abs 3 ergänzt
- 2: `eingezogen` ist eine Wertung
- 3: `schwer` ist eine Wertung, mit Beispielen
- 4 bis 7: nicht geändert (ohne falsches Ergebnis)
- 8: betrifft bestehende Module außerhalb des Pakets; im PR unter „Offene Fragen“
