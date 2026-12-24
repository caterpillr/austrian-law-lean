# Zweite semantische Gegenprüfung: Materialien zu BRPG §§ 3 Abs 2, 7 Abs 4 und zu SchBG § 12 (Issues #1052, #1053, #785)

Stand 24. 12. 2026. Gegenstand: `AustrianLawLean/BRPG/Pruefung.lean` (Kopf), `AustrianLawLean/SchBG/Verminderung.lean` (neu),
die Kommentare in `AustrianLawLean/SchBG/Hoehe.lean`, `site/befunde.md`, `site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md`,
`CORRECTIONS.md`. Geprüft gegen IA 2017/A XXV. GP und ErläutRV 682 BlgNR XXV. GP (parlament.gv.at, 24. 12. 2026), den Scan der
ErläutRV 831 BlgNR XV. GP (S. 1 bis 16 der PDF-Datei) und die zwischengespeicherten RIS-Texte. Kein Lean-Bau; die Sätze sind gelesen
und nachgerechnet, nicht übersetzt. Keine Rechtsauskunft.

## Ergebnis

Klasse 1: keine Funde. Die wörtlichen Zitate, die Seitenzahlen (S. 8, 11, 12), die Rechnung der Beispiele A und B, die Zahlen
der Rundungssätze, die Fassungsdaten zu § 3 Abs 2 und § 7 Abs 4 und die Zeile in `CORRECTIONS.md` stimmen. Ein Befund auf der
Webseite ist falsch (F1), ein Hinweis zur Vorlage fehlt (F2), drei Kleinigkeiten (F3 bis F5).

## Klasse 2: sachliche Widersprüche

**F1. `site/befunde.md`, Punkt zu den Materialien 1981: ‚der Unterschied ist höchstens 1 Euro‘.** `gesamt_hoechstens_ein_euro` gilt nur
für die Lesart `jeZurHaelfte` und nur, wenn `verdoppelt … .schul` und `verdoppelt … .heim` nicht negativ sind. Beides fehlt im Satz.
Gegenbeispiel (2026/27, `elternFall (.beide .jeZurHaelfte)`): bei 30 000 Euro Bemessungsgrundlage der Eltern ist die Verminderung
4 137,90 Euro; getrennt gerechnet 0 + 246 = 246 Euro, als Summe einmal gerundet 72 Euro, also 174 Euro Unterschied. Nahe 30 288 Euro
sind es rund 210 gegen 0 Euro. Der Kopf von `SchBG/Verminderung.lean` nennt die Bedingung, der Kommentar in `SchBG/Hoehe.lean`
(‚ab etwa 28 608 Euro‘) sagt selbst, dass die beiden Rechnungen dort auseinandergehen.
Vorschlag: ‚Ob heute jede Beihilfe für sich oder die Summe gerechnet und gerundet wird, sagen die Materialien nicht. Ist keine der
beiden rechnerisch negativ, macht das höchstens 1 Euro aus (`gesamt_hoechstens_ein_euro`); bei höherem Elterneinkommen kann es mehr
sein (im Modell bei 30 000 Euro 246 statt 72 Euro).‘

## Klasse 3: unvollständig

**F2. Beispiel A rechnet mit dem ‚Gesamtgrundbetrag‘.** Die Vorlage zieht nicht nur einmal ab, sie zieht vom gemeinsamen Betrag ab und
nennt ein gemeinsames Ergebnis. Das ist die Rechnung, die `SchBG/Hoehe.lean` (Annahme 1) als ‚Gesamtbetrag‘ neben die eigene stellt.
Der zweite Befund in `SchBG/Verminderung.lean` behandelt den Unterschied nur als Rundungsfrage (Überschrift ‚Offen bleibt, ob einmal
die Summe oder jede Beihilfe für sich gerundet wird‘). Wo eine Beihilfe rechnerisch negativ ist, geht es um das Abschneiden bei 0 und
um bis zu rund 210 Euro. Das Beispiel (beide positiv) entscheidet diesen Fall nicht.
Vorschlag, im Befund anfügen: ‚Ist eine der beiden rechnerisch negativ, gehen die Summenrechnung der Vorlage und das Abschneiden je
Beihilfe weiter auseinander (`SchBG/Hoehe.lean`, Annahme 1); diesen Fall zeigen die Beispiele nicht.‘

