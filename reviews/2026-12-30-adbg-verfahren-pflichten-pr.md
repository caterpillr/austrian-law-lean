# Review 30. 12. 2026 vor dem PR: ADBG 2021, Verfahren, Ausnahmegenehmigung, Pflichten

Geprüft: `ADBG/Verfahren.lean`, `ADBG/Ausnahmegenehmigung.lean`, `ADBG/Pflichten.lean`, `Fragen/AntiDopingVerfahren.lean`, die Befundzeile zu Doping in `site/beitraege/befunde/APneu.md`, gegen den gespeicherten Gesetzestext und die gespeicherte Rechtsprechung (ohne RIS- und Web-Abfrage, ohne neuen Lean-Lauf).

## Kurzurteil

**Vor dem Einreichen die Funde 1 bis 3 beheben.** Die Zahlen (6 500, 3 250, 95 Euro, Streitwertstufen) und die Wochen- und Monatsfristen stimmen mit dem Wortlaut. Ein Satz im Befund behauptet aber mehr, als das Gesetz sagt, eine Frage übersieht den Adressaten des Verbots, und eine Angabe im Kopf trifft auf den Code nicht zu.

## Geprüft und in Ordnung

* **EuGH C-474/24:** Der Spruch Punkt 3 steht im gespeicherten Volltext des BVwG; das Zitat in »…« ist wörtlich. Die Abwägung wird für die Fälle außerhalb der Ausnahmen (Freizeitsportler, besonders Schutzbedürftige, Hinweisgeber) verlangt; `offen` statt `nein` folgt daraus. ECLI, Geschäftszahl und Datum des BVwG stimmen.
* **OGH:** Die Leitsätze zu RS0127360 und RS0130050 decken die Zusammenfassung im Kopf von `Verfahren` (Vereinsstreitigkeit; unmittelbare Klage nach erfolgreichem Überprüfungsantrag).
* **Kosten** nach § 23 Abs 7 bis 9 im Modell, **Fristen** der §§ 5 Abs 7, 12 Abs 2, 20, 21, 23, **§ 24 Abs 4** (24 Monate, sechs Jahre), **§ 24 Abs 6** (Schnitt aus zwei Monaten und letztem Viertel), **§ 25 Abs 7 und 8**.
* **Verweisfehler** § 23 Abs 10 Z 2 (»§ 12 Abs. 7« statt Abs 6): zutreffend erkannt.
* **Stichproben ohne Wirkung:** §§ 3, 4 und 11 nachgelesen; siehe Fund 10.

## Funde

### Klasse 2

1. **`ADBG/Verfahren.lean`, `## Befunde`, dritter Punkt, und `site/beitraege/befunde/APneu.md`, Zeile „Doping: vier Wochen“: »nie mehr als 6 500 Euro Verfahrenskosten« gilt nur für das Verfahren vor der Schiedskommission.** § 23 Abs 7 begrenzt nur »die Kosten gemäß Abs. 6«. Daneben sind nach § 10 Abs 1 Z 1 und Abs 4 die Kosten »der Dopingkontrolle, des Labors und des Verfahrens vor der ÖADR« auf Antrag des Verbandes »der betroffenen Person zum Ersatz aufzuerlegen«, ohne Höchstbetrag. Die eigene Vertretung trägt jede Partei selbst (§ 23 Abs 5 Satz 1). Die Zeile auf der Webseite nennt die Schiedskommission beim Betrag nicht und liest sich als Deckel aller Verfahrenskosten. Vorschlag: »… werden für das Verfahren vor der Schiedskommission zusätzlich zum Vorschuss höchstens 6 500 Euro auferlegt (bei Ausnahmegenehmigung, Versäumnis und Kostenbestimmung 3 250 Euro); Kontrolle, Labor und Verfahren vor der Rechtskommission können ohne diesen Höchstbetrag dazukommen.« In `frage_kosten_deckel` »die Kosten des Verfahrens vor der Schiedskommission sind 10 000 Euro«.

### Klasse 3

2. **`Fragen/AntiDopingVerfahren.lean`, `frage_betreuer_nach_sperre`: »Darf Ihr Verein ihn … einsetzen? Nein.«** § 24 Abs 4 bindet nur »Sportorganisationen«, nach § 2 Z 27 ÖOC, ÖPC, Bundes-Sportfachverbände und ÖBSV. Ein Verein ist nur über die Überbindung im Reglement oder Vertrag gebunden (§ 24 Abs 2 Z 10). Vorschlag: »Darf Ihr Bundes-Sportfachverband ihn …?« Wahlweise dazu, dass Sportler ihn nach § 25 Abs 1 Z 7 nicht zur Betreuung heranziehen dürfen.
3. **`ADBG/Verfahren.lean`, `## Geltungsbeginn` gegen `informationDarfUnterbleiben` und `informationDarfUnterbleibenWortlaut`.** Der Kopf sagt, die Veröffentlichung nehme den Tag des Verstoßes und sei vor 2021 `offen`. Beide Funktionen haben kein Datum; für einen Altfall geben sie `ja` oder, beim Wortlaut, `nein`. Vorschlag: Parameter `verstoss` wie bei `kostentragung`, oder »Die Veröffentlichung« nur auf `informationRechtzeitig` beziehen und die Annahme (Verstoß ab 2021) in den Docstring.
4. **`@nicht-modelliert 20011421/p5/abs6: Informationspflichten ohne Frist`: Der Grund trägt nicht.** § 5 Abs 6 Z 4 hat eigene Rechtsfolgen (»kann diese Information unterbleiben«, »Offenlegung … ist … vorzunehmen«), es ist die Bestimmung, über die BVwG und EuGH entschieden haben, und seine Ausnahmen sind enger: Hinweisgeber fehlen. Wer `informationDarfUnterbleiben … hinweisgeber := true` auf die Liste der Dopingkontrolleinrichtung überträgt, bekommt `ja`, wo der Wortlaut dort veröffentlicht. Vorschlag: als Variante modellieren (Hinweisgeber zählt nicht) oder wenigstens unter `## Nicht modelliert` und im Tag mit diesem Unterschied nennen.
5. **`ADBG/Ausnahmegenehmigung.lean`, `## Befunde`, dritter Punkt: Ausnahme fehlt.** »Wird sie nicht gewährt, hat man vier Wochen …«. § 12 Abs 6 gibt die Überprüfung nur, »sofern nach den geltenden Anti-Doping-Regelungen des zuständigen internationalen Sportfachverbandes nicht dieser zuständig ist«. Vorschlag: den Halbsatz in den Befund.

