# Bericht: FinStrG Paket 2, §§ 15 bis 32 (Strafen und ihre Folgen), 23. 12. 2026

Branch `finstrg-paket-2`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/Strafarten.lean`: §§ 15 Abs 4, 16, 20, 26, 27.
* `FinStrG/Verfall.lean`: §§ 17, 18, 19, 29 Abs 4, 30 Abs 1, 30a Abs 9.
* `FinStrG/Zusammentreffen.lean`: §§ 21, 22.
* `FinStrG/Bemessung.lean`: §§ 23, 24, 25.
* `FinStrG/Haftung.lean`: §§ 28, 30 Abs 2.
* `FinStrG/Verkuerzungszuschlag.lean`: § 30a.
* `FinStrG/Vollstreckungsverjaehrung.lean`: § 32.
* `Fragen/FinanzstrafrechtFolgen.lean`: sieben Fragen.

Ergänzt: `Geltung` (acht Fassungstage), `Selbstanzeige` (§ 29), `Verjaehrung` (§ 31), `Strafrahmen` (§§ 21, 23). § 28a steht schon in `Verband`.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `geldstrafeStattFreiheitsstrafe` | § 15 Abs 4 | „die an Stelle der Freiheitsstrafe zu verhängende Geldstrafe mit bis zu 500 000 Euro zu bemessen ist“ |
| `mindestgeldstrafeAm` | § 16 | „Die Mindestgeldstrafe beträgt 20 Euro.“ |
| `unterliegt` | § 17 Abs 1 und 2 | „nur in den im II. Hauptstück dieses Abschnittes vorgesehenen Fällen“; „die Sachen, hinsichtlich derer das Finanzvergehen begangen wurde, samt Umschließungen“ |
| `eigentumHindert` | § 17 Abs 3 und 4 | „zumindest in auffallender Sorglosigkeit dazu beigetragen haben“; „ohne Rücksicht darauf, wem sie gehören“ |
| `selbstaendigesVerfahren` | § 18 | „Ist der Verfall angedroht“; „zwar bekannt, aber unbekannten Aufenthalts“ |
| `stattVerfall`, `nebenVerfall` | § 19 Abs 1 und 2 | „Neben dem Verfall ist auf Wertersatz zu erkennen“ |
| `hoehe` | § 19 Abs 3 | „so ist der Wertersatz in der Höhe der anerkannten Forderung auszusprechen“ |
| `ersatzHoechst` | § 20 Abs 2 | „bei Finanzvergehen, deren Ahndung dem Gericht vorbehalten ist, das Höchstmaß von je einem Jahr“; „das Höchstmaß von je sechs Wochen“ |
| `einheitlich` | § 21 Abs 1 und 2 | „so ist auf eine einzige Geldstrafe, Freiheitsstrafe oder Geld- und Freiheitsstrafe zu erkennen“ |
| `einheitlichHoechst` | § 21 Abs 2 | „Hängen die zusammentreffenden Strafdrohungen von Wertbeträgen ab“; „welche die höchste Strafe androht“ |
| `zusatzstrafe` | § 21 Abs 3 | „eine Zusatzstrafe“ |
| `nurFinanzvergehen` | § 22 | „ausschließlich nach diesem Bundesgesetz zu ahnden“; „indem er eine wesentliche Information wirtschaftlich nachteilig falsch oder unvollständig darstellt“ |
| `wiederkehrend` | § 23 Abs 2 | „wenn der Täter bereits zwei solche Taten begangen hat oder einmal wegen einer solchen Tat bestraft worden ist“ |
| `mindestAm` | § 23 Abs 4 | „mit mindestens einem Zehntel des Höchstmaßes der angedrohten Geldstrafe“; „wenn die Ahndung der Finanzvergehen nicht dem Gericht obliegt“ |
| `haftAnrechenbar`, `anrechnung` | § 23 Abs 5 und 6 | „zunächst auf die Freiheitsstrafe, sodann auf die Geldstrafe und schließlich auf den Wertersatz“ |
| `jggGilt` | § 24 | „die §§ 5 Z 6 und 13 bis 15 des Jugendgerichtsgesetzes 1988 sinngemäß“ |
| `absehenVonStrafe` | § 25 Abs 1 | „wenn das Verschulden des Täters geringfügig ist und die Tat keine oder nur unbedeutende Folgen nach sich gezogen hat“ |
| `geldstrafeHoechstensBedingt` | § 26 Abs 1 | „10%“ |
| `weisung` | § 26 Abs 2 | „den Betrag, den er schuldet oder für den er zur Haftung herangezogen werden kann, zu entrichten“ |
| `entzugMoeglich` | § 27 | „zur Begehung der Tat mißbraucht“ |
| `verschulden` | § 28 Abs 4 | „auffallender Sorglosigkeit“; „obwohl ihm die Verhinderung zuzumuten war“ |
| `inAnspruchZuNehmen` | § 28 Abs 7 und 9 | „wenn die Geldstrafen oder Wertersätze aus dem beweglichen Vermögen des Bestraften nicht eingebracht werden können“; „wenn keine Verbandsgeldbuße nach § 28a zu verhängen ist“ |
| `mitgliedAnteil` | § 28 Abs 6 | „der seiner Beteiligung an der Personenvereinigung anteilsmäßig entspricht“ |
| `ergebnis` (`Selbstanzeige`) | § 29 Abs 2 und 3 | „insoweit auch das Wiederaufleben der Strafbarkeit“; „unmittelbar bevorstand und dies dem Anzeiger bekannt war“ |
| `betragZulaessig`, `prozent` | § 30a Abs 1 und 1a | „für ein Jahr (einen Veranlagungszeitraum) insgesamt 33 000 Euro, in Summe jedoch 100 000 Euro nicht übersteigt“; „ist die Abgabenerhöhung mit 15 % zu bemessen“ |
| `festsetzbar` | § 30a Abs 1, 5, 6 | „spätestens 14 Tage nach Festsetzung der Abgabennachforderung“; „bereits ein Finanzstrafverfahren anhängig ist, eine Selbstanzeige vorliegt oder es einer Bestrafung bedarf“ |
| `straffrei` | § 30a Abs 1 | „innerhalb eines Monats nach deren Festsetzung“; „auf höchstens sechs Monate verlängert werden“; „wegen Nichteinhaltung der Erfordernisse des Abs. 1“ |
| `fristJahre`, `endeMit` | § 31 Abs 2, 3, 5 | „für Finanzordnungswidrigkeiten nach §§ 49 bis 49e und § 51b drei Jahre“; „auf das § 25 oder § 191 StPO nicht anzuwenden ist“; „ab dem Ende der Anzeigefrist“ |
| `vollstreckbarBis` | § 32 Abs 1 bis 4 | „Sie beträgt fünf Jahre.“; „in der Verjährungsfrist“; „bevor nicht auch die Vollstreckbarkeit dieser Strafe erloschen ist“ |
| `haftungVollstreckbarBis` | § 32 Abs 5 | „Die Bestimmungen der Abs. 1 und 3 gelten dem Sinne nach auch für den Haftungsbeteiligten“ |

Nicht aus dem Gesetz, sondern aus der Rechtsprechung: die Grenzen des Missverhältnisses beim Verfall (VwGH 95/16/0262, 2000/16/0597), ab welchem Betrag die Folgen nicht mehr unbedeutend sind (VwGH 98/16/0199), welche Fassung der Verjährungsfrist gilt (OGH RS0116876) und dass die Ersatzfreiheitsstrafe mit der Geldstrafe verjährt (VwGH 2012/16/0229).

## Auslegungen, bitte prüfen

* **Feste und wertabhängige Drohung nebeneinander (§ 21 Abs 2):** Liegt erst die Summe der wertabhängigen über jeder einzelnen Drohung, gibt das Modell kein Höchstmaß an (`none`): Summe oder höchste Einzeldrohung. Sonst führen beide Lesarten zum selben Betrag.
* **Wiederkehrende Begehung (§ 23 Abs 2):** Die „bereits zwei“ Taten sind frühere; die nun zu bestrafende zählt nicht mit. Gegenlesart: Sie zählt mit.
* **Zahlungsfrist beim Verkürzungszuschlag (§ 30a Abs 1):** Werden Nachforderung und Zuschlag an verschiedenen Tagen festgesetzt, ist die Zeit zwischen den beiden möglichen Enden für die Nachforderung `offen`. Für die Erhöhung zählt der Tag ihrer eigenen Festsetzung.
* **Zuschlag trotz Ausschlusses (§ 30a Abs 5 und 6):** Ist er dennoch festgesetzt und bezahlt, bleibt die Straffreiheit `offen`.
* **Satz des Zuschlags (§ 30a Abs 1a):** Wie bei der Grenze zählen nur Nachforderungen mit Verdacht.
* **Alte Verjährungsfrist (§ 31 Abs 2):** Läuft sie am letzten Tag der alten Fassung ab, ist die Tat verjährt. An Wochenenden und Feiertagen bleibt es beim rechnerischen Tag.
* **Letzter Tag der Vollstreckbarkeit (§ 32):** Zwischen dem rechnerischen und dem auf den nächsten Werktag verschobenen Tag `offen`.
* **Neue Strafe (§ 32 Abs 2 und 4):** Nach einer Unterbrechung zählt auch eine neue Strafe aus der Zeit vor dem Neubeginn.
* **Fortgesetztes Delikt (§ 31 Abs 5):** VwGH und OGH gehen auseinander; das Tatende ist deshalb eine Eingabe.

## Bestehende Definitionen

* `Verjaehrung.verjaehrt`: Fassung nach dem Tag der Entscheidung, weitere Tat nur in der Frist, § 49a, `Wertung` statt `Bool`. Zeile in `CORRECTIONS.md`.
* `Strafrahmen.zusammentreffenHoechstCent` addierte auch feste Drohungen; `geldstrafeMindestCent` rundete das Zehntel ab. Zeile in `CORRECTIONS.md`.
* `Selbstanzeige.ergebnis`: zweiter Fall des Abs 3 lit b und Wiederaufleben ergänzt (stand bisher unter ‚Nicht modelliert‘). `ergebnisAm` antwortet nur für Selbstanzeigen ab 1. Oktober 2014.
* `Bemessung.mindestAm` und `Strafrahmen.geldstrafeMindestCent` stimmen für geltendes Recht überein (`mindest_wie_strafrahmen`).

## Gesucht

OGH, VwGH und VfGH nach Norm und im Volltext; Suchworte und Trefferzahlen stehen in den Modulköpfen, gelesen sind je Abfrage bis zu zwanzig. Jede Einordnung in den Köpfen ist am Ende einzeln mit dem Text des Rechtssatzes oder der gelesenen Stelle der Entscheidung verglichen. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Welche Finanzvergehen den Verfall androhen und die Beträge der §§ 33 bis 52 (Paket 3), Vollzug (§§ 171 bis 179), Übergangsregeln vor 2000 (Paket 13).
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

Keine Antwort ändert sich. Sieben Fragen sind neu.

## Review

Befunde und Erledigung: `reviews/2026-12-23-finstrg-paket-2-review.md`.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren: ohne Fehler und Warnung.
* **Mutation**, getötete von gültigen Mutanten: Geltung 102 von 103, Strafarten 75 von 76, Verfall 58 von 66, Zusammentreffen 28 von 29, Bemessung 60 von 61, Haftung 27 von 31, Verkuerzungszuschlag 68 von 68, Vollstreckungsverjaehrung 22 von 23, Verjaehrung 75 von 76, Selbstanzeige 75 von 75, Strafrahmen 78 von 78. Nach dem vollen Lauf kamen Sätze für Grenzwerte dazu; danach liefen nur die Definitionen mit echten Lücken noch einmal, die Zahlen fassen beide Läufe zusammen. Alle Überlebenden sind gleichwertig: Sie vertauschen die Seiten von `Wertung.und`, `Wertung.oder` oder `spaeter`; in Verjaehrung wird ein Vergleich am Änderungstag selbst getauscht, an dem beide Zweige dasselbe ergeben. Keine Definition ist ohne brechenden Mutanten. In Versuch ist nur ein Beispiel angepasst; dort lief die Mutation nicht noch einmal.
* **Skripte:** `check_sources.sh --ohne-tests` und alle Python-Tests in `verify/` ohne Fehler; `zitate.py` für die elf Module ohne Fehlzitat. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Tabelle oben:** Alle Zitate wurden maschinell gegen die RIS-Texte abgeglichen.
* **Doppelte Satznamen:** keine.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
