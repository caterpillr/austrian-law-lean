# Review: Oö. Energieeffizienzgesetz §§ 5, 6, 17, 19 (`OoeEEffG/Oeffentliche.lean`, `Fragen/OoeEnergieeffizienz.lean`)

Geprüft gegen den Volltext der Gesamtfassung (Gesetzesnummer 20001385) einschließlich § 2 und Art. IV. Zuerst wurden aus dem Gesetzestext
und den Fragen eigene Antworten gebildet, dann wurde das Modell verglichen. Nicht geprüft: Build.

Eigene Antworten: Land ab 1. 4. 2026 ja (ohne öffentlichen Verkehr), auch für die Zeit ab 11. 10. 2025, weil § 19 Abs 1 Z 1 das anordnet.
Gemeinde mit 8 000 Einwohnern: Einsparpflicht nach § 5 ab 1. 1. 2027, die Renovierungspflicht nach § 6 aber nicht gestaffelt.
250 m² ausgenommen. 5 000 Einwohner ab 2030, 5 001 und 50 000 ab 2027, 50 001 ab 11. 10. 2025.

## Klasse 1

Keine. Grenzen, Vergleichsrichtungen und Rechnungen stimmen: `gemeindeGruppe` (5 000/5 001, 50 000/50 001), `beginn`, `ausgenommenZ1`
(250/251), `quoteErfuellt` (3 %), `anrechnungsjahre`, `strafobergrenzeCent` (höherer Betrag).

## Klasse 2

1. **`sparpflichtGilt`: `offen` vom 11. 10. 2025 bis 31. 3. 2026, mit unzutreffender Begründung.** § 19 Abs 1 Z 1 sagt: „gilt … ab dem
   11. Oktober 2025“, mit eigenem Satz für 2025. § 5 Abs 5 und § 19 Abs 2 setzen die Geltung in diesem Zeitraum voraus. Der Wortlaut lässt
   nichts offen, eine Rechtsprechung dagegen ist nicht angeführt. Die Lesart im Kopf sagt, nach § 1 Abs 1 VStG gelte ein Verhalten vor
   der Kundmachung nur, wenn es schon die alte Rechtslage verbot. § 1 Abs 1 VStG (`NOR40147705`) sagt das nicht: Er betrifft nur die
   Bestrafung („nur bestraft werden, wenn sie vor ihrer Begehung mit Strafe bedroht war“). Für §§ 5 und 6 gibt es nach dem Modell selbst
   keine Strafe. Vorschlag: `if Datum.lt d (beginn v) then .nein else .ja`; VStG-Lesart streichen; die Rückwirkung als Befund behalten
   (Art. 36 Abs 1 der Richtlinie (EU) 2023/1791 nennt den 11. Oktober 2025 als Umsetzungsfrist). Beispiele für 11. 10. 2025 und
   31. 3. 2026, die Antwort bei `frage_land_ab_april_2026`, „Geltungsbeginn“ und der `befund`-Text sind mitzuziehen. `inkrafttreten`
   braucht die Funktion dann nicht mehr. Soll `offen` bleiben, ist eine tragfähige Gegenlesart zu nennen (etwa eine ungeprüfte Frage der
   Zulässigkeit rückwirkender Pflichten) und der VStG-Satz trotzdem zu streichen.
2. **`frage_land_ab_april_2026`: Ausnahme fehlt.** Die Antwort sagt, das Land müsse seinen „gesamten Endenergieverbrauch“ senken. Nach
   § 5 Abs 2 ist der öffentliche Verkehr ausgenommen (Einsparungen dort werden angerechnet). Außerdem gilt die Quote „in Summe“ für Land,
   Gemeinden und Einrichtungen; ob das Land für sich 1,9 % schuldet, sagt der Text nicht. Vorschlag: „Ja: Das Land ist verpflichtet, den
   Endenergieverbrauch (ohne öffentlichen Verkehr, § 5 Abs 2) mitzusenken; die 1,9 % je Kalenderjahr gegenüber 2021 gelten ‚in Summe‘.“

## Klasse 3

3. **`frage_gemeinde_8000_2026`: „Nein“ gilt nur für § 5.** Die Staffel des § 19 Abs 1 betrifft allein § 5 Abs 1. Die Renovierungspflicht
   nach § 6 trifft jede Gemeinde sofort (§ 19 Abs 2: 0,7 % schon für 2025), und der Ausgangswert 2021 ist „unabhängig vom Beginn der
   Einsparverpflichtung“ bis 30. September 2026 zu melden (§ 5 Abs 3). Vorschlag: Frage auf die Senkung des Endenergieverbrauchs nach
   § 5 einschränken und die Antwort um diesen Satz ergänzen.