### Klasse 4

6. **`Pflichten.lean`, `abwesenheitsfensterZulaessig`** rechnet beide Zeiten in Minuten desselben Tages, ohne das zu sagen. Benachrichtigung am Vortag um 22.00 Uhr, Fenster um 5.00 Uhr: `abwesenheitsfensterZulaessig 300 1320 = false`, obwohl sieben Stunden dazwischen liegen (§ 25 Abs 6 Z 4: »nicht früher als zwei Stunden nach der Benachrichtigung«). Vorschlag: Docstring »am selben Tag« oder Abstand in Minuten als Eingabe.
7. **`Pflichten.lean`, `## Geltungsbeginn`:** »Jede Funktion mit einem Datum … für frühere Tage ist das Ergebnis offen« gilt nicht überall. `dreiVersaeumnisseVerstoss .basis` und `trainingGestattungZulaessig false` geben auch für Tage vor 2021 `nein`; `sechsMonateVorlauf` hat keine Grenze 2021. Die Datumsprüfung vorziehen oder den Satz einschränken.
8. **`Pflichten.lean`, `## Befunde`, erster Punkt:** »Wer im Nationalen Testpool war und zurückkommt« ist weiter als § 25 Abs 7 (»zum Zeitpunkt der Beendigung der aktiven Laufbahn … angehört haben«).
9. **`Verfahren.lean`, `## Spannungen` und `information_abwaegung_c47424`:** (a) »Die Veröffentlichungspflicht ist mit der DSGVO vereinbar« ist weiter als der Spruch, der nur Art 5 Abs 1 Buchst. a und c und Art 6 Abs 3 nennt. (b) Der EuGH spricht von Sportlern; die Anwendung auf sonstige Personen (§ 21 Abs 3 »der jeweils betroffenen Person«) ist als Analogie zu nennen. (c) Der Satz folgt allein aus der Definition und ist im Docstring als solcher auszuweisen.
10. **Prüfblatt und Kopf:** § 3 ist als »ohne Wirkung« geführt, Abs 2 ordnet aber die Rückerstattung von Förderungen an; § 11 hat bezifferte Fristen der Einrichtung; § 4 Abs 3 (Förderausschluss nach der Sperre, für Volljährige grundsätzlich auf Dauer) ist eine erhebliche Folge für Betroffene und steht in keinem `## Nicht modelliert` der drei Module. Kein Ergebnis wird dadurch falsch.
11. **Mutmaßliche Verweisfehler:** § 23 Abs 10 Z 2 steht nur unter den Wortlautfragen; nach der Arbeitsweise (8a) gehört dazu eine Seite unter `site/fehler/` mit Issue (Entscheidung des Maintainers bzw. Auftraggebers). Außerhalb des Pakets: § 26 Abs 4 nennt »§ 17 Abs. 2 Z 3«, § 17 Abs 2 hat keine Ziffern.

## Erledigung

| Nr. | Erledigung |
|---|---|
| 1 | Befund in `ADBG/Verfahren.lean` und auf der Befundseite auf das Verfahren vor der Schiedskommission beschränkt, § 10 genannt. Die Frage `frage_kosten_deckel` betrifft die Überprüfung vor der Schiedskommission und nennt § 23 Abs 7. |
| 2 | Frage nennt den Bundes-Sportfachverband. |
| 3 | Kopf „Geltungsbeginn“ eingeschränkt. |
| 4 | Begründung zu § 5 Abs 6 nennt den Unterschied; nicht modelliert. |
| 5 | Zuständigkeit des internationalen Verbandes ergänzt. |
| 6 | Lesart „selber Tag“ im Doc-Kommentar genannt. |
| 7 | Satz zum Geltungsbeginn in `Pflichten.lean` berichtigt. |
| 8 | Befund auf das Ende der aktiven Laufbahn bezogen. |
| 9 | Spruch genauer wiedergegeben, Analogie genannt, Satz als ausgewiesen gekennzeichnet. |
| 10 | § 4 Abs 3 unter „Nicht modelliert“; die übrigen Einordnungen ändern kein Ergebnis. |
| 11 | Kein Fehlerseiten-Eintrag: Er braucht ein Issue beim Projekt; der Verweisfehler steht im Modulkopf. |