## Klasse 4: Prosa

**F3. `SchBG/Hoehe.lean`, Annahme 1: ‚die Rechenbeispiele der ErläutRV 831 … sprechen‘ für die einmalige Verminderung.** Nur
Beispiel A unterscheidet die Lesarten; Beispiel B (eine Beihilfe) halbiert nach beiden. Vorschlag: ‚spricht auch das Rechenbeispiel A‘.

**F4. `beispiel_a_materialien` und `site/befunde.md`: ‚nach `jeVoll` nur 700 S‘.** Nach §§ 6 Abs 3 und 8 Abs 4 der Vorlage (S. 3) besteht
kein Anspruch, wenn Heim- und Schulbeihilfe zusammen 1 000 S unterschreiten; unter der Vorlage wären es also 0 S. Die Mindestgrenze steht
auch nicht unter ‚Nicht modelliert‘. Vorschlag: dort ergänzen: ‚die Mindestgrenze von 1 000 S (§§ 6 Abs 3, 8 Abs 4 der Vorlage); unter ihr
lägen auch die 700 S‘.

**F5. `SchBG/Verminderung.lean`, Materialien: ‚sprängen beide Grundbeträge (9 500 und 11 200 S) beim selben Einkommen‘.** Die Grundbeträge
sind fest; es springen die gerundeten Beihilfen. Vorschlag: ‚sprängen beide Beihilfen (Grundbeträge 9 500 und 11 200 S) …‘.

## Ohne Fund

* BRPG: Die Zitate aus IA 2017/A (‚Zu Z 2 (§ 3 Abs. 2)‘) und ErläutRV 682 (‚Zu Z 6 und 7‘) stehen wörtlich dort. `NOR40173182`,
  `NOR40100905`, `NOR40173183` und `NOR40253240` tragen die angeführten Wortlaute und Daten; die geltenden Fassungen von §§ 3 und 7 nennen
  BGBl. I Nr. 47/2017 und gelten seit 2. April 2017, wie im Antrag vorgesehen. Die Grenzen (Ausschussberichte, § 40 Abs 1 SchUG,
  Übergangsrecht nicht gelesen oder geprüft) sind genannt. Kein Rest der Einordnung als Verweisfehler zu § 3 Abs 2 gefunden.
* SchBG: § 9 Abs 1 der Vorlage gleicht § 12 Abs 1 (`NOR40247497`) im Wortlaut. `summe_beide_einmal`, `summe_beide_zweimal` und
  `gesamt_hoechstens_ein_euro` sagen, was ihre Docstrings sagen. 10 514 und 10 520 Euro (±1 Euro), 4 200 + 5 900 = 10 100 S und
  10 300 gegen 10 100 S nachgerechnet. Art. II der Vorlage nennt den 1. September 1982.

## Erledigung

| Fund | Erledigt durch |
|---|---|
| F1 | `site/befunde.md`: Voraussetzung genannt; neuer Satz `gesamt_weicht_mehr_ab` belegt die größere Abweichung. |
| F2 | `SchBG/Verminderung.lean`, zweiter Befund: Fall einer rechnerisch negativen Beihilfe ergänzt. |
| F3 | `SchBG/Hoehe.lean`: nur Beispiel A genannt. |
| F4 | `SchBG/Verminderung.lean`, „Nicht modelliert“: Mindestgrenze der Vorlage ergänzt. |
| F5 | `SchBG/Verminderung.lean`: „Beihilfen“ statt „Grundbeträge“. |