4. **Wer „öffentliche Einrichtung“ ist, fehlt** (`Verpflichteter`). § 2 Abs 1 Z 40 erfasst neben Land und Gemeinden nur juristische
   Personen, die zu mehr als der Hälfte von ihnen finanziert und verwaltet werden und nicht gewerblicher oder kommerzieller Art sind. Ein
   gewerblicher Betrieb der Gemeinde ist also nicht erfasst. „§ 2: nur Begriff“ unter „Nicht modelliert“ trägt nicht. Vorschlag: als
   Vorbedingung im Docstring von `Verpflichteter` und unter „Annahmen“ nennen, ebenso „Gesamtnutzfläche“ (§ 2 Abs 1 Z 26: nur
   konditionierte Flächen) bei `nutzflaecheM2`.
5. **`Gebaeude`, `pflichtflaecheZ1`: Eigentum nicht verlangt.** § 6 Abs 1 betrifft beheizte oder gekühlte Gebäude im Eigentum der
   Einrichtung; ein gemietetes Gebäude in der Liste erhöht die Pflichtfläche zu Unrecht. Der Vermerk unter „Nicht modelliert“ steht nicht
   dort, wo man das Ergebnis liest. Vorschlag: Vorbedingung in beide Docstrings.
6. **`quoteErfuellt`: Name sagt mehr als die Rechnung.** `false` kann trotz erfüllter Pflicht herauskommen (Überschuss aus Vorjahren,
   Abs 6, Abs 7, 2025 nur 0,7 %). Der Docstring nennt nur die Richtung „sagt nicht, dass erfüllt ist“. Vorschlag:
   `dreiProzentErreicht`, oder die Gegenrichtung im Docstring ergänzen.

## Klasse 4

7. **Kopf zu Art. IV:** „nicht über die Gesetzesnummer abrufbar“ trifft nicht zu. Art. IV steht in der Gesamtfassung (`LOO40026777`):
   „Dieses Landesgesetz tritt mit dem seiner Kundmachung im Landesgesetzblatt für Oberösterreich folgenden Monatsersten in Kraft.“
   Vorschlag: wörtlich mit Dokumentnummer zitieren, die Umschreibung streichen.
8. **`pflichtflaecheZ1`:** „die Abs. 1 und 2“ ist kein Wortlaut; § 6 Abs 5 sagt „nach den Abs. 1 und 2“.
9. **Kopf, Lesart zu § 17:** Die Klammer steht doppelt. Lesart und Befund fassen §§ 11 bis 15 als „Rechenzentren, Fernwärme und
   Fernkälte“; § 17 Abs 1 Z 2 und 3 erfassen über § 12 auch Stromerzeugungs-, Industrie- und Versorgungsanlagen.
10. **`sparpflichtGilt`, Tag `p19/abs1`:** deckt auch den Schlussteil (durchschnittliche Einwohnerzahl), der laut Kopf nicht modelliert
    ist. Vorschlag: nur `z1` bis `z3` taggen und den Schlussteil mit `@nicht-modelliert` ausweisen.
11. **`einsparsatzHundertstel`, `einsparsatzAnteilig`, `renovierungsanteilAnteilig`:** unbenutzte Konstanten, die keine Rechnung und kein
    Satz liest. Streichen (die Zahlen stehen im Zitat) oder verwenden.
12. **Beispiele:** Es fehlen `.gemeindeUebrige` am 1. 1. 2030 (`.ja`) und `.gemeindeGross` am 10. und 11. 10. 2025.
13. **„Rechtsprechung“:** „über alle Gerichte: 0 Treffer in den Rechtssätzen der Justiz“ widerspricht sich; angeben, welche Anwendungen
    wirklich abgefragt wurden.
14. **`strafeObergrenze_ab_zweifach_vorteil`:** Der Docstring beschreibt die Tatbestände der Z 1 bis 10, nicht den Satz.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | `offen` bleibt: Für Tage vor der Kundmachung antworten alte und neue Rechtslage verschieden. Die Begründung mit § 1 Abs 1 VStG ist gestrichen. |
| 2 | Antwort nennt „in Summe“ und den ausgenommenen öffentlichen Verkehr. |
| 3 | Frage auf § 5 eingeschränkt, Renovierung und Ausgangswert in der Antwort genannt. |
| 4, 5 | Vorbedingungen (§ 2 Abs 1 Z 26 und Z 40, Eigentum nach § 6 Abs 1) in Annahmen und Docstrings. |
| 6 | Docstring ergänzt, Name beibehalten. |
| 7 bis 10, 12 bis 14 | Berichtigt. |
| 11 | Unbenutzte Konstanten gestrichen. |
